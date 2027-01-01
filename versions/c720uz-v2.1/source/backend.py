"""LLVM integer SSA to ST20-C1. All live values have workspace homes."""
from collections import defaultdict, Counter
import re
from common import signed
from llvmlite.binding import ValueKind as K

BIN = dict(add='add',sub='sub',mul='mul',shl='shl',lshr='shr',ashr='ashr',
           **{'and':'and','or':'or','xor':'xor'})
DIV = {'udiv','urem','sdiv','srem'}


def bits(x):
    typ = str(x.type)
    if typ == 'ptr':
        return 32
    if typ not in ('i1','i8','i16','i32'):
        raise ValueError('unsupported value type '+typ)
    return int(typ[1:])


def literal(x):
    if x.value_kind == K.constant_int:
        return x.get_constant_value()
    if x.value_kind in (K.constant_pointer_null,K.undef_value,K.poison_value):
        return 0
    return None


def allocation(ins, ops, blocks, first, optimize):
    """Solve liveness including edge-specific phi uses, then color workspace slots."""
    values = [i for b in blocks for i in ins[b] if str(i.type)!='void' and i.opcode!='alloca']
    if not optimize:
        return {v:first+j for j,v in enumerate(values)}
    graph = {v:set() for v in values}
    uses, defs, succ, live = (defaultdict(set) for _ in range(4))
    for b in blocks:
        for i in ins[b]:
            if i.opcode == 'phi':
                for pred,v in zip(i.incoming_blocks,ops[i]):
                    if v in graph:
                        live[pred].add(v)
            else:
                uses[b].update(v for v in ops[i] if v in graph and v not in defs[b])
            if i in graph:
                defs[b].add(i)
        succ[b].update(v for v in ops[ins[b][-1]] if v.value_kind==K.basic_block)
    changed = True
    while changed:
        changed = False
        for b in reversed(blocks):
            n = len(live[b])
            for s in succ[b]:
                live[b].update(uses[s],live[s]-defs[s])
            changed |= n!=len(live[b])
    for b in blocks:
        now = live[b].copy()
        for i in reversed(ins[b]):
            if i in graph:
                now.discard(i)
                graph[i].update(now)
                for v in now:
                    graph[v].add(i)
            if i.opcode!='phi':
                now.update(v for v in ops[i] if v in graph)
    slots = {}
    for v in sorted(values,key=lambda v:-len(graph[v])):
        avoid = {slots.get(u) for u in graph[v]}
        n = first
        while n in avoid:
            n += 1
        slots[v] = n
    return slots


