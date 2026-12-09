"""Compile a bounded memory-slice payload; packaging follows validation."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
BIN=ROOT/"tools/sparc-bcc-2.3.1-gcc/bin"


def build(out, base=0x1780000, size=0x80000):
    if not (0x1000000<=base<0x1800000 and size<=0x1800000-base):
        raise ValueError("Invalid candidate memory window")
    if not 0<size<=0x80000 or size%512 or base%512:
        raise ValueError("Require sector-aligned address/size, 1..512 KiB")
    out.mkdir(parents=True,exist_ok=False)
    name="SDRAM   BIN"
    flags=["-mcpu=sparclite","-msoft-float","-Os","-ffreestanding","-fno-builtin",
           "-fno-pic","-fno-stack-protector","-fno-unwind-tables","-fno-asynchronous-unwind-tables",
           "-fstack-usage",*[f"-ffixed-g{i}" for i in range(2,8)],"-Wall","-Wextra","-Werror",
           f"-DSOURCE_BASE={base}u",f"-DSOURCE_BYTES={size}u",f'-DOUTPUT_NAME="{name}"']
    commands=[]
    for source in ("slice.c","target.c","hooks.c","open.S"):
        stem=Path(source).stem
        argv=[str(BIN/"sparc-gaisler-elf-gcc.exe"),*flags,"-c",str(HERE/source),"-o",str(out/f"{stem}.o")]
        subprocess.run(argv,check=True,capture_output=True,text=True)
        commands.append(argv)
    argv=[str(BIN/"sparc-gaisler-elf-gcc.exe"),"-mcpu=sparclite","-msoft-float","-nostdlib",
          f"-Wl,-T,{HERE/'payload.ld'}",f"-Wl,-Map,{out/'payload.map'}",
          *[str(out/f"{s}.o") for s in ("slice","target","hooks","open")],"-o",str(out/"payload.elf")]
    subprocess.run(argv,check=True,capture_output=True,text=True); commands.append(argv)
    subprocess.run([BIN/"sparc-gaisler-elf-objcopy.exe","-O","binary",out/"payload.elf",out/"payload.bin"],check=True)
    for tool,args,file in (("objdump",["-d"],"payload.asm"),("readelf",["-h","-l","-S"],"payload.elf.txt"),("nm",["-n"],"symbols.txt")):
        result=subprocess.run([BIN/f"sparc-gaisler-elf-{tool}.exe",*args,out/"payload.elf"],check=True,capture_output=True,text=True)
        (out/file).write_text(result.stdout,encoding="utf-8")
    report={"source_base":hex(base),"source_bytes":size,"output_name":name,
            "output_profile":"ram-and-nor-preservation-v2","preserve_bytes":98304,
            "nor_sources":[{"address":"0x0","bytes":65536},{"address":"0xf8000","bytes":32768}],
            "payload_bytes":(out/"payload.bin").stat().st_size,"commands":commands,
            "sources":{p.name:sha256(p.read_bytes()).hexdigest() for p in
                       [HERE/n for n in ("slice.c","target.c","hooks.c","open.S","payload.h","payload.ld","build.py")]}}
    (out/"build.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:v for k,v in report.items() if k not in ("commands","sources")}))


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",type=Path,required=True)
    p.add_argument("--base",type=lambda x:int(x,0),default=0x1780000)
    p.add_argument("--size",type=lambda x:int(x,0),default=0x80000)
    a=p.parse_args()
    try:build(a.out.resolve(),a.base,a.size)
    except subprocess.CalledProcessError as exc:
        print(exc.stdout or "");print(exc.stderr or "")
        raise
