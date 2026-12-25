"""Read-only Windows monitor for EXSpark C-720UZ Firmware V0.2."""
import argparse
import ctypes
from datetime import datetime, timezone
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import shutil
import struct
import sys
import time

from camera_usb import (BASE, PAGE, SIZE, INFO, READ, INQUIRY, OWNER_PAGE, OWNER,
                        TARGET, BUDGET, camera, request, require)

HERE = Path(__file__).resolve().parent
PROFILE = dict(sha256="9739dbc9fe71e62c202635e3451035d44008d0a7ea2236fa67d4cb1ffe36b02a",
               checksum=0xB80EFB9B)
STATE = 0xc01222a8
STRIPE = 16
LABELS = dict(l="live",m="menu",s="shutter",r="review",p="playback",i="idle",b="burst")
CONDITIONS = ["outside", "reserved", "yielded"]
PHASES = ["idle","paired","exposing","fresh","writing","failed"]


def info(block,m):
    require(len(block)==64,"short INFO")
    values=struct.unpack("<8s14I",block)
    require(values[:9]==(b"EXS7RAW1",0x1000,0x1030,m["checksum"],BASE,SIZE,PAGE,TARGET,BUDGET),
            "expected C720UZ EXSpark V0.2, wrong build or geometry")
    gate,w,manager,arm,phase,epoch=values[9:]
    require(manager==1 and w%4==0 and (BASE<=w<BASE+SIZE or 0x80000000<=w<0x80002000)
            and gate<3 and arm<2 and phase<len(PHASES),"unexpected USB or camera state")
    return dict(gate=CONDITIONS[gate],epoch=epoch,armed=bool(arm),phase=PHASES[phase],workspace=w)


def identify(exchange,m):
    q=exchange(INQUIRY,36)
    require(len(q)==36 and q[8:16].strip()==b"OLYMPUS" and q[16:32].strip()==b"C720UZ"
            and q[32:]==b"1030","wrong INQUIRY profile")
    return info(exchange(*request(INFO,0)),m)


def owners(page):
    i=OWNER%PAGE
    def slots(count,first,n):
        flags=list(page[i+first:i+first+n])
        return dict(count=page[i+count],flags=flags,
                    consistent=max(flags)<=1 and sum(flags)==page[i+count])
    b=slots(5,15,3)
    a=slots(10,26,4)
    return dict(bayer=b,adjustment=a,excluded=bool(b["flags"][2] or any(a["flags"][2:])),
                consistent=b["consistent"] and a["consistent"])


def detail(page):
    keys=("arm","phase","row","job","attempts","result","gate","epoch","revoked_address",
          "triggers","samples","saves","refusals","extra","driver","reserved")
    return dict(zip(keys,struct.unpack_from("<16I",page,STATE%PAGE),strict=True))


def diff(old,new,base):
    if old==new:
        return None
    offsets=[i for i,(a,b) in enumerate(zip(old,new,strict=True)) if a!=b]
    return dict(bytes=len(offsets),first=hex(base+offsets[0]),last=hex(base+offsets[-1]))


