"""Build the shared EXC5 file from the released V1.3 SPARC program and the V1.4 layouts."""
from pathlib import Path
from hashlib import sha256
import bundle
HERE=Path(__file__).resolve().parent
BASE=HERE.parents[1]/'core-v1.3/card'
CARD=HERE.parent/'card'
if not __debug__:
    raise RuntimeError('Run without -O')
OLD_SHA256='7bb8a15043e6a8047b944db8c8883dc269ae08b22292dabc220859294ea0994b'
def assemble():
    original=(BASE/'EXSPARK/CORE/CORE.BIN').read_bytes()
    assert sha256(original).hexdigest()==OLD_SHA256
    parts=bundle.inspect(original)
    # Fixed-width SPARC string update. Check and rebuild every bank CRC,
    # section and header while preserving all code, relocation and bank sizes.
    import struct,zlib
    def payload(tag):
        abi,start,size,_=parts[tag]
        data=bytearray(original[start:start+size])
        seen=0
        for i in range(struct.unpack_from('>I',data,60)[0]):
            rec=128+16*i
            image,relocs,entry,bss,check,offset=struct.unpack_from('>4HII',data,rec)
            end=offset+image+relocs*4
            assert zlib.crc32(data[offset:end])==check
            seen+=data[offset:offset+image].count(b'V1.3-RC1')
            data[offset:offset+image]=data[offset:offset+image].replace(b'V1.3-RC1',b'V1.4    ')
            struct.pack_into('>I',data,rec+8,zlib.crc32(data[offset:end]))
        assert seen==2 and b'V1.3-RC1' not in data
        struct.pack_into('>I',data,68,zlib.crc32(data[80:]))
        struct.pack_into('>I',data,72,zlib.crc32(data[:72]))
        return tag,abi,bytes(data)
    result=bundle.assemble([(bundle.IQ,3,bundle.program(bundle.QUALITY)),(b'C7MF',3,bundle.program()),(bundle.GUI,3,bundle.program(bundle.LEGACY)),payload(b'C2SP')])
    bundle.summary(result)
    return result
CORE_SHA256='3d3ab6bbef2dc72171b7d405a19e0a0393cf66c97024d9bc0ae2775885c48028'
assert sha256(assemble()).hexdigest()==CORE_SHA256

core=assemble()
assert (CARD/'EXSPARK/CORE/CORE.BIN').read_bytes()==core
for i in (0,1):
    assert (CARD/f'C720{i}.CFG').read_bytes()==bundle.config(i)
print(CORE_SHA256,bundle.summary(core))
