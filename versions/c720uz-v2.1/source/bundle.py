"""EXC5 directory and card-defined C-720UZ layout. No target addresses."""
from struct import pack, unpack_from
from zlib import crc32

VERSION = 'V1.5.1'
MAX_FILE = 512 + 24*8704
C2, GUI = b'C2SP', b'C7UI'

def checksum(tag, data):
    # SPBE carries its own header CRC. Bind its producer ID independently.
    return crc32(data[80:] if tag == C2 else data)

def assemble(sections):
    offsets, body = [], bytearray()
    if not 1<=len(sections)<=24:raise ValueError("section count")
    for tag, abi, data in sections:
        if len(tag)!=4 or not abi or not data:raise ValueError("section identity or size")
        if tag==C2 and len(offsets)+1!=len(sections):raise ValueError("RC4 needs C2SP last")
        body.extend(bytes(-len(body) % 512))
        offsets.append(pack('>4s4I', tag, abi, 512+len(body), len(data), checksum(tag,data)))
        body.extend(data)
    head = pack('>4sII', b'EXC5', 512+len(body), len(offsets)) + b''.join(offsets)
    head = head.ljust(508,b'\0')
    blob = head + pack('>I',crc32(head)) + body
    inspect(blob)
    return blob

def inspect(blob):
    if len(blob)<512:raise ValueError("short directory")
    magic, size, count = unpack_from('>4sII',blob)
    if (magic!=b'EXC5' or size!=len(blob) or size>MAX_FILE or not 1<=count<=24 or
        crc32(blob[:508])!=unpack_from('>I',blob,508)[0]):
        raise ValueError('EXC5 directory')
    result = {}
    end = 512
    for i in range(count):
        tag,abi,start,n,check = unpack_from('>4s4I',blob,12+i*20)
        if (tag in result or not abi or start!=((end+511)&~511) or not n or n>size-start or
            checksum(tag,blob[start:start+n])!=check):
            raise ValueError('section bounds, identity or CRC')
        end = start+n
        result[tag]=(abi,start,n,check)
    if end!=size:
        raise ValueError('trailing bytes')
    return result

def field(s,n):
    b=s.encode('ascii')
    if len(b)>=n or any(c<32 or c>90 for c in b):
        raise ValueError(s)
    return b.ljust(n,b'\0')

# Action, capability mask, label and two state strings. Status rows are read only.
RAW, MENU, SWAP, EXIT, INFO, THEME, WRAP, RECALL, MIRRORS, HOLD = range(1,11)
DOUBLE, WB, PAPER, BULB = 11,12,13,14
MF, STEP, MAG, PEAK = range(15,19)
PAGES = [
    ('FEATURES', [
        (RAW,1,'RAW','OFF','ON'),
        (SWAP,4,'FLASH TAP','',''),
        (DOUBLE,4,'DOUBLE TAP','',''),
        (HOLD,4,'FLASH HOLD','',''),
        (BULB,128,'BULB','OFF','ON'),
        (WB,16,'WHITE BAL','',''),
        (PAPER,16,'SET WB','LOCK',''),
        (EXIT,0,'CLOSE','','')]),
    ('DISPLAY', [
        (THEME,256,'PANEL','DARK','LIGHT'),
        (WRAP,256,'ROW ENDS','WRAP','STOP'),
        (RECALL,256,'REOPEN','HOME','LAST'),
        (EXIT,0,'CLOSE','','')]),
    ('STATUS', [
        (MIRRORS,2,'CFG SAVE','SESSION','READY'),
        (INFO,1,'RAW SIZE','2016X1500',''),
        (INFO,1,'RAW DEPTH','10 BIT',''),
        (INFO,0,'CORE',VERSION,''),
        (INFO,0,'HAL','1.1',''),
        (EXIT,0,'CLOSE','','')]),
    ('HELP', [
        (INFO,4,'NO MENU','HOLD 3S',''),
        (INFO,4,'DOUBLE','0.35 SEC',''),
        (INFO,0,'FLASH HEAD','DOWN',''),
        (INFO,0,'L/R','TABS',''),
        (INFO,0,'UP/DOWN','ROWS',''),
        (INFO,0,'OK','CHANGE',''),
        (INFO,1,'RAW RESET','RESTART',''),
        (EXIT,0,'CLOSE','','')])
]

