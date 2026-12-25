"""C1 assembler. Keep expressions symbolic through final relaxation."""
import re
from dataclasses import dataclass
from common import PRIMARY, OPS, MASK, signed

SYMBOL = r'[A-Za-z_.$][\w.$]*'
BRANCH = ('j', 'cj', 'fcall')


def encode(op, n):
    if op in (2, 6) or not 0 <= op < 16 or not -(1<<31) <= n <= MASK:
        raise ValueError(f'bad C1 instruction {op} {n}')
    n = signed(n)
    upper = (~n if n < 0 else n) >> 4
    prefix = []
    if upper or n < 0:
        prefix.append((0x60 if n < 0 else 0x20) | (upper & 15))
        while (upper := upper >> 4):
            prefix.append(0x20 | (upper & 15))
    return bytes(prefix[::-1]+[op*16+(n & 15)])


def expression(arg):
    try:
        n = int(arg, 0)
    except ValueError:
        match = re.fullmatch(f'({SYMBOL})([+-].+)?', arg)
        if not match:
            raise ValueError('bad expression '+arg)
        return match[1], int(match[2] or '0', 0)
    if not -(1<<31) <= n <= MASK:
        raise ValueError('operand outside 32 bits')
    return None, n


@dataclass
class Record:
    op: str
    arg: str
    size: int = 0
    data: bytes = b''
    ref: str = ''
    add: int = 0

    def init(self):
        if self.op == ':':
            if not re.fullmatch(SYMBOL, self.arg):
                raise ValueError('invalid label')
        elif self.op == '.hex':
            self.data = bytes.fromhex(self.arg)
            self.size = len(self.data)
        elif self.op in ('.zero', '.align'):
            self.add = int(self.arg,0)
            if self.op == '.align':
                if self.add not in (1,2,4,8,16,32,64):
                    raise ValueError('unsupported alignment')
            elif 0 <= self.add <= 1<<24:
                self.size = self.add
            else:
                raise ValueError('invalid zero fill')
        elif self.op in OPS:
            if self.arg:
                raise ValueError('unexpected argument')
            self.op, self.add = 'opr', OPS.index(self.op)
            self.size = len(encode(15, self.add))
        else:
            if self.op not in PRIMARY + ['.word','.byte','.short'] or self.op in ('pfix','nfix'):
                raise ValueError('unknown instruction (use .byte for raw prefixes)')
            self.ref, self.add = expression(self.arg)
            self.size = {'.word':4,'.byte':1,'.short':2}.get(self.op,1)
        return self

    def emit(self, pc, syms):
        if self.op in ('.align','.zero'):
            return bytes(self.size)
        if self.op in (':','.hex'):
            return self.data
        n = self.add
        if self.ref:
            if self.ref not in syms:
                raise ValueError('undefined symbol '+self.ref)
            n += syms[self.ref]
            if self.op in BRANCH:
                n -= pc+self.size
            n &= MASK
        if self.op.startswith('.'):
            if not -(1<<(8*self.size-1)) <= n < 1<<(8*self.size):
                raise ValueError('data out of range')
            return (n & MASK).to_bytes(4,'little')[:self.size]
        data = encode(PRIMARY.index(self.op),n)
        return b'\x20'*(self.size-len(data))+data


def parse(source, unit=0):
    records, private = [], set()
    for no, raw in enumerate(source.splitlines(),1):
        try:
            s = re.split(r'[;#]',raw)[0].strip()
            if ':' in s:
                name,s = s.split(':',1)
                records.append(Record(':',name.strip()).init())
            if not s.strip():
                continue
            fields = s.split(None,1)
            op, args = fields[0].lower(), fields[1] if len(fields)>1 else ''
            if op == '.local':
                private.add(args)
                continue
            if op == 'ret' and not args:
                records.extend(parse('ldl 0\njab'))
                continue
            for arg in args.split(',') if op in ('.byte','.short','.word') else [args]:
                records.append(Record(op,arg.strip()).init())
        except ValueError as exc:
            raise ValueError(f'line {no}, {raw}: {exc}') from exc
    for r in records:
        if r.op == ':' and (r.arg in private or r.arg.startswith('.')):
            r.arg = f'.{unit}.{r.arg}'
        if r.ref and (r.ref in private or r.ref.startswith('.')):
            r.ref = f'.{unit}.{r.ref}'
    return records


def link(units, base, extern=None):
    records = [r for i,src in enumerate(units) for r in parse(src,i)]
    if not records or not 0 <= base <= MASK:
        raise ValueError('empty link or invalid base')
    while True:
        syms, pc = dict(extern or {}), base
        for r in records:
            if r.op == ':':
                if r.arg in syms:
                    raise ValueError('duplicate label '+r.arg)
                syms[r.arg] = pc
            elif r.op == '.align':
                r.size = -pc % r.add
            pc += r.size
        if pc > MASK+1 or pc-base > 64<<20:
            raise ValueError('image too large')
        buf, changed, relocs = bytearray(), False, []
        pc = base
        for r in records:
            data = r.emit(pc,syms)
            if r.ref:
                relocs.append((pc-base,r.op,r.ref,r.add,len(data)))
            pc += r.size
            if len(data)>r.size:
                changed=True
                r.size=len(data)
            buf.extend(data)
        if not changed:
            return bytes(buf),syms,relocs
