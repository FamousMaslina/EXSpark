"""Independent CORE header/ELF/relocation/panel audit and V1 preservation pin."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import zlib

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
V1=LOADER/'releases/C2-EXSPARK-LOADER-V1'
FW_HASH='ffaf10770b2a4f6d784de3ab6b42c3acf1c50dda22c717f158f7f1155c063974'


def audit(build,out):
    core=(build/'CORE.BIN').read_bytes();elf=(build/'core.elf').read_bytes()
    assert sha256((V1/'Firmware/firmware.bin').read_bytes()).hexdigest()==FW_HASH
    assert core[:8]==b'EXSPK1\0\0'
    assert core[8:40].hex()=='9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8'
    abi,header,image,memory,entry,relocs,total,bodycrc,headcrc,flags=struct.unpack('>10I',core[40:80])
    assert abi==1 and header==80 and flags==0
    assert 8<=image<=8192 and image%8==0 and image<=memory<=20480 and memory%8==0
    assert entry<image and entry%4==0 and relocs<=256 and total==len(core)==80+image+relocs*8
    assert bodycrc==zlib.crc32(core[80:]) and headcrc==zlib.crc32(core[:72])
    assert elf[:7]==b'\x7fELF\x01\x02\x01'
    h=struct.unpack_from('>HHIIIIIHHHHHH',elf,16);assert h[:3]==(2,2,1) and h[3]==entry
    sections=[struct.unpack_from('>10I',elf,h[5]+i*h[10]) for i in range(h[11])]
    allocated=[]
    for sh in sections:
        if sh[1]==2:
            for at in range(sh[4],sh[4]+sh[5],sh[9]):
                name,value,size,info,other,index=struct.unpack_from('>IIIBBH',elf,at)
                assert not name or index!=0,'Undefined symbol'
        if not sh[2]&2 or not sh[5]:continue
        assert sh[3]+sh[5]<=memory
        if sh[1]==8:
            assert sh[2]&1 and sh[3]>=image,'BSS overlaps stored image'
        else:
            assert sh[1]==1 and not sh[2]&1 and sh[3]+sh[5]<=image
            assert elf[sh[4]:sh[4]+sh[5]]==core[80+sh[3]:80+sh[3]+sh[5]]
        allocated.append({'address_offset':hex(sh[3]),'bytes':sh[5],'flags':sh[2],'type':sh[1]})
    offsets=[]
    for i in range(relocs):
        tag,target=struct.unpack_from('>II',core,80+image+i*8)
        kind,at=tag>>24,tag&0xffffff
        assert at%4==0 and at+4<=image and target<memory and kind in (3,9,12)
        assert not offsets or at>offsets[-1]
        offsets.append(at);w=struct.unpack_from('>I',core,80+at)[0]
        if kind==3:assert w==target
        elif kind==9:assert w>>30==0 and (w>>22)&7==4 and w&0x3fffff==target>>10
        else:assert w>>30>=2 and w&8192 and not w&0x1c00 and w&1023==target&1023
    previous=(V1/'card/EXSPARK/CORE/CORE.BIN').read_bytes()
    result={'status':'passed','core_sha256':sha256(core).hexdigest(),'file_bytes':len(core),
        'image_bytes':image,'memory_bytes':memory,'entry_offset':hex(entry),'relocations':relocs,
        'allocated_sections':allocated,'firmware_sha256':FW_HASH,'firmware_changed':False,
        'firmware_patch_map_sha256':sha256((V1/'patch-map.json').read_bytes()).hexdigest(),
        'replacement_map':{'file':'EXSPARK/CORE/CORE.BIN','operation':'replace complete card file',
            'original_bytes':len(previous),'original_sha256':sha256(previous).hexdigest(),
            'modified_bytes':len(core),'modified_sha256':sha256(core).hexdigest(),
            'NOR_patch_spans':[]},
        'scope':'ELF32 big-endian SPARC, no undefined symbols, all fixups internal, V1 limits/CRC checks, unchanged firmware hash. No physical input/refresh proof.'}
    with out.open('x',encoding='utf-8') as f:f.write(json.dumps(result,indent=2)+'\n')
    print('PASS independent core/unchanged-firmware audit',out)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--build',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True);a=p.parse_args();audit(a.build.resolve(),a.out.resolve())
