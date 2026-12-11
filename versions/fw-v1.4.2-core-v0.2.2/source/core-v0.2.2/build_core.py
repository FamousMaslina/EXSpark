"""Build Core V0.2.2 independently of Firmware V1.4.2; ABI 1 plus optional services."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
sys.path.insert(0,str(LOADER/'fw-v1.4.2'))
from build import BIN,FLAGS,core_file
from make_font import generate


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
    for name in ('core','catalog'):
        obj=out/(name+'.o');objects.append(obj)
        run([BIN/'sparc-gaisler-elf-gcc.exe',*FLAGS,'-I',out,'-c',HERE/(name+'.c'),'-o',obj])
    run([BIN/'sparc-gaisler-elf-gcc.exe','-mcpu=sparclite','-msoft-float','-nostdlib',
         '-Wl,--emit-relocs',f'-Wl,-T,{HERE/"core.ld"}',f'-Wl,-Map,{out/"core.map"}',
         *objects,'-o',out/'core.elf'])
    run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary',out/'core.elf',out/'core.bin'])
    for tool,args,suffix in [('objdump',['-dr'],'asm'),('readelf',['-h','-l','-S','-r'],'elf.txt'),('nm',['-n'],'symbols.txt')]:
        (out/f'core.{suffix}').write_text(run([BIN/f'sparc-gaisler-elf-{tool}.exe',*args,out/'core.elf']),encoding='utf-8')
    core=core_file(out)
    result={'version':'0.2.2','ABI':1,'optional_services':'EXS_BIND event 8, 32-byte descriptor; requires Firmware V1.4.2 for navigator',
            'core':core,'commands':commands,
            'sources':{p.relative_to(LOADER).as_posix():sha256(p.read_bytes()).hexdigest()
                for p in (*HERE.glob('*.c'),*HERE.glob('*.h'),HERE/'core.ld',HERE/'make_font.py',
                          HERE/'build_core.py',LOADER/'fw-v1.4.2/abi.h',LOADER/'fw-v1.4.2/build.py')}}
    (out/'build.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k not in ('sources','commands')},indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    build(p.parse_args().out.resolve())
