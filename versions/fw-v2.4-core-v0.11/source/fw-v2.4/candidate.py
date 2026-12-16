"""Create a review candidate and exact patch map. This does not release a package."""
import argparse
from dataclasses import replace
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
import os
ROOT=Path(os.environ.get('EXS_WORKSPACE',HERE.parents[1])).resolve()
sys.path.insert(0,str(ROOT/"exsharness-full"))
from c2re.firmware import load_firmware, read_update

CAVE=(0x86D8C,0x88F20)
WRITER=0x8AB34
CALLS={0x4e4c4:(0x4be44,"c2_iris"),0x4c890:(0x5b95c,"c2_iris"),0x9AD80:(0x9bf88,"c2_live_prepare"),0x4555C:(0xD159C,"c2_metadata"),0x45598:(0xD159C,"c2_metadata"),
       0x98350:(0x47CF4,"c2_playback_open"),0x9835C:(0x48B94,"c2_playback_close"),
       0x9644C:(0x47CF4,"c2_playback_open"),0x96458:(0x48B94,"c2_playback_close"),
       0x9B810:(0x47CF4,"c2_playback_open"),0x9B81C:(0x48B94,"c2_playback_close"),
       0x9ADE8:(0x9C6F8,"c2_idle"),0x9ADFC:(0x29368,"c2_receive"),
       0x9ADD8:(0x9C338,"c2_display"),
       0x9AFD4:(0xB6BC8,"c2_button"),
       0xb1e50:(0x92818,"c2_iso_still"),0x92D7C:(0x297F8,"c2_meter_wait"),0x94604:(0x297F8,"c2_meter_wait"),
       0x9B364:(0xB6F60,"c2_key")}


def symbols(build):
    return {p[2]:int(p[0],16) for line in (build/"bridge.symbols.txt").read_text().splitlines()
            if len(p:=line.split())==3}


def call_target(site,word):
    if word>>30!=1: raise ValueError(f"Not a CALL at {site:#x}")
    disp=(word&0x3fffffff)<<2
    if disp&0x80000000:disp-=0x100000000
    return (site+disp)&0xffffffff


def references(fw,lo,hi):
    events=[]
    for off in range(0,len(fw.payload)-3,4):
        site=0x10000+off; word=int.from_bytes(fw.payload[off:off+4],"big")
        target=None; kind=None
        if word>>30==1:
            target=call_target(site,word); kind="direct_call"
        elif word>>30==0 and (word>>22)&7==2:
            disp=(word&0x3fffff)<<2
            if disp&0x800000:disp-=0x1000000
            target=(site+disp)&0xffffffff;kind="branch"
        elif lo<=word<hi:
            target=word;kind="aligned_word_candidate"
        if target is not None and lo<=target<hi and not lo<=site<hi:
            events.append({"site":hex(site),"target":hex(target),"kind":kind})
    return events


