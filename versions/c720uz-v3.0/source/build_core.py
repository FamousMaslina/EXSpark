from pathlib import Path
from hashlib import sha256
import bundle
HERE=Path(__file__).resolve().parent
BASE=HERE.parents[1]/'z2-v1.1/card/EXSPARK/CORE'
CORE_VERSION='V1.6'
OLD_SHA256='b9964a22d59fdbac9dc0527517d62547e2797c8658210d14aa625369d57ab433'
def assemble():
    original=(BASE/'CORE.BIN').read_bytes()
    assert sha256(original).hexdigest()==OLD_SHA256
    parts=bundle.inspect(original)
    # Fixed-width SPARC string update. Check and rebuild every bank CRC,
    # section and header while preserving all code, relocation and bank sizes.
    import struct,zlib
    def payload(tag):
        abi,start,size,_=parts[tag]
        data=bytearray(original[start:start+size])
        if tag==b'Z2UI':
            assert (abi,start,size,zlib.crc32(data))==(3,6656,994,0x4bcc2af8)
            return tag,abi,data
        if tag!=bundle.C2:
            old=bundle.field('V1.5',10)
            assert data.count(old)==1
            return tag,abi,data.replace(old,bundle.field(CORE_VERSION,10))
        seen=0
        for i in range(struct.unpack_from('>I',data,60)[0]):
            rec=128+16*i
            image,relocs,entry,bss,check,offset=struct.unpack_from('>4HII',data,rec)
            end=offset+image+relocs*4
            assert zlib.crc32(data[offset:end])==check
            seen+=data[offset:offset+image].count(b'V1.5\0\0')
            data[offset:offset+image]=data[offset:offset+image].replace(b'V1.5\0\0',b'V1.6\0\0')
            struct.pack_into('>I',data,rec+8,zlib.crc32(data[offset:end]))
        assert seen==2 and b'V1.5\0\0' not in data
        struct.pack_into('>I',data,68,zlib.crc32(data[80:]))
        struct.pack_into('>I',data,72,zlib.crc32(data[:72]))
        return tag,abi,bytes(data)
    sections=[payload(tag) for tag in parts]
    sections.insert(-1,(b'XL3S',3,b'EXSLUA3\0\x01\x03SCRIPTS\0XL3\0'))
    result=bundle.assemble(sections)
    assert len(result)==len(original)+512 and len(bundle.summary(result))==7
    return result
CORE_SHA256='314a5a7234be4b5c06dee655643fef37838d2cd8f472929464d1d21dee402dc7'
assert sha256(assemble()).hexdigest()==CORE_SHA256
assert (HERE.parent/'shooting-32MB/EXSPARK/CORE/CORE.BIN').read_bytes()==assemble()
print('Core V1.6 verified',CORE_SHA256)
