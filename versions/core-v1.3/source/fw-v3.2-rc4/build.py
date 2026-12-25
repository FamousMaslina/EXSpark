"""Build Firmware V3.2-RC4 with the separately built Core V1.3-RC1."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'core-v1.3-rc1'))
import bundle
import struct
import subprocess
import sys
import zlib

HERE=Path(__file__).resolve().parent
import os
ROOT=Path(os.environ.get('EXS_WORKSPACE',HERE.parents[1])).resolve()
BIN=Path(os.environ['EXS_TOOLCHAIN'])
sys.path.insert(0,str(ROOT/'support'))
from c2re.firmware import load_firmware
FLAGS=['-mcpu=sparclite','-msoft-float','-Oz','-fno-guess-branch-probability','-ffreestanding','-fno-builtin',
       '-fno-pic','-fno-stack-protector','-fno-unwind-tables','-fno-asynchronous-unwind-tables',
       '-fno-inline-small-functions','-fno-schedule-insns','-fno-schedule-insns2','-fstack-usage',*[f'-ffixed-g{i}' for i in range(2,8)],'-Wall','-Wextra','-Werror']


def symbols(folder,stem):
    return {p[2]:int(p[0],16) for line in (folder/f'{stem}.symbols.txt').read_text().splitlines()
            if len(p:=line.split())==3}


def core_file(folder):
    elf=(folder/'core.elf').read_bytes()
    h=struct.unpack_from('>HHIIIIIHHHHHH',elf,16)
    assert elf[:7]==b'\x7fELF\x01\x02\x01' and h[:3]==(2,2,1)
    sym=symbols(folder,'core')
    sections=elf_sections(elf)
    image=sections.pop(0)
    assert image==(folder/'image.bin').read_bytes() and len(image)<=7168
    assert set(sections)==set(CORE_SPANS)
    rows=[struct.unpack_from('>10I',elf,h[5]+i*h[10]) for i in range(h[11])]
    fixes=[]
    for sh in rows:
        if sh[1]!=4 or not rows[sh[7]][2]&2:continue
        for at in range(sh[4],sh[4]+sh[5],12):
            off,info,addend=struct.unpack_from('>IIi',elf,at)
            kind=info&255
            ent=struct.unpack_from('>IIIBBH',elf,rows[sh[6]][4]+16*(info>>8))
            assert ent[5] not in (0,0xfff1)
            target=ent[1]+addend
            assert kind in (3,7,9,12) and not off%4
            if off>=len(image):
                assert target>=0x10000,('NOR reference into dynamic card image',hex(off),hex(target))
                continue
            if kind==7:
                if target<len(image):continue
                assert any(a<=target<a+len(b) for a,b in sections.items())
                target=0
            elif target>=len(image):
                assert any(a<=target<a+len(b) for a,b in sections.items()),hex(target)
                continue
            assert 0<=target<len(image)
            fixes.append((off,kind,target))
    fixes.sort()
    assert len({x[0] for x in fixes})==len(fixes)<=1024
    records=b''.join(struct.pack('>I',({3:0,9:1,12:2,7:3}[k]<<30)|(a<<13)|t) for a,k,t in fixes)
    # Include the fixed helpers in the pair identity, even for NOR-only changes.
    body=image+records+digest_sections(sections)
    header=b'EXSPK1\0\0'+sha256(load_firmware('global').package).digest()
    header+=struct.pack('>8I',1,80,len(image),13600,h[3],len(fixes),80+len(body),zlib.crc32(body))
    data=header+struct.pack('>II',zlib.crc32(header),3)+body
    (folder/'CORE.BIN').write_bytes(data)
    return dict(file_bytes=len(data),image_bytes=len(image),memory_bytes=13600,
                entry_offset=hex(h[3]),relocation_encoding=3,relocation_records=fixes,
                body_crc32=f'{zlib.crc32(body):08X}',sha256=sha256(data).hexdigest(),
                firmware_helpers={hex(a):len(b) for a,b in sections.items()})


CORE_SPANS={0x94610:0x95ac8,0xb9878:0xb9e14,0xc7660:0xc87d4,
            0xc89e8:0xc98c0,0xc98c8:0xca16c,0xca178:0xcbd24}
BRIDGE_SPANS={0xb9e1c:0xb9fc8,0xba1e0:0xba438,0xba440:0xba6f8,0xba700:0xbabd8,0xbabe0:0xbad5c,0xbad64:0xbaf4c,0xbb21c:0xbb770,0xc406c:0xc4508,0xc4b6c:0xc4f4c,0xc72a8:0xc7654}

def elf_sections(elf):
    h=struct.unpack_from('>HHIIIIIHHHHHH',elf,16)
    result={}
    for i in range(h[11]):
        sh=struct.unpack_from('>10I',elf,h[5]+i*h[10])
        if not (sh[2]&2 and sh[5]):continue
        assert sh[1]==1 and not sh[2]&1 and sh[3] not in result
        result[sh[3]]=elf[sh[4]:sh[4]+sh[5]]
    return result

def digest_sections(sections):
    return sha256(b''.join(struct.pack('>II',a,len(b))+b for a,b in sorted(sections.items()))).digest()

def build(out, source_core):
    out.mkdir(parents=True,exist_ok=False)
    commands=[]
    def run(argv):
        argv=list(map(str,argv));commands.append(argv)
        p=subprocess.run(argv,capture_output=True,text=True)
        if p.returncode:
            print(p.stdout);print(p.stderr);raise RuntimeError('Tool failed: '+argv[0])
        return p.stdout
    file=source_core.read_bytes()
    abi,offset,length,check=bundle.inspect(file)[bundle.C2]
    data=file[offset:]
    assert abi==4 and len(data)==length and check==int.from_bytes(data[68:72],'big')
    assert data[:8]==b'EXSPK1\0\0' and data[8:40]==sha256(load_firmware('global').package).digest()
    assert 512<len(data)<=512+24*8704
    size,mem,entry,n=struct.unpack_from('>4I',data,48)
    assert 0<size<=8704 and not entry and mem==13600 and 2<=n<=24
    assert struct.unpack_from('>4I',data,64)==(len(data),zlib.crc32(data[80:]),zlib.crc32(data[:72]),4)
    assert struct.unpack_from('>4I',data,80)==(0x53504245,65536,65539,0)
    fixed=source_core.parent/'fixed'
    sym=symbols(fixed,'core')
    pieces=elf_sections((fixed/'core.elf').read_bytes())
    pieces.pop(0)
    assert set(pieces)==set(CORE_SPANS) and digest_sections(pieces)==data[96:128]
    end=512
    for i in range(n):
        length,count,start,bss,crc,at=struct.unpack_from('>4HII',data,128+i*16)
        assert at==end and max(length+bss,length+4*count)<=8704 and start<length<=size
        end+=length+4*count
        assert zlib.crc32(data[at:end])==crc
    assert end==len(data)
    # Firmware identifies its fixed services and the stock ABI. No Core
    # version, body CRC, image size, entry point or relocation count is pinned.

    def table(name,values):
        return f'static const uint8_t {name}[]={{'+','.join(map(str,values))+'};\n'
    # Every linked fixed function start. Neither data nor the middle of
    # an instruction sequence is a valid type-3 relocation destination.
    elf=(fixed/'core.elf').read_bytes()
    targets=set()
    for i in range(struct.unpack_from('>H',elf,48)[0]):
        sh=struct.unpack_from('>10I',elf,struct.unpack_from('>I',elf,32)[0]+40*i)
        if sh[1]!=2:continue
        for off in range(sh[4],sh[4]+sh[5],sh[9]):
            _,a,length,info,_,_=struct.unpack_from('>IIIBBH',elf,off)
            if info&15==2 and a>=0x90000: # STT_FUNC
                assert not a%4 and length and any(k<=a and a+length<=k+len(b) for k,b in pieces.items())
                targets.add(a)
    targets=sorted(targets)
    assert targets and sym["paint"] in targets
    (out/'paired.h').write_text(f'#define PAIRED_PAINT {sym["paint"]}u\n'
        +table("abi_prefix",data[:48])+table("helper_ids",data[96:128])
        +'static const uint32_t call_targets[] __attribute__((section(".writer_const")))={'+','.join(map(str,targets))+'};\n')
    for stem,sources,script in [('bridge',('hooks.c','loader.c','fat.c','repaint.S','sector.S','marker.S','live.c','imaging.S','raw.S','partition.c'),'bridge.ld')]:
        objects=[]
        for source in sources:
            obj=out/(Path(source).stem+'.o')
            run([BIN/'sparc-gaisler-elf-gcc.exe',*FLAGS,*(['-fno-tree-forwprop'] if source in ('fat.c','hooks.c') else ['-fno-tree-fre'] if source=='loader.c' else []),'-I',out,'-c',HERE/source,'-o',obj]);objects.append(obj)
        run([BIN/'sparc-gaisler-elf-gcc.exe','-mcpu=sparclite','-msoft-float','-nostdlib',
             f'-Wl,-T,{HERE/script}',f'-Wl,-Map,{out/(stem+".map")}',
             *(['-Wl,--emit-relocs'] if stem=='core' else []),*objects,'-o',out/f'{stem}.elf'])
        run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary','-R','.writer','-R','.shoot','-R','.pool','-R','.capture','-R','.stream','-R','.compat','-R','.directory','-R','.activate','-R','.staging','-R','.legacy','-R','.dispatch4',out/f'{stem}.elf',out/f'{stem}.bin'])
        run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary','-j','.writer',out/'bridge.elf',out/'writer.bin'])
        for tool,args,suffix in [('objdump',['-dr'],'asm'),('readelf',['-h','-l','-S','-r'],'elf.txt'),('nm',['-n'],'symbols.txt')]:
            (out/f'{stem}.{suffix}').write_text(run([BIN/f'sparc-gaisler-elf-{tool}.exe',*args,out/f'{stem}.elf']),encoding='utf-8')
    bridge=elf_sections((out/'bridge.elf').read_bytes())
    fixed={a:b for a,b in bridge.items() if a>=0x90000}
    assert set(fixed)==set(BRIDGE_SPANS)
    pieces.update(fixed)
    for addr,code in pieces.items():
        assert addr+len(code)<={**CORE_SPANS,**BRIDGE_SPANS}[addr]
        (out/f'mov-{addr:x}.bin').write_bytes(code)
    (out/'CORE.BIN').write_bytes(file)
    core={'file_bytes':len(file),'image_bytes':int.from_bytes(data[48:52],'big'),
          'memory_bytes':int.from_bytes(data[52:56],'big'),'sha256':sha256(file).hexdigest(),
          'source':str(source_core),'version':'V1.3-RC1'}
    linked=symbols(out,'bridge')
    for name,address in linked.items():
        if name.startswith(('c2_', 'gate_', 'observe_', 'deny_', 'allowed_', 'pool_')):
            assert not address%4, (name,hex(address))
    sources=[HERE/'../core-v1.3-rc1/hal/hal.h',*HERE.glob('*.c'),*HERE.glob('*.S'),*HERE.glob('*.h'),*HERE.glob('*.ld'),HERE/'build.py']
    result={'profile':'exspark-fw-v3.2-rc4','stock':load_firmware('global').identity(),
            'firmware_version':'V3.2-RC4','core_version':'V1.3-RC1','bridge_bytes':(out/'bridge.bin').stat().st_size,'writer_bytes':(out/'writer.bin').stat().st_size,'DPOF_capacity_bytes':8588+2756,'retired_movie_bytes':sum(map(len,pieces.values())),
            'core':core,'commands':commands,
            'sources':{p.relative_to(HERE).as_posix():sha256(p.read_bytes()).hexdigest() for p in sources}}
    (out/'build.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k not in ('sources','commands','stock')},indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--core',type=Path,required=True)
    a=p.parse_args();build(a.out.resolve(),a.core.resolve())