def create(build,out):
    fw=load_firmware("global"); syms=symbols(build)
    blob=(build/"bridge.bin").read_bytes()
    if len(blob)>CAVE[1]-CAVE[0]-8 or syms["c2_payload_end"]!=CAVE[0]+8+len(blob):
        raise ValueError("Payload does not fit formatter range")
    refs=references(fw,*CAVE)
    if refs!=[{"site":"0x8b020","target":"0x86d8c","kind":"direct_call"}]:
        raise ValueError(f"Formatter incoming references differ: {refs}")
    payload=bytearray(fw.payload); patches=[]
    def patch(va,data,why):
        off=fw.offset(va,len(data)); old=bytes(payload[off:off+len(data)])
        if old!=fw.read(va,len(data)):raise ValueError("Overlapping patches")
        payload[off:off+len(data)]=data
        patches.append({"address":hex(va),"package_offset":hex(off+96),"bytes":len(data),
                        "original_sha256":sha256(old).hexdigest(),"patched_sha256":sha256(data).hexdigest(),
                        "original_hex":old.hex() if len(data)<=16 else None,
                        "destination":hex(syms[why]) if why in syms else ("0x%x"%syms["c2_diagnostic"] if va==0x697d4 else None),
                        "patched_hex":data.hex() if len(data)<=16 else None,"reason":why})
    # Leaf stubs return the established failure value without card access.
    patch(CAVE[0],bytes.fromhex("81c3e00890103fff"),"DPOF formatter disabled: return -1")
    patch(CAVE[0]+8,blob,"minimal Exspark loading/callback bridge; menu is separate SmartMedia CORE.BIN")
    patch(WRITER,bytes.fromhex("81c3e00890102001"),"DPOF writer disabled: return 1 before any operation")
    tail=(build/"writer.bin").read_bytes()
    assert len(tail)<=2756 and syms["c2_writer_end"]==0x8ab3c+len(tail)
    writer=references(fw,0x8ab34,0x8b600)
    assert writer and all(r['target']=='0x8ab34' and r['kind']=='direct_call' for r in writer)
    patch(0x8ab3c,tail,"Disabled DPOF writer interior: live view, diagnostics and loader services")
    # Annul the fall-through delay slot, replay the displaced non-CTI
    # inside the bridge and resume at site+4. No stock CALL is moved.
    trace = {0x533d4:(0x05005fba,"c2_time"),0x9365c:(0x05005f75,"raw_still")}
    for site,(before,name) in trace.items():
        assert int.from_bytes(fw.read(site,4),'big')==before
        patch(site,struct.pack(">I",0x30800000|(((syms[name]-site)//4)&0x3fffff)),name)
    for a,before,after,reason in (
        (0x697d4,0x81c7e008,0x10800000|(((syms['c2_diagnostic']-0x697d4)//4)&0x3fffff),
         "Supplement stock error rendering after original RESTORE"),):
        assert int.from_bytes(fw.read(a,4),'big')==before
        patch(a,struct.pack(">I",after),reason)
    for site,(old,sym) in CALLS.items():
        if call_target(site,int.from_bytes(fw.read(site,4),"big"))!=old or fw.read(site+4,4)!=bytes.fromhex("01000000"):
            raise ValueError(f"Original CALL/delay differs at {site:#x}")
        patch(site,struct.pack(">I",0x40000000|(((syms[sym]-site)//4)&0x3fffffff)),sym)
    # Remove all three shooting zoom routes at their exclusive branches.
    # BA,A bypasses the load in the delay slot. Preserve the SDK check at
    # a7e4c and all non-zoom users of the shared selection helpers.
    for site,mode,delay in [(0xa7588,0,0xd800a000),(0xa7e64,15,0xd408a0c8),(0xaa5c8,150,0xd800a000)]:
        assert fw.read(site,8)==struct.pack(">II",0x05005f76,delay)
        patch(site,struct.pack(">I",0x30800000+((0xb18a8-site)//4)),
              f"Remove digital zoom from state {mode} UP/DOWN via stock return 0xb18a8")
    assert fw.read(0xb523c,8)==bytes.fromhex("901020017fffbdfd")
    patch(0xb523c,bytes.fromhex("90100000"),"Use stock 1x setting for deferred zoom request")
    # Preserve the original header bytes except SUM, and its exact 96-byte size.
    import re
    header=re.sub(rb"SUM=\d+",f"SUM={sum(payload)}".encode(),fw.package[:96])
    header=header.rstrip(b" ").ljust(96,b" ")
    if len(header)!=96:raise ValueError("Header overflow")
    data=header+payload
    out.mkdir(parents=True,exist_ok=False)
    (out/"candidate.bin").write_bytes(data)
    parsed=read_update(out/"candidate.bin")
    if parsed[1]!=payload:raise AssertionError("Packaged payload differs")
    # Every byte outside these exact spans must equal stock, including all
    # update code, shared file drivers, runtime copy records and boot entry.
    spans=[(int(p["address"],16),int(p["address"],16)+p["bytes"]) for p in patches]
    changed=[i+0x10000 for i,(a,b) in enumerate(zip(fw.payload,payload)) if a!=b]
    if any(not any(lo<=a<hi for lo,hi in spans) for a in changed):raise AssertionError("Unlisted patch")
    protected={"native updater":(0x2F380,0x30D00),"card detection/parser":(0x363C0,0x36CA4),
               "update confirmation":(0xB1780,0xB1814),"shared application open/close":(0x47CF4,0x491B0),
               "stock storage/filesystem":(0x15BA8,0x276C0),"runtime initialization":(0xDCA70,0xDCD00),
               "startup records":(0xF7EF8,0xF7F2C),"DPOF reader used before update probe":(0x8A27C,0x8AB34)}
    preserved=[]
    for name,(lo,hi) in protected.items():
        original=fw.read(lo,hi-lo)
        if original!=payload[lo-0x10000:hi-0x10000]:raise AssertionError(f"Protected range changed: {name}")
        preserved.append({"name":name,"start":hex(lo),"end_exclusive":hex(hi),"sha256":sha256(original).hexdigest()})
    report={"firmware_version":"2.4","core_version":"0.11",
            "core_sha256":sha256((build/'CORE.BIN').read_bytes()).hexdigest(),
            "stock":fw.identity(),"candidate_sha256":sha256(data).hexdigest(),
            "header_patch":{"package_offset":"0x0","bytes":96,"address":None,
                "original_sha256":sha256(fw.package[:96]).hexdigest(),
                "patched_sha256":sha256(header).hexdigest(),"reason":"Update SUM bookkeeping only"},
            "candidate_payload_sha256":sha256(payload).hexdigest(),"patches":patches,
            "changed_payload_bytes":len(changed),"protected_ranges_unchanged":preserved,
            "writer_incoming_references":writer,"formatter_incoming_references":refs,"build":str(build.relative_to(ROOT)),
            "version_policy":"Original VER and DVR retained; stock parser accepts equal/lower/higher labels offline",
            "status":"candidate; release requires native integration/error matrix and update checks"}
    (out/"patch-map.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(f"CANDIDATE {len(data)} bytes, SHA-256 {report['candidate_sha256']}")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--build",type=Path,required=True);p.add_argument("--out",type=Path,required=True)
    a=p.parse_args();create(a.build.resolve(),a.out.resolve())

