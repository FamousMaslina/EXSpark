"""Build the native C-2 section and the shared format 5 container."""
from bundle import IQ, QUALITY, LEGACY, assemble, inspect, program, C2, GUI
import argparse, json, struct, subprocess, sys, zlib
from pathlib import Path
from hashlib import sha256
HERE=Path(__file__).resolve().parent
L=HERE.parent
sys.path.insert(0,str(L/'fw-v3.3'))
from build import BIN,FLAGS,symbols,elf_sections,digest_sections
from c2re.firmware import load_firmware,read_update
MODULES={'ui':['core'],'capture':['raw','pixels'],'apps':['apps','allocator','events'],'catalog':['library','storage'],'processing':['processing','graphics','image'],
         'native':['native','sdk/application','examples/sequence'],'menu':['menu'],'color':['color'],'film':['film']}
CC=FLAGS+['-mflat','-ffunction-sections','-fdata-sections','-fno-jump-tables','-fno-tree-switch-conversion','-fno-ipa-sra','-fno-tree-loop-distribute-patterns']
def pack_bank(blob,bank,offset,fixed):
    h=struct.unpack_from('>HHIIIIIHHHHHH',blob,16)
    assert blob[:7]==b'\x7fELF\1\2\1' and h[:3]==(2,2,1)
    rows=[struct.unpack_from('>10I',blob,h[5]+i*h[10]) for i in range(h[11])]
    sizes=dict(text=0,rodata=0,data=0,bss=0)
    image=bytearray()
    for r in rows:
        if not (r[2]&2 and r[5]):continue
        assert r[3]==len(image) and r[1] in (1,8)
        if r[1]==8:
            sizes['bss']=r[5]
        else:
            sizes['text' if r[2]&4 else 'data' if r[2]&1 else 'rodata']+=r[5]
            image+=blob[r[4]:r[4]+r[5]]
    records=[]
    for r in rows:
        if r[1]!=4 or not rows[r[7]][2]&2:continue
        for pos in range(r[4],r[4]+r[5],12):
            off,info,add=struct.unpack_from('>IIi',blob,pos)
            kind=info&255
            ent=struct.unpack_from('>IIIBBH',blob,rows[r[6]][4]+16*(info>>8))
            target=ent[1]+add
            assert ent[5] and kind in [3,7,9,12] and not off%4,(bank,hex(off),kind)
            if ent[5]==0xfff1:
                assert target in fixed and kind==7,(hex(target),kind)
                target=0
            elif kind==7:
                assert 0<=target<sizes['text']
                continue
            assert 0<=target<len(image)+sizes['bss'],(hex(target),kind)
            records.append((off,kind,target))
    records.sort()
    assert len(set(x[0] for x in records))==len(records)
    data=image+b''.join(struct.pack('>I',({3:0,9:1,12:2,7:3}[k]<<30)|(a<<13)|t) for a,k,t in records)
    report=dict(name=bank,offset=offset,image=len(image),**sizes,entry=h[3],relocs=len(records),stored=len(data),crc=zlib.crc32(data))
    print(report,flush=True)
    if max(len(data),len(image)+sizes['bss'])>8704:raise ValueError(f'{bank} exceeds the active window')
    record=struct.pack('>4HII',len(image),len(records),h[3],sizes['bss'],zlib.crc32(data),offset)
    return data,record,report