def acquire(folder,exchange,m,mode="watch",sweeps=0,interval=0,mark=lambda:None,*,simulated=False):
    require(mode in ("watch","probe","dump") and sweeps>=0 and 0<=interval<=3600,"bad options")
    first,count=((0,SIZE//PAGE) if mode=="dump" else ((TARGET-BASE)//PAGE,BUDGET//PAGE))
    start=time.monotonic_ns()
    def elapsed():
        return time.monotonic_ns()-start
    with (folder/"trace.jsonl").open("x",encoding="utf-8") as log:
        def record(event,**fields):
            log.write(json.dumps(dict(event=event,ns=elapsed(),**fields))+"\n")
            log.flush()

        def sample(kind,index,label):
            key=mark()
            if key in LABELS:
                record("mark",label=LABELS[key])
                print("Mark",LABELS[key],flush=True)
            cmd,size=request(kind,index)
            begin=elapsed()
            block=exchange(cmd,size)
            require(len(block)==size,"short direct read")
            fields={}
            if kind==INFO:
                fields=info(block,m)
            elif label=="owners":
                fields=owners(block)
            elif label=="status":
                fields=detail(block)
            record(label,sweep=n,stripe=k,start_ns=begin,index=index,sha256=sha256(block).hexdigest(),
                   **fields)
            return block if label=="page" else fields

        record("start",utc=datetime.now(timezone.utc).isoformat(),firmware=m["sha256"],
               mode=mode,target=TARGET,size=BUDGET,atomic=False,hardware_verified_bytes=0,
               simulated=simulated)
        n=compared=conflicts=0
        baseline={}
        previous={}
        try:
            status=identify(exchange,m)
            record("identified",**status)
            print("C720UZ V0.2",status,flush=True)
            if mode=="probe":
                record("complete",sweeps=0)
                return
            while not sweeps or n<sweeps:
                require(shutil.disk_usage(folder).free>count*PAGE+(128<<20),"low PC space")
                begin=elapsed()
                part=folder/f"{mode}-{n:06d}.partial"
                complete=part.with_suffix(".bin")
                require(not complete.exists(),"file exists")
                digest=sha256()
                changed=checked=unknown=alerts=0
                with part.open("xb") as out:
                    for k,offset in enumerate(range(0,count,STRIPE)):
                        left=sample(INFO,0,"before")
                        a=sample(READ,OWNER_PAGE,"owners")
                        blocks={}
                        for i in range(first+offset,first+offset+STRIPE):
                            data=sample(READ,i,"page")
                            blocks[i]=data
                            require(out.write(data)==PAGE,"short PC write")
                            digest.update(data)
                        out.flush()
                        b=sample(READ,OWNER_PAGE,"owners")
                        state=sample(READ,(STATE-BASE)//PAGE,"status")
                        right=sample(INFO,0,"after")
                        same=(left["gate"]==right["gate"]=="reserved" and state["gate"]==1 and
                              left["epoch"]==state["epoch"]==right["epoch"]!=0)
                        usable=same and a["consistent"] and b["consistent"]
                        if same and (not usable or a["excluded"] or b["excluded"]):
                            record("allocation_warning",sweep=n,stripe=k)
                            print("WARNING reserved with conflicting or inconsistent slot sample",flush=True)
                            alerts+=1
                            usable=False
                        if right["gate"]=="yielded":
                            print("Reservation yielded at",hex(state["revoked_address"]),flush=True)
                        for i,data in blocks.items():
                            base=BASE+i*PAGE
                            if not TARGET<=base<TARGET+BUDGET:
                                continue
                            delta=diff(previous[i],data,base) if i in previous else None
                            previous[i]=data
                            if delta:
                                changed+=1
                            conflict=None
                            if usable:
                                epoch=right["epoch"]
                                if i in baseline and baseline[i][0]==epoch:
                                    checked+=1
                                    conflict=diff(baseline[i][1],data,base)
                                    if conflict:
                                        alerts+=1
                                        print("WARNING change within live reservation",conflict,flush=True)
                                else:
                                    baseline[i]=(epoch,data)
                            else:
                                unknown+=1
                            if delta or conflict:
                                record("difference",sweep=n,index=i,previous=delta,
                                       live_baseline=conflict,epoch=right["epoch"],comparable=usable)
                        if mode=="watch" or k%8==7:
                            print(f"{n+1}  {offset+STRIPE}/{count}  {right['gate']} #{right['epoch']}"
                                  f"  RAW {'ARMED' if right['armed'] else right['phase']}"
                                  f"  saves {state['saves']}  result {state['result']:#x}"
                                  f"  B {b['bayer']['flags']} A {b['adjustment']['flags']}",flush=True)
                    os.fsync(out.fileno())
                require(part.stat().st_size==count*PAGE and
                        sha256(part.read_bytes()).digest()==digest.digest(),"saved bytes differ")
                part.rename(complete)
                record("sweep",sweep=n,file=complete.name,sha256=digest.hexdigest(),changed=changed,
                       compared_live=checked,unclassified=unknown,alerts=alerts)
                print(f"{changed} changed pages, {checked}/128 compared in same live interval,"
                      f" {alerts} warnings. Rolling samples only.",flush=True)
                n+=1
                compared+=checked
                conflicts+=alerts
                if not sweeps or n<sweeps:
                    time.sleep(max(0,interval-(elapsed()-begin)/1e9))
            record("complete",sweeps=n,comparisons=compared,alerts=conflicts)
        except (Exception,KeyboardInterrupt) as exc:
            record("stopped",error=type(exc).__name__,reason=str(exc))
            raise


def samples(exchange, mode, count, interval):
    """Report fields only. These modes never save pages."""
    identity = identify(exchange, PROFILE)
    if mode == "probe":
        yield dict(model="C720UZ", firmware="V0.2", checksum="B80EFB9B", **identity)
        return
    for i in range(count):
        start = time.monotonic()
        current = info(exchange(*request(INFO, 0)), PROFILE)
        address = 0xc00c5577 if mode == "buttons" else STATE
        page = exchange(*request(READ, (address-BASE)//PAGE))
        require(len(page) == PAGE, "short diagnostic page")
        if mode == "buttons":
            switch = page[address % PAGE]
            fields = dict(flash_button="up" if switch & 32 else "down",
                          flash_head="down" if switch & 2 else "up")
        else:
            raw = detail(page)
            # V0.2 GUI state and display counters occupy two separate pages.
            ready, opened, row, swap, status = struct.unpack_from("<5I", page, 0x328)
            caps, tab = struct.unpack_from("<2I", page, 0x348)
            fields = dict(saves=raw["saves"], refusals=raw["refusals"],
                          core_ready=bool(ready), menu_open=bool(opened),
                          tab=tab if opened else None, row=row if opened else None,
                          services=hex(caps) if ready else None)
        yield dict(sample=i+1, armed=current["armed"], phase=current["phase"],
                   workspace_state=current["gate"], **fields)
        if i+1<count:
            time.sleep(max(0, interval-(time.monotonic()-start)))


def parse(argv=None):
    cli = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    cli.add_argument("mode", choices=("probe", "status", "buttons", "watch", "dump"))
    cli.add_argument("--volume", type=str.upper, required=True, help="Camera volume, e.g. X:")
    cli.add_argument("--count", type=int, help="Samples for status/buttons, 1 to 1000")
    cli.add_argument("--sweeps", type=int, help="1 to 24 watch sweeps or one dump")
    cli.add_argument("--interval", type=float, help="Minimum seconds between sample or sweep starts")
    args = cli.parse_args(argv)
    if not re.fullmatch("[A-Z]:", args.volume):
        cli.error("Specify the camera drive letter with a colon.")
    if args.count is not None and (args.mode not in ("status", "buttons") or not 1<=args.count<=1000):
        cli.error("Use --count 1..1000 with status or buttons.")
    if args.sweeps is not None and (args.mode not in ("watch", "dump") or
            not 1<=args.sweeps<=(1 if args.mode=="dump" else 24)):
        cli.error("Use --sweeps 1..24 with watch. Dump supports one sweep.")
    if args.interval is not None and (args.mode in ("probe","dump") or not 0<=args.interval<=3600):
        cli.error("Use an interval of 0..3600 seconds with status, buttons or watch.")
    return args


def main():
    args = parse()
    require(os.name=="nt" and ctypes.sizeof(ctypes.c_void_p)==8, "Use 64-bit Windows Python.")
    require(args.volume!=HERE.drive.upper(), "Select the camera, not the tools drive.")
    with camera(args.volume) as exchange:
        if args.mode in ("probe", "status", "buttons"):
            interval = args.interval if args.interval is not None else 0.25
            for sample in samples(exchange, args.mode, args.count or 30, interval):
                print(json.dumps(sample), flush=True)
            return
        require(ctypes.windll.kernel32.GetDriveTypeW(HERE.anchor)==3, "Use a fixed PC disk.")
        identify(exchange, PROFILE)
        folder = HERE/"private"/datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
        require(folder.resolve()==folder, "Unexpected output path.")
        folder.mkdir(parents=True, exist_ok=False)
        print("Private rolling capture", folder, flush=True)
        acquire(folder, exchange, PROFILE, args.mode, args.sweeps or 1, args.interval or 0)


if __name__=="__main__":
    try:
        main()
    except (Exception, KeyboardInterrupt) as exc:
        sys.exit(f"Stopped. {type(exc).__name__} {exc}. Keep partial files separate.")
