"""Build Core RC2-V1.0 independently with the Firmware RC2-V3.0 services binding."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
sys.path.insert(0,str(LOADER/'fw-rc2-v3.0'))
from build import BIN,FLAGS,core_file
from make_font import generate
CORE_FLAGS=[*FLAGS,'-ffunction-sections','-fdata-sections','-Oz','-flto','-fmerge-all-constants','-fno-inline-small-functions','-fno-move-loop-invariants','-fno-tree-loop-im',
            '-fno-jump-tables','-fno-tree-switch-conversion',
            '-fno-tree-fre','-fno-tree-tail-merge','-fno-schedule-insns','-fno-schedule-insns2','-fno-guess-branch-probability']


def build(out):
    out.mkdir(parents=True,exist_ok=False)
    commands=[]
    def run(argv):
        argv=list(map(str,argv));commands.append(argv)
        result=subprocess.run(argv,capture_output=True,text=True)
        if result.returncode:
            print(result.stdout);print(result.stderr);raise RuntimeError('Tool failed: '+argv[0])
        return result.stdout
    generate(out/'font.h')
    objects=[]
    for name in ('core','exposure','memory','raw','osd_memory','layout','library','lua','paint','monitor'):
        obj=out/(name+'.o');objects.append(obj)
        run([BIN/'sparc-gaisler-elf-gcc.exe',*CORE_FLAGS,'-I',out,'-c',HERE/(name+'.c'),'-o',obj])
    run([BIN/'sparc-gaisler-elf-gcc.exe',*CORE_FLAGS,'-nostdlib',
         '-Wl,--emit-relocs',f'-Wl,-T,{HERE/"core.ld"}',f'-Wl,-Map,{out/"core.map"}',
         *objects,'-o',out/'core.elf'])
    run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary','-j','.card',out/'core.elf',out/'image.bin'])
    for tool,args,suffix in [('objdump',['-dr'],'asm'),('readelf',['-h','-l','-S','-r'],'elf.txt'),('nm',['-n'],'symbols.txt')]:
        (out/f'core.{suffix}').write_text(run([BIN/f'sparc-gaisler-elf-{tool}.exe',*args,out/'core.elf']),encoding='utf-8')
    core=core_file(out)
    assert core["file_bytes"]<=13680 and core["memory_bytes"]==13600
    result={'version':'RC2-V1.0','ABI':1,'optional_services':'EXS_BIND event8, 32-byte base; EXS_BIND_EXT event15, revision1/52-byte extension; Firmware RC2-V3.0 required',
            'core':core,'commands':commands,
            'sources':{p.relative_to(LOADER).as_posix():sha256(p.read_bytes()).hexdigest()
                for p in (*HERE.glob('*.c'),*HERE.glob('*.h'),HERE/'core.ld',HERE/'make_font.py',
                          HERE/'build_core.py',LOADER/'fw-rc2-v3.0/abi.h',LOADER/'fw-rc2-v3.0/bridge.h',LOADER/'fw-rc2-v3.0/partition.h',LOADER/'fw-rc2-v3.0/build.py')}}
    (out/'build.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(core["sha256"],core["body_crc32"],core["file_bytes"],len(core["relocation_records"]))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    build(p.parse_args().out.resolve())
