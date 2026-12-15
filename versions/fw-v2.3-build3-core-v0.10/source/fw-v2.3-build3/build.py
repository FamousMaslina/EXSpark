"""Build Firmware V2.3 Build 3 with the separately built Core V0.10."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import subprocess
import sys
import zlib

HERE=Path(__file__).resolve().parent
import os
ROOT=Path(os.environ.get('EXS_WORKSPACE',HERE.parents[1])).resolve()
BIN=ROOT/'tools/sparc-bcc-2.3.1-gcc/bin'
sys.path.insert(0,str(ROOT/'exsharness-full'))
from c2re.firmware import load_firmware
FLAGS=['-mcpu=sparclite','-msoft-float','-Os','-fno-guess-branch-probability','-ffreestanding','-fno-builtin',
       '-fno-pic','-fno-stack-protector','-fno-unwind-tables','-fno-asynchronous-unwind-tables',
       '-fstack-usage',*[f'-ffixed-g{i}' for i in range(2,8)],'-Wall','-Wextra','-Werror']


def symbols(folder,stem):
    return {p[2]:int(p[0],16) for line in (folder/f'{stem}.symbols.txt').read_text().splitlines()
            if len(p:=line.split())==3}


def core_file(folder):
    elf=(folder/'core.elf').read_bytes()
    h=struct.unpack_from('>HHIIIIIHHHHHH',elf,16)
    assert elf[:7]==b'\x7fELF\x01\x02\x01' and h[:3]==(2,2,1)
    sections=[struct.unpack_from('>10I',elf,h[5]+i*h[10]) for i in range(h[11])]
    sym=symbols(folder,'core')
    image=(folder/'core.bin').read_bytes().ljust(sym['exs_image_end'],b'\0')
    records=[];relative=[]
    for sh in sections:
        if sh[1]!=4 or not sections[sh[7]][2]&2:continue
        symtab=sections[sh[6]]
        for at in range(sh[4],sh[4]+sh[5],12):
            off,info,addend=struct.unpack_from('>IIi',elf,at)
            kind,index=info&255,info>>8
            ent=struct.unpack_from('>IIIBBH',elf,symtab[4]+16*index)
            assert ent[5] not in (0,0xfff1), ('External relocation',hex(off),kind,ent)
            target=ent[1]+addend
            assert 0<=target<sym['exs_memory_end'], ('Target outside core',target)
            if kind in (7,8): # WDISP30 / WDISP22 are already base-independent.
                relative.append({'offset':hex(off),'type':kind,'target':hex(target)})
                continue
            assert kind in (3,9,12), ('Unsupported relocation',hex(off),kind)
            records.append((off,kind,target))
    records.sort()
    assert len(records)<=1024 and len({r[0] for r in records})==len(records)
    assert all(off<131072 and target<32768 for off,kind,target in records)
    trailer=b''.join(struct.pack('>I',({3:0,9:1,12:2}[kind]<<30)|((off//4)<<15)|target) for off,kind,target in records)
    body=image+trailer
    head=b'EXSPK1\0\0'+bytes.fromhex(sha256(load_firmware('global').package).hexdigest())
    head+=struct.pack('>8I',1,80,len(image),sym['exs_memory_end'],sym['exspark_main'],
                      len(records),80+len(body),zlib.crc32(body))
    assert len(head)==72
    head+=struct.pack('>II',zlib.crc32(head),1)
    blob=head+body
    (folder/'CORE.BIN').write_bytes(blob)
    return {'file_bytes':len(blob),'image_bytes':len(image),'memory_bytes':sym['exs_memory_end'],
            'relocation_encoding':1,'entry_offset':hex(sym['exspark_main']),'relocation_records':records,
            'relative_relocations':relative,'sha256':sha256(blob).hexdigest()}


def build(out, source_core):
    out.mkdir(parents=True,exist_ok=False)
    commands=[]
    def run(argv):
        argv=list(map(str,argv));commands.append(argv)
        p=subprocess.run(argv,capture_output=True,text=True)
        if p.returncode:
            print(p.stdout);print(p.stderr);raise RuntimeError('Tool failed: '+argv[0])
        return p.stdout
    for stem,sources,script in [('bridge',('hooks.c','loader.c','fat.c','repaint.S','sector.S','live.c','raw.S'),'bridge.ld')]:
        objects=[]
        for source in sources:
            obj=out/(Path(source).stem+'.o')
            run([BIN/'sparc-gaisler-elf-gcc.exe',*FLAGS,'-DPAIRED_CRC=0x'+source_core.read_bytes()[68:72].hex(),'-DPAIRED_ENTRY=0x'+source_core.read_bytes()[56:60].hex(),'-DPAIRED_IMAGE=0x'+source_core.read_bytes()[48:52].hex(),'-c',HERE/source,'-o',obj]);objects.append(obj)
        run([BIN/'sparc-gaisler-elf-gcc.exe','-mcpu=sparclite','-msoft-float','-nostdlib',
             f'-Wl,-T,{HERE/script}',f'-Wl,-Map,{out/(stem+".map")}',
             *(['-Wl,--emit-relocs'] if stem=='core' else []),*objects,'-o',out/f'{stem}.elf'])
        run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary','-R','.writer',out/f'{stem}.elf',out/f'{stem}.bin'])
        run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary','-j','.writer',out/'bridge.elf',out/'writer.bin'])
        for tool,args,suffix in [('objdump',['-dr'],'asm'),('readelf',['-h','-l','-S','-r'],'elf.txt'),('nm',['-n'],'symbols.txt')]:
            (out/f'{stem}.{suffix}').write_text(run([BIN/f'sparc-gaisler-elf-{tool}.exe',*args,out/f'{stem}.elf']),encoding='utf-8')
    data=source_core.read_bytes()
    assert data[:8]==b'EXSPK1\0\0' and int.from_bytes(data[40:44],'big')==1
    assert int.from_bytes(data[48:52],'big')<=21504 and int.from_bytes(data[52:56],'big')<=25288
    (out/'CORE.BIN').write_bytes(data)
    core={'file_bytes':len(data),'image_bytes':int.from_bytes(data[48:52],'big'),
          'memory_bytes':int.from_bytes(data[52:56],'big'),'sha256':sha256(data).hexdigest(),
          'source':str(source_core.relative_to(ROOT)),'version':'0.10'}
    sources=[*HERE.glob('*.c'),*HERE.glob('*.S'),*HERE.glob('*.h'),*HERE.glob('*.ld'),HERE/'build.py']
    result={'profile':'exspark-fw-v2.3-build3','stock':load_firmware('global').identity(),
            'firmware_version':'2.3-Build3','core_version':'0.10','bridge_bytes':(out/'bridge.bin').stat().st_size,'writer_bytes':(out/'writer.bin').stat().st_size,'DPOF_capacity_bytes':8588+2756,
            'core':core,'commands':commands,
            'sources':{p.relative_to(HERE).as_posix():sha256(p.read_bytes()).hexdigest() for p in sources}}
    (out/'build.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k not in ('sources','commands','stock')},indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--core',type=Path,required=True)
    a=p.parse_args();build(a.out.resolve(),a.core.resolve())