LEGACY = PAGES[:]
PAGES.append(('MF', [
    (MF,8,'MANUAL','OFF','ON'),
    (STEP,8,'STEP','FINE','COARSE'),
    (MAG,8,'MAGNIFY','',''),
    (PEAK,8,'PEAKING','',''),
    (EXIT,8,'CLOSE','','')]))

# V2.0 reads C7IQ. Earlier USER versions keep C7MF or C7UI.
IQ = b'C7IQ'
ISO, HIGH, JPEG = 22, 23, 24
HELP = PAGES[3][1]
IMAGE = ('IMAGE', [
    (ISO,128,'ISO STD','',''),
    (HIGH,128,'H-ISO 1800','OFF','ON'),
    (JPEG,128,'JPEG QUAL','',''),
    (EXIT,0,'CLOSE','','')])
# The footer already describes navigation. Preserve the 1344-byte GUI cache.
QUALITY = PAGES[:3]+[('HELP',HELP[:3]+HELP[-1:]),IMAGE,PAGES[4]]

# Only V2.1 consumes this page set. Drop the redundant HAL status line
# so the profile still fits the 1344-byte interpreter cache.
AF = b'C7AF'
TUNE = 25
TUNED = [PAGES[0],
         ('IMAGE', IMAGE[1][:-1]+[(TUNE,8,'AF TUNE','OFF','ON'), IMAGE[1][-1]]),
         ('STATUS',[r for r in PAGES[2][1] if r[2]!='HAL']),
         QUALITY[3], PAGES[1], PAGES[4]]

def program(pages=PAGES):
    tabs,rows=bytearray(),bytearray()
    for label,items in pages:
        if not label or not items:raise ValueError("empty tab")
        tabs+=bytes((len(rows)//36,len(items)))+field(label,14)
        for op,mask,name,off,on in items:
            needs={TUNE:8,ISO:128,HIGH:128,JPEG:128,MF:8,STEP:8,MAG:8,PEAK:8,RAW:1,SWAP:4,DOUBLE:4,WB:16,PAPER:16,BULB:128,EXIT:0,INFO:0,THEME:256,WRAP:256,RECALL:256,MIRRORS:2,HOLD:4}
            if not name or op not in needs or mask&needs[op]!=needs[op]:
                raise ValueError("invalid row or missing service requirement")
            rows+=pack('<HH',op,mask)+field(name,12)+field(off,10)+field(on,10)
    p=pack('<4sH6B',b'GUI3',0x0101,len(pages),len(rows)//36,RAW,MENU,MENU,RAW)
    p+=field('EXS',5)+b''.join(field(s,21) for s in (
        'L/R TABS   OK SELECT','SAVED','SESSION ONLY','SAVE FAILED','RAW BUSY'))
    if len(p)!=122 or not 1<=len(pages)<=8 or len(rows)>32*36:raise ValueError("GUI3 dimensions")
    if len(p+tabs+rows)>1344:raise ValueError("RC1 GUI cache limit")
    return p+tabs+rows

def config(i, *, raw_exif=False):
    # Keep blank B6 mirrors for migration tests. B7 packaged defaults
    # explicitly mark RAW EXIF ON with the fresh mirror generation.
    body=pack('<4sIII',b'C7P1',i,0,0).ljust(48,b'\0')
    if raw_exif:
        body+=pack('<II',0x37465845,0)
    body=body.ljust(508,b'\0')
    return body+pack('<I',crc32(body))

def summary(blob):
    """Describe the envelope, checking both Olympus header contracts."""
    result={}
    for tag,(abi,start,n,check) in inspect(blob).items():
        part=blob[start:start+n]
        if tag==C2 and (abi!=4 or n<=512 or part[:8]!=b'EXSPK1\0\0' or
                        unpack_from('>4I',part,64)!=(n,check,crc32(part[:72]),4)):
            raise ValueError('C2SP header')
        if tag in (AF,IQ,GUI,b"C7MF") and (abi!=3 or not 122<=n<=1344 or part[:6]!=b'GUI3\x01\x01' or
                         not 1<=part[6]<=8 or not 1<=part[7]<=32 or
                         122+16*part[6]+36*part[7]!=n):
            raise ValueError('GUI3 header')
        result[tag.decode('ascii')]=dict(abi=abi,offset=start,bytes=n,crc32=f'{check:08X}')
    return result

if __name__=='__main__':
    import json,sys
    from pathlib import Path
    print(json.dumps(summary(Path(sys.argv[1]).read_bytes()),indent=2))
