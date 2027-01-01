"""Compile Lua source to portable EXSLUA3 sectors for the shooting card."""
import argparse, re, struct, zlib
from pathlib import Path

# Append only. Numeric IDs are stable across CPU adapters.
SERVICES = """hal model caps ram ticks live_view dial zoom position focus_result shots shoot iso raw jpeg wb auto_iso auto_min auto_max exif af_tune af_retry af_label bulb manual coarse magnify peaking color area density theme stop_rows recall flash_tap flash_double flash_hold pc_link native_iso native_wb focus_low focus_high focus_active focus_saved sleep set_iso set_raw set_jpeg set_wb set_auto_iso set_auto_min set_auto_max set_exif set_af_tune set_af_retry set_af_label set_bulb set_manual set_coarse set_magnify set_peaking set_color set_area set_density set_theme set_stop_rows set_recall set_flash_tap set_flash_double set_flash_hold focus_move focus_enable focus_store wb_lock print workspace generation cache scratch_read scratch_write wb_sample""".split()
API={s:(i+1,2 if s=="scratch_write" else int(SERVICES.index("sleep")<=i<=SERVICES.index("print") or s in ("scratch_read","wb_sample"))) for i,s in enumerate(SERVICES)}
OP={name:i+1 for i,name in enumerate('INT STR BOOL NIL GET SET CALL ADD SUB MUL DIV FLOOR MOD EQ NE LT LE GT GE CONCAT NOT NEG JMP JFALSE JTRUE DUP POP RETURN USER ENTER HAS INDEX AGET ASET'.split())}
BINARY={'+':'ADD','-':'SUB','*':'MUL','/':'DIV','//':'FLOOR','%':'MOD','==':'EQ','~=':'NE',
        '<':'LT','<=':'LE','>':'GT','>=':'GE','..':'CONCAT'}
PRECEDENCE={'or':1,'and':2,'==':3,'~=':3,'<':3,'<=':3,'>':3,'>=':3,'..':4,'+':5,'-':5,'*':6,'/':6,'//':6,'%':6}
RESERVED=set('if then else end while do break return local true false nil not and or function elseif for'.split())
class CompileError(ValueError):pass

IDENTIFIER=re.compile(r'[A-Za-z_][A-Za-z_0-9]*')
DECIMAL=re.compile(r'[0-9]+')

def tokenize(source):
    tokens=[];at=0;line=1
    while at<len(source):
        c=source[at]
        if c in ' \t\r\n':
            line+=c=='\n';at+=1;continue
        if source.startswith('--',at):
            if source.startswith('--[',at):raise CompileError(f'line {line}: long comments unsupported')
            end=source.find('\n',at);at=len(source) if end<0 else end;continue
        if c in "'\"":
            quote=c;at+=1;value=''
            while at<len(source) and source[at]!=quote:
                ch=source[at];at+=1
                if ch=='\\':
                    if at==len(source):break
                    esc=source[at];at+=1
                    if esc not in {'n','t','\\',"'",'"'}:raise CompileError(f'line {line}: unsupported escape')
                    ch={'n':'\n','t':'\t'}.get(esc,esc)
                if ch=='\n' and source[at-1]=='\n':raise CompileError(f'line {line}: newline in string')
                value+=ch
            if at==len(source):raise CompileError(f'line {line}: unterminated string')
            at+=1
            if len(value.encode('ascii'))>23:raise CompileError(f'line {line}: service name exceeds 23 bytes')
            tokens.append(('string',value,line));continue
        name=IDENTIFIER.match(source,at)
        if name:
            value=name[0];at+=len(value);tokens.append(('name',value,line));continue
        number=DECIMAL.match(source,at)
        if number:
            value=int(number[0]);at+=len(number[0])
            if at<len(source) and (source[at].isalpha() or source[at]=='_' or (source[at]=='.' and not source.startswith('..',at))):
                raise CompileError(f'line {line}: only decimal integers are supported')
            tokens.append(('integer',value,line));continue
        pair=source[at:at+2]
        if pair in ('==','~=','<=','>=','..','//'):tokens.append(('punct',pair,line));at+=2;continue
        if c not in '=<>+-*/%().,;[]{}#':raise CompileError(f'line {line}: unsupported syntax {c!r}')
        tokens.append(('punct',c,line));at+=1
    tokens.append(('eof','<eof>',line));return tokens

