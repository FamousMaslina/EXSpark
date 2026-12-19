"""Compile EXSpark's documented Lua subset into bounded camera caches.

Original .LUA sources are retained. Run with Python3 and a card staging root.
No device or firmware access occurs; only SCRIPTS/*.LBC is generated.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import struct
import zlib

SOURCE_LIMIT=384
CACHE_LIMIT=384
OP={name:i+1 for i,name in enumerate('INT STR BOOL NIL GET SET CALL ADD SUB MUL DIV FLOOR MOD EQ NE LT LE GT GE CONCAT NOT NEG JMP JFALSE JTRUE DUP POP RETURN'.split())}
BINARY={'+':'ADD','-':'SUB','*':'MUL','/':'DIV','//':'FLOOR','%':'MOD','==':'EQ','~=':'NE',
        '<':'LT','<=':'LE','>':'GT','>=':'GE','..':'CONCAT'}
PRECEDENCE={'or':1,'and':2,'==':3,'~=':3,'<':3,'<=':3,'>':3,'>=':3,'..':4,'+':5,'-':5,'*':6,'/':6,'//':6,'%':6}
RESERVED=set('if then else end while do break return local true false nil not and or'.split())
API_NAMES=('exsapi.delay','print','exsapi.clear','exsapi.live_view','exsapi.ticks',
           'exsapi.osd_claim','exsapi.osd_size','exsapi.osd_at','exsapi.osd_text',
           'exsapi.osd_release','exsapi.draw_text')
API={name:i+1 for i,name in enumerate(API_NAMES)}

class CompileError(ValueError):pass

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
            if len(value.encode('ascii'))>23:raise CompileError(f'line {line}: string exceeds23bytes')
            tokens.append(('string',value,line));continue
        name=re.match(r'[A-Za-z_][A-Za-z_0-9]*',source[at:])
        if name:
            value=name[0];at+=len(value);tokens.append(('name',value,line));continue
        number=re.match(r'[0-9]+',source[at:])
        if number:
            value=int(number[0]);at+=len(number[0])
            if at<len(source) and (source[at].isalpha() or source[at]=='_' or (source[at]=='.' and not source.startswith('..',at))):
                raise CompileError(f'line {line}: only decimal integers are supported')
            tokens.append(('integer',value,line));continue
        pair=source[at:at+2]
        if pair in ('==','~=','<=','>=','..','//'):tokens.append(('punct',pair,line));at+=2;continue
        if c not in '=<>+-*/%().,;':raise CompileError(f'line {line}: unsupported syntax {c!r}')
        tokens.append(('punct',c,line));at+=1
    tokens.append(('eof','<eof>',line));return tokens

class Compiler:
    def __init__(self,source,test_api=False):
        self.tokens=tokenize(source);self.at=0;self.code=[];self.pool=bytearray();self.strings={}
        self.globals={};self.scopes=[{}];self.used=set();self.loops=[];self.depth=0
        self.api={**API,**({'exsapi.record':255} if test_api else {})}
    @property
    def token(self):return self.tokens[self.at]
    def take(self,value=None):
        token=self.token
        if value is not None and token[1]!=value:self.error(f'expected {value!r}')
        self.at+=1;return token
    def error(self,message):raise CompileError(f'line {self.token[2]}: {message}')
    def name(self):
        token=self.token
        if token[0]!='name' or token[1] in RESERVED:self.error('expected variable/function name')
        self.at+=1;return token[1]
    def register(self,name,local=False):
        if not local:
            for scope in reversed(self.scopes):
                if name in scope:return scope[name]
            if name in self.globals:return self.globals[name]
        free=next((i for i in range(8) if i not in self.used),None)
        if free is None:self.error('eight-variable limit')
        self.used.add(free)
        if local:self.scopes[-1][name]=free
        else:self.globals[name]=free
        return free
    def constant(self,value):
        if value not in self.strings:
            self.strings[value]=len(self.pool);self.pool.extend(value.encode('ascii')+b'\0')
        return self.strings[value]
    def emit(self,op,arg=0,imm=0,line=None):
        if op in ('MUL','DIV','FLOOR','NEG','CONCAT'):self.error('unsupported operator')
        if len(self.code)>=40:self.error('40-instruction limit')
        self.code.append([OP[op],arg,self.token[2] if line is None else line,imm&0xffffffff])
        return len(self.code)-1
    def patch(self,at,target=None):self.code[at][3]=len(self.code) if target is None else target
    def expression(self,min_precedence=1):
        self.depth+=1
        if self.depth>8:self.error('expression nesting limit')
        token=self.take();kind,value,line=token
        if kind in ('integer','string'):node=(kind,value,line)
        elif value in ('true','false','nil'):node=('literal',value,line)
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
                if len(args)>3:self.error('three-argument limit')
                if name not in ('print','tostring','error') and not re.fullmatch(r'exsapi\.[A-Za-z_][A-Za-z_0-9]*',name):self.error('only exsapi and documented built-ins may be called')
                if len(name)>23:self.error('API name length limit')
                node=('call',name,args,line)
            else:
                if '.' in name:self.error('table field reads unsupported')
                node=('variable',self.register(name),line)
        else:self.error('expected expression')
        while (level:=PRECEDENCE.get(self.token[1],0))>=min_precedence:
            operator=self.take()[1]
            node=('binary',operator,node,self.expression(level+(operator!='..')),line)
        self.depth-=1;return node
    def generate(self,node):
        kind=node[0];line=node[-1]
        if kind=='integer':
            if not 0<=node[1]<=2147483647:self.error('signed32integer range')
            self.emit('INT',imm=node[1],line=line)
        elif kind=='string':self.emit('STR',imm=self.constant(node[1]),line=line)
        elif kind=='literal':self.emit('NIL' if node[1]=='nil' else 'BOOL',imm=node[1]=='true',line=line)
        elif kind=='variable':self.emit('GET',arg=node[1],line=line)
        elif kind=='call':
            args=node[2]
            arity=(1,1,0,0,0,1,2,2,3,0,3)
            if node[1] in API and len(args)!=arity[API[node[1]]-1]:self.error('wrong number of arguments')
            if node[1]=='exsapi.osd_claim':
                names=['AUTO','S1','S2','S3','S4','S5','RSlot']
                if args[0][0]!='string' or args[0][1] not in names:self.error('expected a slot name')
                args=[('integer',names.index(args[0][1]),line)]
            for arg in args:self.generate(arg)
            if node[1] not in self.api:self.error('unsupported API function: '+node[1])
            self.emit('CALL',arg=len(node[2]),imm=self.api[node[1]],line=line)
        elif kind=='unary':
            if node[1]=='-' and node[2][0]=='integer' and node[2][1]==2147483648:self.emit('INT',imm=0x80000000,line=line)
            else:self.generate(node[2]);self.emit('NOT' if node[1]=='not' else 'NEG',line=line)
        elif kind=='binary':
            self.generate(node[2]);operator=node[1]
            if operator in ('and','or'):
                self.emit('DUP',line=line);jump=self.emit('JFALSE' if operator=='and' else 'JTRUE',line=line)
                self.emit('POP',line=line);self.generate(node[3]);self.patch(jump)
            else:self.generate(node[3]);self.emit(BINARY[operator],line=line)
    def block(self,terminators=()):
        while self.token[0]!='eof' and self.token[1] not in terminators:
            value=self.token[1];line=self.token[2]
            if value==';':self.take();continue
            if value in ('if','while'):
                self.take();loop=value=='while';begin=len(self.code)
                self.generate(self.expression());self.take('do' if loop else 'then');jump=self.emit('JFALSE',line=line)
                if len(self.scopes)>=9:self.error('block nesting limit')
                self.scopes.append({})
                if loop:self.loops.append([])
                self.block(('end','else'))
                has_else=self.token[1]=='else'
                if has_else:
                    if loop:self.error('while cannot have else')
                    self.take();end=self.emit('JMP',line=line);self.patch(jump);self.used.difference_update(self.scopes.pop().values());self.scopes.append({})
                    self.block(('end',));self.patch(end)
                elif loop:
                    self.emit('JMP',imm=begin,line=line)
                self.take('end')
                if not has_else:self.patch(jump)
                if loop:
                    for stop in self.loops.pop():self.patch(stop)
                self.used.difference_update(self.scopes.pop().values())
            elif value=='break':
                self.take()
                if not self.loops:self.error('break outside loop')
                self.loops[-1].append(self.emit('JMP',line=line))
            elif value=='return':self.take();self.emit('RETURN',line=line)
            elif value=='local' or self.token[0]=='name':
                local=value=='local'
                if local:self.take()
                name=self.name()
                if self.token[1]=='=' or local:
                    if self.token[1]=='=':self.take();node=self.expression()
                    else:node=('literal','nil',line)
                    self.generate(node);register=self.register(name,local)
                    self.emit('SET',arg=register,line=line)
                else:
                    self.at-=1;node=self.expression()
                    if node[0]!='call':self.error('only calls can be expression statements')
                    self.generate(node);self.emit('POP',line=line)
            else:self.error('unsupported statement')

def compile_source(source_bytes,*,_test_api=False):
    if not source_bytes or len(source_bytes)>SOURCE_LIMIT:raise CompileError('source must contain1..384bytes')
    try:source=source_bytes.decode('ascii')
    except UnicodeDecodeError as e:raise CompileError('ASCII Lua source required') from e
    if '\0' in source:raise CompileError('NUL in source')
    compiler=Compiler(source,_test_api);compiler.block();compiler.emit('RETURN')
    # Check every reachable stack height, including branches and loop joins.
    pending=[(0,0)];seen={}
    while pending:
        pc,height=pending.pop()
        if pc in seen:
            if seen[pc]!=height:raise CompileError('inconsistent expression stack')
            continue
        if not 0<=pc<len(compiler.code):raise CompileError('invalid generated branch')
        seen[pc]=height;op,arg,line,imm=compiler.code[pc]
        if op==OP['RETURN']:continue
        need=2 if OP['ADD']<=op<=OP['CONCAT'] else arg if op==OP['CALL'] else 1 if op in (OP['SET'],OP['NOT'],OP['NEG'],OP['JFALSE'],OP['JTRUE'],OP['DUP'],OP['POP']) else 0
        if height<need:raise CompileError(f'line {line}: invalid expression stack')
        change=1 if op<=OP['GET'] or op==OP['DUP'] else 1-arg if op==OP['CALL'] else -1 if OP['ADD']<=op<=OP['CONCAT'] or op in (OP['SET'],OP['JFALSE'],OP['JTRUE'],OP['POP']) else 0
        height+=change
        if not 0<=height<=6:raise CompileError(f'line {line}: six-value stack limit')
        if op in (OP['JMP'],OP['JFALSE'],OP['JTRUE']):pending.append((imm,height))
        if op!=OP['JMP']:pending.append((pc+1,height))
    body=b''.join(struct.pack('>BBHI',*instruction) for instruction in compiler.code)+compiler.pool
    length=32+len(body)
    if length>CACHE_LIMIT:raise CompileError(f'cache needs{length}bytes; limit384')
    header=b'EXSLUA2\0'+struct.pack('>HHIHHHHII',2,32,zlib.crc32(source_bytes),len(source_bytes),len(compiler.code),0,len(compiler.pool),length,zlib.crc32(body))
    assert len(header)==32
    return header+body


def make_cfg(index):
    body=struct.pack('>4I',0x45585332,index,0,1).ljust(508,b'\0')
    return body+struct.pack('>I',zlib.crc32(body))

def prepare(card):
    root=card/'SCRIPTS'
    root.mkdir(exist_ok=True)
    outputs={}
    for source in sorted(root.iterdir()):
        if source.suffix.upper()!='.LUA':continue
        if not re.fullmatch('[a-zA-Z0-9_]{1,8}',source.stem):raise CompileError('8.3 filename required')
        target=source.with_suffix('.LBC')
        outputs[target]=compile_source(source.read_bytes())
    if len(outputs)>8:raise CompileError('eight script limit')
    for p in root.iterdir():
        if p.suffix.upper()=='.LBC' and p not in outputs:raise CompileError('orphan cache '+p.name)
    for path,blob in outputs.items():path.write_bytes(blob)
    for i in range(2):
        path=card/f'EXS{i}.CFG'
        if not path.exists():path.write_bytes(make_cfg(i))
    return [p.name for p in outputs]

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('card_root',type=Path)
    print(prepare(parser.parse_args().card_root))