class Function:
    def __init__(self,f,module,layout,optimize):
        self.f, self.module, self.layout, self.opt = f,module,layout,optimize
        self.blocks = list(f.blocks)
        self.ins = {b:list(b.instructions) for b in self.blocks}
        self.ops = {i:list(i.operands) for b in self.blocks for i in self.ins[b]}
        self.uses = Counter(v for args in self.ops.values() for v in args)
        self.labels = {b:f'.L.{f.name}.{j}' for j,b in enumerate(self.blocks)}
        self.lines, self.serial, self.thunks = [],0,[]
        self.moves = defaultdict(list)
        self.alloc = {}
        self.align = {}
        self.copies = {}
        for arg in f.arguments:
            for attr in arg.attributes:
                match = re.fullmatch(r'byval\((.+)\)',attr.decode())
                if match:
                    self.copies[arg] = self.size(match[1])
        first = 4 if self.copies else 0
        self.wide = {}
        for i,op in self.ops.items():
            if (str(i.type) not in ('void','i1','i8','i16','i32','ptr') and
                    not (i.opcode=='load' and str(i.type)=='i64') and
                    not (i.opcode=='zext' and not self.uses[i])):
                raise ValueError('unsupported result '+str(i))
            if i.opcode in ('ret','icmp','trunc','select','switch','ptrtoint','inttoptr'):
                for v in op:
                    if v.value_kind!=K.basic_block:
                        bits(v)
            if i.opcode=='load' and str(i.type)=='i64':
                self.wide[i]=None
                first=max(first,4)
            if i.opcode=='call' and not op[-1].name.startswith('llvm.lifetime.'):
                first = max(first,4,len(op))
            if i.opcode in DIV:
                first = max(first,4)
            if i.opcode=='phi':
                for pred,x in zip(i.incoming_blocks,op):
                    self.moves[pred,i.block].append((i,x))
        for i in self.wide:
            self.wide[i]=first
            first+=2
        for x,size in self.copies.items():
            self.alloc[x]=first
            first+=(size+3)//4
        for i,op in self.ops.items():
            if i.opcode=='alloca':
                t = re.search(r'alloca ([^,]+)',str(i))[1]
                if not literal(op[0]):
                    raise ValueError('dynamic '+str(i))
                align = int(re.search(r'align (\d+)',str(i))[1])
                self.alloc[i] = first
                if align>4:
                    self.align[i]=align
                    first+=align//4-1
                first += (self.size(t)*literal(op[0])+3)//4
        self.slot = allocation(self.ins,self.ops,self.blocks,first,optimize)
        self.temp = max(self.slot.values(),default=first-1)+1
        self.frame = self.temp+max((len(self.parallel(m)[1]) for m in self.moves.values()),default=0)
        for j,x in enumerate(f.arguments):
            self.slot[x] = self.frame+j+1

    def size(self,t):
        if t.startswith('['):
            count,elem = t[1:-1].split(' x ',1)
            return int(count)*self.size(elem)
        if t.startswith('%'):
            return self.layout.get_abi_size(self.module.get_struct_type(t[1:]))
        return {'i1':1,'i8':1,'i16':2,'i32':4,'ptr':4}[t]

    def label(self):
        self.serial += 1
        return f'.T.{self.f.name}.{self.serial}'

    def emit(self,*lines):
        self.lines.extend(lines)

    def adjust(self,n):
        if n:
            self.emit(f'ajw {n}')

    def load(self,x):
        if x in self.wide:
            raise ValueError('i64 arithmetic is unsupported')
        if literal(x) is not None:
            self.emit(f'ldc {literal(x)}')
        elif x in self.alloc:
            self.emit(f'ldlp {self.alloc[x]}')
            if x in self.align:
                n=self.align[x]
                self.emit(f'adc {n-1}',f'ldc {-n}','and')
        elif x in self.slot:
            self.emit(f'ldl {self.slot[x]}')
        elif x.value_kind in (K.global_variable,K.function):
            self.emit('ldc '+x.name)
        elif x.value_kind==K.constant_expr:
            s = str(x)
            m = re.fullmatch(r'ptr inttoptr \(i32 (-?\d+) to ptr\)',s)
            g = re.fullmatch(r'ptr getelementptr[^(]*\(i8, ptr @([\w.$]+), i32 (-?\d+)\)',s)
            if m:
                self.emit('ldc '+m[1])
            elif g:
                self.emit(f'ldc {g[1]}{int(g[2]):+d}')
            else:
                raise ValueError(s)
        else:
            raise ValueError('cannot load '+str(x))

    def extend(self,x):
        self.load(x)
        if bits(x)<32:
            self.emit({1:'ldc -1\nmul',8:'xbword',16:'xsword'}[bits(x)])

    def narrow(self,x):
        if bits(x)<32:
            self.emit(f'ldc {(1<<bits(x))-1}','and')

    def parallel(self,assignments):
        moves = [(v,x) for v,x in assignments if self.slot[v]!=self.slot.get(x)]
        ready = []
        while moves and self.opt:
            inputs = {self.slot.get(x) for v,x in moves}
            pair = next((p for p in moves if self.slot[p[0]] not in inputs),None)
            if pair is None:
                break
            ready.append(pair)
            moves.remove(pair)
        return ready,moves

    def edge(self,b,dst):
        ready,moves = self.parallel(self.moves[b,dst])
        for v,x in ready:
            self.load(x)
            self.emit(f'stl {self.slot[v]}')
        # Stage cycles so loop-carried swaps never overwrite inputs.
        for j,(v,x) in enumerate(moves):
            self.load(x)
            if len(moves)>1:
                self.emit(f'stl {self.temp+j}')
        for j,(v,x) in enumerate(moves):
            if len(moves)>1:
                self.emit(f'ldl {self.temp+j}')
            self.emit(f'stl {self.slot[v]}')
        self.emit('j '+self.labels[dst])

    def branch(self,b,op):
        if len(op)==1:
            self.edge(b,op[0])
            return
        cond,no,yes = op
        self.load(cond)
        if any(self.parallel(self.moves[b,no])):
            skip = self.label()
            self.emit('cj '+skip)
            self.edge(b,yes)
            self.emit(skip+':')
            self.edge(b,no)
        else:
            self.emit('cj '+self.labels[no])
            self.edge(b,yes)

    def select(self,a,b):
        otherwise,done = self.label(),self.label()
        self.emit('cj '+otherwise)
        self.load(a)
        self.emit('j '+done,otherwise+':')
        self.load(b)
        self.emit(done+':')

    def compare(self,p,a,b):
        if p in ('eq','ne'):
            self.load(a)
            if literal(b) is None:
                self.load(b)
                self.emit('xor','eqc 0')
            else:
                self.emit(f'eqc {literal(b)}')
            if p=='ne':
                self.emit('eqc 0')
        else:
            if p[1:] in ('lt','ge'):
                a,b=b,a
            load = self.extend if p[0]=='s' else self.load
            load(a)
            load(b)
            self.emit('gt' if p[0]=='s' else 'gtu')
            if p.endswith('e'):
                self.emit('eqc 0')

    def gep(self,i,op):
        t = re.search(r'getelementptr (?:inbounds |nuw |nusw )*([^,]+),',str(i))[1]
        self.load(op[0])
        delta = 0
        for j,x in enumerate(op[1:]):
            if j and t.startswith('%'):
                typ = self.module.get_struct_type(t[1:])
                idx = literal(x)
                delta += self.layout.get_element_offset(typ,idx)
                t = str(list(typ.elements)[idx]).split(' = ')[0]
                continue
            if j:
                t = t[1:-1].split(' x ',1)[1]
            scale = self.size(t)
            if literal(x) is not None:
                delta += signed(literal(x),bits(x))*scale
            else:
                self.extend(x)
                if scale==4:
                    self.emit('rev','wsub')
                else:
                    if scale!=1:
                        self.emit(f'ldc {scale}','mul')
                    self.emit('add')
        if delta:
            self.emit(f'adc {signed(delta)}')

    def call(self,target,args):
        for j,x in enumerate(args[2:],3):
            self.load(x)
            self.emit(f'stl {j}')
        for x in reversed(args[:2]):
            self.load(x)
        if isinstance(target,str):
            self.emit('fcall '+target)
        elif target.value_kind==K.function:
            self.emit('fcall '+target.name)
        else:
            # FCALL supplies W[0]. Pushing the target and JAB restores both args.
            thunk = self.label()
            self.emit('fcall '+thunk)
            start = len(self.lines)
            self.emit(thunk+':')
            self.load(target)
            self.emit('jab')
            self.thunks += self.lines[start:]
            del self.lines[start:]

    def inline(self,i,args):
        m = re.search(r'asm (?:sideeffect )?"([^"]*)", "([^"]*)"',str(i))
        if not m or len(args)>2 or '$' in m[1]:
            raise ValueError('inline asm needs literal C1 mnemonics and implicit A/B operands')
        constraints = [x for x in m[2].split(',') if x and not x.startswith('~')]
        output = str(i.type)!='void'
        if constraints[:int(output)]!=['=r']*int(output) or any(
                x not in ('r','0') for x in constraints[int(output):]):
            raise ValueError('unsupported asm constraints '+m[2])
        for arg in reversed(args):
            self.load(arg)
        text = re.sub(r'\\([0-9a-fA-F]{2})',lambda m:chr(int(m[1],16)),m[1])
        self.emit(*text.replace(';','\n').splitlines())

    def invoke(self,i,op):
        args,t = op[:-1],op[-1]
        if t.value_kind==K.inline_asm:
            self.inline(i,args)
        elif not t.name.startswith('llvm.'):
            for arg in args:
                bits(arg)
            self.call(t,args)
        else:
            name = t.name.split('.')[1]
            if name in ('lifetime','assume','expect'):
                if name=='expect':
                    self.load(args[0])
            elif name in ('memcpy','memset','memmove'):
                if literal(args[3])!=0:
                    raise ValueError('volatile block operation')
                self.call('__c1_'+name,args[:3])
            elif name in ('umin','umax','smin','smax'):
                self.compare(name[0]+('lt' if name.endswith('min') else 'gt'),*args)
                self.select(*args)
            elif name in ('ctpop','abs','ctlz','cttz','bswap') and bits(i)==32:
                self.call('__c1_'+name,args[:1])
            else:
                raise ValueError('intrinsic '+t.name)

    def instruction(self,b,i):
        op,code = self.ops[i],i.opcode
        if code in ('alloca','phi') or (code=='zext' and not self.uses[i]):
            return
        if code=='br':
            self.branch(b,op)
        elif code=='switch':
            for value,dst in zip(op[2::2],op[3::2]):
                skip=self.label()
                self.compare('eq',op[0],value)
                self.emit('cj '+skip)
                self.edge(b,dst)
                self.emit(skip+':')
            self.edge(b,op[1])
        elif code=='ret':
            if op:
                self.load(op[0])
            self.adjust(self.frame)
            self.emit('ret')
        elif code=='unreachable':
            self.emit('breakpoint')
        elif code=='call':
            self.invoke(i,op)
        elif code=='load' or code=='store':
            v = i if code=='load' else op[0]
            if v in self.wide:
                # LLVM may combine two words of a structure into one copy.
                if 'volatile' in str(i) or 'atomic' in str(i):
                    raise ValueError(str(i))
                self.emit('ldc 8','stl 3')
                if code=='load':
                    self.load(op[0])
                    self.emit(f'ldlp {self.wide[v]}')
                else:
                    self.emit(f'ldlp {self.wide[v]}')
                    self.load(op[1])
                self.emit('fcall __c1_memcpy')
                return
            width = max(1,bits(v)//8)
            if ' atomic ' in str(i):
                raise ValueError('atomic access '+str(i))
            if int(re.search(r'align (\d+)',str(i))[1])<width:
                if 'volatile' in str(i):
                    raise ValueError('unaligned volatile access '+str(i))
                for j in range(width):
                    if code=='store':
                        self.load(v)
                        self.emit(f'ldc {8*j}','shr')
                    self.load(op[-1])
                    self.emit(f'adc {j}')
                    if code=='load':
                        self.emit('lbinc',f'ldc {8*j}','shl')
                        if j:
                            self.emit('or')
                    else:
                        self.emit('sbinc')
                if code=='load':
                    self.emit(f'stl {self.slot[i]}')
                return
            if code=='store':
                self.load(v)
            self.load(op[-1])
            self.emit(({1:'lbinc',2:'lsinc',4:'ldnl 0'} if code=='load'
                       else {1:'sbinc',2:'ssinc',4:'stnl 0'})[width])
        elif code in BIN:
            a,d=op
            (self.extend if code=='ashr' else self.load)(a)
            if self.opt and code in ('add','sub') and literal(d) is not None:
                self.emit(f'adc {signed(literal(d) if code=="add" else -literal(d))}')
            else:
                self.load(d)
                self.emit(BIN[code])
        elif code in DIV:
            if bits(i)!=32:
                raise ValueError(str(i))
            self.call('__c1_'+code,op)
        elif code in ('zext','trunc','ptrtoint','inttoptr','freeze','bitcast'):
            self.load(op[0])
        elif code=='sext':
            self.extend(op[0])
        elif code=='getelementptr':
            self.gep(i,op)
        elif code=='icmp':
            self.compare(re.search(r'icmp (?:samesign )?(\w+)',str(i))[1],*op)
        elif code=='select':
            self.load(op[0])
            self.select(*op[1:])
        else:
            raise ValueError(str(i))
        if str(i.type)!='void':
            if code not in ('icmp','load','select'):
                self.narrow(i)
            self.emit(f'stl {self.slot[i]}')

    def compile(self):
        if self.f.global_value_type.is_function_vararg:
            raise ValueError('variadic ABI')
        self.emit(self.f.name+':')
        self.adjust(-self.frame)
        for j,x in enumerate(self.f.arguments):
            bits(x)
            if j<2:
                self.narrow(x)
                self.emit(f'stl {self.slot[x]}')
        for x,size in self.copies.items():
            self.emit(f'ldc {size}','stl 3',f'ldl {self.slot[x]}',f'ldlp {self.alloc[x]}',
                      'fcall __c1_memcpy')
        for b in self.blocks:
            self.emit(self.labels[b]+':')
            previous = None
            for i in self.ins[b]:
                start = len(self.lines)
                self.instruction(b,i)
                # One IR use may expand to multiple machine loads (min, packed
                # accesses, switch). Check the actual reads before fusing.
                if (self.opt and previous in self.slot and self.uses[previous]==1
                        and i.opcode not in ('call','switch')):
                    n = self.slot[previous]
                    if (self.lines[start-1:start+1]==[f'stl {n}',f'ldl {n}']
                            and self.lines[start:].count(f'ldl {n}')==1):
                        del self.lines[start-1:start+1]
                previous = i
        self.emit(*self.thunks)
        if self.opt:
            self.lines = [s for s,nxt in zip(self.lines,self.lines[1:]+[''])
                          if not (s.startswith('j ') and nxt==s[2:]+':')]
        return self.lines
