"""Build only Core v0.1.1; the V1 firmware/bridge and old core stay untouched."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
ROOT=LOADER.parent
sys.path.insert(0,str(LOADER))
from build import BIN,FLAGS,core_file
from make_panel import generate


def build(out):
    out.mkdir(parents=True,exist_ok=False)
    commands=[]
    def run(argv):
        argv=list(map(str,argv));commands.append(argv)
        result=subprocess.run(argv,capture_output=True,text=True)
        if result.returncode:
            print(result.stdout);print(result.stderr);raise RuntimeError('Tool failed: '+argv[0])
        return result.stdout
    panel=generate(out/'panel_runs.h')
    run([BIN/'sparc-gaisler-elf-gcc.exe',*FLAGS,'-I',out,'-c',HERE/'core.c','-o',out/'core.o'])
    run([BIN/'sparc-gaisler-elf-gcc.exe','-mcpu=sparclite','-msoft-float','-nostdlib',
         '-Wl,--emit-relocs',f'-Wl,-T,{LOADER/"core/core.ld"}',f'-Wl,-Map,{out/"core.map"}',
         out/'core.o','-o',out/'core.elf'])
    run([BIN/'sparc-gaisler-elf-objcopy.exe','-O','binary',out/'core.elf',out/'core.bin'])
    for tool,args,suffix in [('objdump',['-dr'],'asm'),('readelf',['-h','-l','-S','-r'],'elf.txt'),('nm',['-n'],'symbols.txt')]:
        (out/f'core.{suffix}').write_text(run([BIN/f'sparc-gaisler-elf-{tool}.exe',*args,out/'core.elf']),encoding='utf-8')
    core=core_file(out)
    baseline=LOADER/'releases/C2-EXSPARK-LOADER-V1'
    result={'version':'0.1.1','ABI':1,'kind':'SmartMedia core only; no firmware supplied',
        'required_firmware_sha256':'ffaf10770b2a4f6d784de3ab6b42c3acf1c50dda22c717f158f7f1155c063974',
        'core':core,'panel':panel,'commands':commands,
        'sources':{str(p.relative_to(LOADER)).replace('\\','/'):sha256(p.read_bytes()).hexdigest()
            for p in (HERE/'core.c',HERE/'build_core.py',HERE/'make_panel.py',LOADER/'abi.h',LOADER/'core/core.ld',LOADER/'build.py')},
        'baseline_bridge_sha256':sha256((baseline/'build/bridge.bin').read_bytes()).hexdigest()}
    (out/'build.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k not in ('sources','commands')},indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    build(p.parse_args().out.resolve())
