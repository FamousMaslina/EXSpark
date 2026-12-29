"""Build a single EXC5 card for SPARClite, ST20 and SX745 ARM."""
from hashlib import sha256
from pathlib import Path
import bundle
import struct
from zlib import crc32

HERE=Path(__file__).resolve().parent
VERSION='V1.5'
# GUI3 rows have the same fixed-width, little-endian wire format as C7AF.
# Z2-specific actions start at 26. The status panel is read-only.
CLOSE = (4,0,'CLOSE','','')
PAGES = [
    ('FEATURES', [(1,1,'SAVE AS','',''),(26,2,'SKIP DATE','OFF','ON'),
                  (27,4,'FLASH KEY','STOCK','ISO'),CLOSE]),
    ('IMAGE', [(22,128,'ISO','',''),(28,128,'EXT AUTO','OFF','ON'),
               (29,128,'MIN AUTO','',''),(30,128,'MAX AUTO','',''),CLOSE]),
    ('DISPLAY', [(31,256,'M EV METER','OFF','ON'),(7,256,'ROW ENDS','WRAP','STOP'),CLOSE]),
    ('STATUS', [(5,0,'CORE',VERSION,''),(5,0,'HAL','1.2 ARM',''),
                (5,0,'FW','Z2 V1.0',''),(9,2,'PREFS','',''),CLOSE]),
    ('HELP', [(5,0,'LEFT RIGHT','TABS',''),(5,0,'UP DOWN','ROWS',''),
              (5,0,'OK','CHANGE',''),(5,0,'MENU','CLOSE',''),CLOSE])]
def profile():
    tabs, rows = bytearray(),bytearray()
    for title, items in PAGES:
        tabs += bytes([len(rows)//36,len(items)]) + bundle.field(title,14)
        for op, mask, label, off, on in items:
            rows += struct.pack('<HH',op,mask)+bundle.field(label,12)+bundle.field(off,10)+bundle.field(on,10)
    header = struct.pack('<4sH6B',b'GUI3',0x102,len(PAGES),len(rows)//36,2,1,0,0)
    header += bundle.field('EXS',5)+b''.join(bundle.field(s,21) for s in
               ['L/R TABS   OK SELECT','SAVED','SESSION ONLY','SAVE FAILED','RAW BUSY'])
    assert len(header)==122 and len(header+tabs+rows)<=1344
    return header+tabs+rows

def sparc(data):
    block = bytearray(data)
    assert block.count(b'V1.4.1')==2
    for i in range(struct.unpack_from('>I',block,60)[0]):
        pos = 128+16*i
        size,rel,entry,bss,check,start = struct.unpack_from('>4HII',block,pos)
        end = start+size+4*rel
        assert crc32(block[start:end])==check
        block[start:start+size] = block[start:start+size].replace(b'V1.4.1',b'V1.5\0\0')
        struct.pack_into('>I',block,pos+8,crc32(block[start:end]))
    struct.pack_into('>I',block,68,crc32(block[80:]))
    struct.pack_into('>I',block,72,crc32(block[:72]))
    assert b'V1.4.1' not in block
    return block

def assemble():
    # Keep the published V1.4.1 SPARC banks and regenerate the menu programs.
    old=HERE.parents[1]/'c2-v3.3/card/EXSPARK/CORE/CORE.BIN'
    previous=old.read_bytes()
    assert sha256(previous).hexdigest()=='4f27417e7f6c2c7e040cec1bbd0ec3ef6371d3bc7e36249faaba29482538c47c'
    _,offset,size,_=bundle.inspect(previous)[bundle.C2]
    sections=[(tag,3,bundle.program(pages)) for tag,pages in (
        (bundle.AF,bundle.TUNED),(bundle.IQ,bundle.QUALITY),
        (b'C7MF',bundle.PAGES),(bundle.GUI,bundle.LEGACY))]
    sections.extend([(b'Z2UI',3,profile()),(bundle.C2,4,sparc(previous[offset:offset+size]))])
    return bundle.assemble(sections)

def config(slot):
    # Save mode, date, Flash, ISO, extended Auto, min/max, meter, stop.
    body = struct.pack('<4sII9B',b'Z2P1',slot,0,0,0,0,0,0,1,13,1,0).ljust(508,b'\0')
    return body+struct.pack('<I',crc32(body))

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    core=assemble()
    assert sha256(core).hexdigest()=='b9964a22d59fdbac9dc0527517d62547e2797c8658210d14aa625369d57ab433'
    print('Core V1.5',sha256(core).hexdigest())