class Compiler:
    def __init__(self,source):
        self.tokens=tokenize(source);self.at=0;self.code=[];self.functions={};self.calls=[]
        self.globals={};self.scopes=[{}];self.nlocal=None;self.nglobal=0;self.loops=[];self.depth=0

    @property
    def token(self):return self.tokens[self.at]
    def take(self,value=None):
        token=self.token
        if value is not None and token[1]!=value:self.error(f'expected {value!r}')
        if token[0]=='eof':self.error('unexpected end of source')
        self.at+=1;return token
    def error(self,message):raise CompileError(f'line {self.token[2]}: {message}')
    def name(self):
        token=self.token
        if token[0]!='name' or token[1] in RESERVED:self.error('expected variable/function name')
        if token[0]=='eof':self.error('unexpected end of source')
        self.at+=1;return token[1]
    def register(self,name,local=False):
        if not local:
            for scope in reversed(self.scopes):
                if name in scope:return scope[name]
            if name in self.globals:return self.globals[name]
        if local and self.nlocal is not None:
            reg=0x80000000+self.nlocal
            self.nlocal+=1
        else:
            reg=self.nglobal
            self.nglobal+=1
        (self.scopes[-1] if local else self.globals)[name]=reg
        return reg

    def emit(self,op,arg=0,imm=0,line=None):
        if op=='CONCAT':self.error('text concatenation is unavailable')
        if len(self.code)>=524288:self.error('program exceeds 524288 instructions')
        self.code.append([OP[op],arg,min(65535,line or self.token[2]),imm&0xffffffff])
        return len(self.code)-1
    def patch(self,at,target=None):self.code[at][3]=len(self.code) if target is None else target
    def expression(self,min_precedence=1):
        self.depth+=1
        if self.depth>64:self.error('expression nesting limit')
        token=self.take();kind,value,line=token
        if kind in ('integer','string'):node=(kind,value,line)
        elif value in ('true','false','nil'):node=('literal',value,line)
        elif value=='#':
            a=self.register(self.name())
            if not isinstance(a,tuple):self.error('expected fixed array')
            node=('integer',a[1],line)
        elif value in ('not','-'):node=('unary',value,self.expression(7),line)
        elif value=='(':
            node=self.expression();self.take(')')
        elif kind=='name' and value not in RESERVED:
            name=value
            if self.token[1]=='.':self.take('.');name+='.'+self.name()
            if self.token[1]=='(':
                self.take('(');args=[]
                if self.token[1]!=')':
                    while True:
                        args.append(self.expression())
                        if self.token[1]!=',':break
                        self.take(',')
                self.take(')')
                if len(args)>255:self.error('argument count exceeds wire format')
                node=('call',name,args,line)
            else:
                if '.' in name:self.error('table field reads unsupported')
                reg=self.register(name)
                if isinstance(reg,tuple):
                    self.take('[')
                    node=('array',reg,self.expression(),line)
                    self.take(']')
                else:node=('variable',reg,line)
        else:self.error('expected expression')
        while (level:=PRECEDENCE.get(self.token[1],0))>=min_precedence:
            operator=self.take()[1]
            node=('binary',operator,node,self.expression(level+(operator!='..')),line)
        self.depth-=1;return node
    def generate(self,node):
        kind=node[0];line=node[-1]
        if kind=='integer':
            if not 0<=node[1]<=2147483647:self.error('signed 32-bit integer range')
            self.emit('INT',imm=node[1],line=line)
        elif kind=='string':self.error('strings are allowed as HAL names only')
        elif kind=='literal':self.emit('NIL' if node[1]=='nil' else 'BOOL',imm=node[1]=='true',line=line)
        elif kind=='array':
            self.generate(node[2])
            self.emit('INDEX',imm=node[1][1])
            self.emit('AGET',imm=node[1][0])
        elif kind=='variable':self.emit('GET',imm=node[1],line=line)
        elif kind=='call':
            name,args=node[1:3]
            if name=='print':name='exs.print'
            if name.startswith(('exs.', 'exsapi.')):
                name=name.split('.')[1]
                if name=='delay':name='sleep'
                if name=='has' and len(args)==1 and args[0][0]=='string':
                    self.emit('HAS',imm=API.get(args[0][1],(0,0))[0],line=line)
                    return
                if name not in API:self.error('unknown HAL service '+name)
                ident,arity=API[name]
                if arity!=len(args):self.error('wrong number of arguments for '+name)
                for arg in args:self.generate(arg)
                self.emit('CALL',arg=arity,imm=ident,line=line)
            else:
                for arg in args:self.generate(arg)
                self.calls.append((self.emit('USER',arg=len(args),line=line),name))
        elif kind=='unary':
            if node[1]=='-' and node[2][0]=='integer' and node[2][1]>2147483645:self.error('reserved sentinel')
            else:self.generate(node[2]);self.emit('NOT' if node[1]=='not' else 'NEG',line=line)
        elif kind=='binary':
            self.generate(node[2]);operator=node[1]
            if operator in ('and','or'):
                self.emit('DUP',line=line);jump=self.emit('JFALSE' if operator=='and' else 'JTRUE',line=line)
                self.emit('POP',line=line);self.generate(node[3]);self.patch(jump)
            else:self.generate(node[3]);self.emit(BINARY[operator],line=line)
    def array(self,name):
        values=[]
        if self.token[1]=='{':
            self.take()
            while self.token[1]!='}':
                values.append(self.expression())
                if self.token[1]!=',':break
                self.take(',')
            self.take('}')
            size=len(values)
        else:
            self.take('exs');self.take('.');self.take('array');self.take('(')
            if self.token[0]!='integer':self.error('constant array size required')
            size=self.take()[1]
            self.take(')')
        if not 1<=size<=262144:self.error('invalid array length')
        base=self.register(name,True)
        if self.nlocal is None:self.nglobal+=size-1
        else:self.nlocal+=size-1
        self.scopes[-1][name]=(base,size)
        for i in range(size):
            if values:
                if values[i][0]=='literal':self.error('integer array expected')
                self.generate(values[i])
                if values[i][0]!='integer':
                    self.emit('INT',imm=0)
                    self.emit('ADD')  # reject non-integer initializer results
            else:self.emit('INT',imm=0)
            self.emit('SET',imm=base+i)

    def nested(self,*ends):
        self.scopes.append({})
        self.block(ends)
        self.scopes.pop()

    def loop_end(self,start,jump):
        self.take('end')
        self.emit('JMP',imm=start)
        self.patch(jump)
        for j in self.loops.pop():self.patch(j)

    def function(self):
        if len(self.scopes)!=1:self.error('functions must be declared at top level')
        self.take('function')
        name=self.name()
        if name in self.functions:self.error('duplicate function')
        self.take('(')
        skip=self.emit('JMP')
        entry=self.emit('ENTER')
        self.nlocal=0
        self.scopes.append({})
        if self.token[1]!=')':
            while True:
                param=self.name()
                self.register(param,True)
                if self.token[1]!=',':break
                self.take(',')
        self.take(')')
        if self.nlocal>255:self.error('too many parameters')
        self.functions[name]=entry,self.nlocal
        self.code[entry][1]=self.nlocal
        self.block(('end',))
        self.take('end')
        self.emit('NIL')
        self.emit('RETURN')
        self.code[entry][3]=self.nlocal
        self.nlocal=None
        self.scopes.pop()
        self.patch(skip)

    def block(self,terminators=()):
        while self.token[0]!='eof' and self.token[1] not in terminators:
            v=self.token[1]
            if v==';':self.take();continue
            if v=='function' or (v=='local' and self.tokens[self.at+1][1]=='function'):
                if v=='local':self.take()
                self.function()
            elif v=='if':
                exits=[]
                while self.token[1] in ('if','elseif'):
                    self.take()
                    self.generate(self.expression())
                    self.take('then')
                    no=self.emit('JFALSE')
                    self.nested('else','elseif','end')
                    exits.append(self.emit('JMP'))
                    self.patch(no)
                if self.token[1]=='else':
                    self.take()
                    self.nested('end')
                self.take('end')
                for j in exits:self.patch(j)
            elif v=='while':
                self.take()
                start=len(self.code)
                self.generate(self.expression())
                self.take('do')
                no=self.emit('JFALSE')
                self.loops.append([])
                self.nested('end')
                self.loop_end(start,no)
            elif v=='for':
                self.take()
                var=self.name()
                self.take('=')
                self.generate(self.expression())
                self.take(',')
                self.generate(self.expression())
                if self.token[1]==',':
                    self.take()
                    self.generate(self.expression())
                else:self.emit('INT',imm=1)
                self.take('do')
                self.scopes.append({})
                step,limit,i,visible=[self.register(s,True) for s in ('$step','$end','$i',var)]
                for r in (step,limit,i):self.emit('SET',imm=r)
                start=len(self.code)
                self.emit('GET',imm=step)
                self.emit('INT',imm=0)
                self.emit('GT')
                neg=self.emit('JFALSE')
                self.emit('GET',imm=i);self.emit('GET',imm=limit);self.emit('LE')
                done=self.emit('JMP')
                self.patch(neg)
                self.emit('GET',imm=step);self.emit('INT',imm=0);self.emit('LT')
                zero=self.emit('JFALSE')
                self.emit('GET',imm=i);self.emit('GET',imm=limit);self.emit('GE')
                self.patch(done)
                no=self.emit('JFALSE')
                self.emit('GET',imm=i);self.emit('SET',imm=visible)
                self.loops.append([zero])
                self.block(('end',))
                self.emit('GET',imm=i);self.emit('GET',imm=step);self.emit('ADD')
                self.emit('SET',imm=i)
                self.loop_end(start,no)
                self.scopes.pop()
            elif v=='break':
                if not self.loops:self.error('break outside loop')
                self.take()
                self.loops[-1].append(self.emit('JMP'))
            elif v=='return':
                self.take()
                if self.token[1] in (';','end','else','elseif','<eof>'):self.emit('NIL')
                else:self.generate(self.expression())
                self.emit('RETURN')
            elif self.token[0]=='name':
                local=v=='local'
                if local:self.take()
                name=self.name()
                if not local and self.token[1]=='[':
                    reg=self.register(name)
                    if not isinstance(reg,tuple):self.error('expected fixed array')
                    self.take()
                    self.generate(self.expression())
                    self.emit('INDEX',imm=reg[1])
                    self.take(']');self.take('=')
                    self.generate(self.expression())
                    self.emit('ASET',imm=reg[0])
                elif local or self.token[1]=='=':
                    if self.token[1]=='=':
                        self.take()
                        if local and (self.token[1]=='{' or [t[1] for t in self.tokens[self.at:self.at+3]]==['exs','.','array']):
                            self.array(name)
                            continue
                        self.generate(self.expression())
                    else:self.emit('NIL')
                    reg=self.register(name,local)
                    if isinstance(reg,tuple):self.error('array cannot be reassigned')
                    self.emit('SET',imm=reg)
                else:
                    self.at-=1
                    node=self.expression()
                    if node[0]!='call':self.error('expected assignment or call')
                    self.generate(node)
                    self.emit('POP')
            else:self.error('expected statement')