def build(out,against=None,modules=MODULES):
    if not __debug__:raise RuntimeError('Assertions required')
    out.mkdir(parents=True,exist_ok=False)
    legacy=out/'fixed'
    subprocess.run([sys.executable,'-B',L/'fixed-v33/build_core.py','--out',legacy],check=True)
    assert sha256((legacy/'CORE.BIN').read_bytes()).hexdigest()=='59b5f90c05c62ca4af1e4b82073c58d2b48d5e041b9e1fac89e795de0df130ad'
    pieces=elf_sections((legacy/'core.elf').read_bytes())
    pieces.pop(0)
    if against:
        payload=read_update(against)[1]
        assert all(payload[a-65536:a-65536+len(b)]==b for a,b in pieces.items())
        if sha256(against.read_bytes()).hexdigest()!=(HERE/'firmware.sha256').read_text().strip():
            raise ValueError('Expected the verified V3.3 firmware')
    syms=symbols(legacy,'core')
    assert syms['legacy']==0xc9c28 and syms['layout_offsets']==0xc9cfc
    (out/'core.symbols.txt').write_text(''.join(f'{v:08x} A {k}\n' for k,v in syms.items() if v>=0x90000))
    aliases={key:addr for key,addr in syms.items() if '.' not in key and addr>=0x90000}
    aliases.update(preview=syms['preview.isra.0'],exposure_hide=syms['exposure_hide.isra.0'],meter_display=syms['exposure_show.isra.0'])
    aliases.update(paint_layers=syms['osd_render.isra.0'])
    ld=(HERE/'bank.ld').read_text()+'\n'+''.join(f'PROVIDE({k} = {v:#x});\n' for k,v in aliases.items())
    (out/'bank.ld').write_text(ld)
    def run(tool,*args):
        return subprocess.run([BIN/f'sparc-gaisler-elf-{tool}.exe',*args],check=True,cwd=out,stdout=subprocess.PIPE).stdout
    # This is the SPBE directory revision. EX_GET reports release major/minor.
    directory=struct.pack('>4I',0x53504245,0x10000,0x10003,0)+digest_sections(pieces)
    data=bytearray()
    reports=[]
    for bank,units in modules.items():
        objects=[]
        for unit in [*units,'memory']:
            obj=bank+'-'+Path(unit).name+'.o'
            run('gcc',*[v for v in CC if v!='-mflat' or unit in ('core','menu','color','library','apps','native','processing','sdk/application','examples/panel','sdk/ui')],*(['-ffixed-o7'] if unit=='library' else []),'-I',HERE,'-I',legacy,'-c',HERE/(unit+'.c'),'-o',obj)
            objects.append(obj)
        run('gcc',*CC,'-nostdlib','-Wl,--gc-sections,--emit-relocs,-T,bank.ld,-Map,'+bank+'.map',*objects,'-o',bank+'.elf')
        (out/(bank+'.asm')).write_bytes(run('objdump','-dr',bank+'.elf'))
        (out/(bank+'.symbols.txt')).write_bytes(run('nm','-n',bank+'.elf'))
        image,record,report=pack_bank((out/(bank+'.elf')).read_bytes(),bank,len(data)+512,set(aliases.values()))
        data+=image
        directory+=record
        reports.append(report)
    assert len(directory)<=432 and len(data)+512<=512+24*8704
    body=directory.ljust(432,b'\0')+data
    largest=max(b['image'] for b in reports)
    header=b'EXSPK1\0\0'+sha256(load_firmware('global').package).digest()
    header+=struct.pack('>8I',1,80,largest,13600,0,len(reports),80+len(body),zlib.crc32(body))
    core=header+struct.pack('>II',zlib.crc32(header),4)+body
    core=assemble([(IQ,3,program(QUALITY)),(b'C7MF',3,program()),(GUI,3,program(LEGACY)),(C2,4,core)])
    (out/'CORE.BIN').write_bytes(core)
    info=dict(file_bytes=len(core),image_bytes=largest,memory_bytes=13600,sha256=sha256(core).hexdigest(),
              body_crc32=f'{zlib.crc32(body):08X}',format=5,banks=reports,sections={t.decode():v for t,v in inspect(core).items()})
    if 'native' in modules.get('native',()):
        run('objcopy','-O','binary','-j','.metrics','native-native.o','metrics.bin')
        info['resident']=dict(zip('runtime_bytes flags availability ticks trace prefs active info_size tile_size api_size'.split(),
            struct.unpack('>10I',(out/'metrics.bin').read_bytes())))
    (out/'build.json').write_text(json.dumps(dict(version='V1.4.1',ABI=1,EXSAPI='1.0',core=info),indent=2))
    print(info['sha256'],info['body_crc32'],len(core))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--against',type=Path)
    a=p.parse_args()
    build(a.out.resolve(),a.against)