def compile_source(data):
    if not 0<len(data)<=262144 or b'\0' in data:raise CompileError('expected 1..262144 bytes of ASCII Lua')
    text=data.decode('ascii')
    resources={}
    required=[]
    for line in text.splitlines():
        if not line.strip().startswith('--@'):continue
        parts=line.strip()[3:].split()
        if len(parts)!=2:raise CompileError('expected --@resource value')
        key,value=parts
        if key=='require':
            if value not in API or len(required)>=96:raise CompileError('invalid required service')
            required.append(API[value][0])
        else:
            if key not in ('ram','cache','workspace','extended') or key in resources or not value.isdecimal():
                raise CompileError('invalid or duplicate resource '+key)
            size=int(value)
            if key=='extended':
                if size!=1:raise CompileError('use --@extended 1')
            elif size>1048576 or size<64 or size%(512 if key=='cache' else 4):
                raise CompileError('invalid size for '+key)
            resources[key]=size
    if len(data)>65536 and not resources.get('extended'):raise CompileError('use --@extended 1 above 64 KiB')
    budget=resources.get('ram',0)
    c=Compiler(text)
    c.block()
    c.emit('NIL')
    c.emit('RETURN')
    for pos,name in c.calls:
        if name not in c.functions:raise CompileError('undefined function '+name)
        entry,n=c.functions[name]
        if n!=c.code[pos][1]:raise CompileError('wrong argument count for '+name)
        c.patch(pos,entry)
    if budget and budget<4*(c.nglobal+1):raise CompileError('variables exceed requested RAM')
    identity=zlib.crc32(data)
    # One checked sector per page. Pages carry the source ID and ordinal.
    def sector(data):
        data=data.ljust(508,b'\0')
        return data+struct.pack('>I',zlib.crc32(data))
    for row in c.code:
        if row[0] in (OP['JMP'],OP['JFALSE'],OP['JTRUE'],OP['USER']):row[3]*=8
    fields=[0x103,identity,len(data),8*len(c.code),c.nglobal,budget,resources.get('cache',0),
            resources.get('workspace',0),resources.get('extended',0),len(required),*required]
    blob=sector(b'EXSLUA3\0'+struct.pack('>'+str(len(fields))+'I',*fields))
    pages=[]
    for i in range(0,len(c.code),62):
        block=b''.join(struct.pack('>BBHI',*row) for row in c.code[i:i+62])
        pages.append(sector(struct.pack('>II',identity,len(pages))+block))
    return blob+b''.join(pages)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('sources',nargs='+',type=Path)
    p.add_argument('-o','--out',type=Path,default=Path('SCRIPTS'))
    args=p.parse_args()
    outputs={}
    paths=[file for item in args.sources for file in
           (sorted(p for p in item.iterdir() if p.suffix.lower()=='.lua') if item.is_dir() else [item])]
    if not paths:p.error('no Lua source files found')
    for path in paths:
        if path.suffix.lower()!='.lua':p.error('expected a .LUA source file')
        stem=path.stem.upper()
        if not re.fullmatch('[A-Z0-9_]{1,8}',stem) or stem in outputs:p.error('use unique 8.3 names')
        try:outputs[stem]=compile_source(path.read_bytes())
        except (ValueError,RecursionError) as e:p.error(f'{path} {e}')
    args.out.mkdir(exist_ok=True,parents=True)
    for name,data in outputs.items():
        dest=args.out/(name+'.XL3')
        dest.write_bytes(data)
        print(dest,len(data))
