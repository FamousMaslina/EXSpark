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
sys.path.insert(0,str(ROOT/"support"))
from c2re.firmware import load_firmware, read_update

CAVE=(0x86D8C,0x88F20)
WRITER=0x8AB34
CALLS={0x52348:(0x49320,"c2_high_seed"),0x4e758:(0x49320,"c2_high_seed"),
        0x59314:(0x550ac,"c2_high_convert"),0x5245c:(0x552e4,"c2_high_write"),0x530a0:(0x552e4,"c2_high_write"),
        0x5398c:(0x552e4,"c2_high_write"),
        0x53d08:(0x552e4,"c2_high_write"),0x54564:(0x582c0,"c2_film"),0x641a0:(0x57fa0,"c2_wb"),0x52ed8:(0x5f800,"c2_af_entry"),
       0x4e4c4:(0x4be44,"c2_iris"),0x4c890:(0x5b95c,"c2_iris"),
       0xb1e50:(0x92818,"c2_iso_still"),0x92d7c:(0x297f8,"c2_meter_wait"),0x94604:(0x297f8,"c2_meter_wait"),
       0xa90c4:(0xa4618,"c2_drive"),0x9AD80:(0x9bf88,"c2_live_prepare"),
       0x98350:(0x47CF4,"c2_playback_open"),0x9835C:(0x48B94,"c2_playback_close"),
       0x9644C:(0x47CF4,"c2_playback_open"),0x96458:(0x48B94,"c2_playback_close"),
       0x9B810:(0x47CF4,"c2_playback_open"),0x9B81C:(0x48B94,"c2_playback_close"),
       0x9ADE8:(0x9C6F8,"c2_idle"),0x9ADFC:(0x29368,"c2_receive"),
       0x9ADD8:(0x9C338,"c2_display"),
       0x9AFD4:(0xB6BC8,"c2_button"),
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
                        "destination":hex(syms[why]) if why in syms else None,
                        "patched_hex":data.hex() if len(data)<=16 else None,"reason":why})
    # Leaf stubs return the established failure value without card access.
    patch(CAVE[0],bytes.fromhex("81c3e00890103fff"),"DPOF formatter disabled: return -1")
    patch(CAVE[0]+8,blob,"EXC5 loader, capability advertisement and resident Core services")
    patch(WRITER,bytes.fromhex("81c3e00890102001"),"DPOF writer disabled: return 1 before any operation")
    tail=(build/"writer.bin").read_bytes()
    assert len(tail)<=2756 and syms["c2_writer_end"]==0x8ab3c+len(tail)
    writer=references(fw,0x8ab34,0x8b600)
    assert writer and all(r['target']=='0x8ab34' and r['kind']=='direct_call' for r in writer)
    patch(0x8ab3c,tail,"Disabled DPOF writer interior: EXC5 target selection, live view, display, ABI checks and imaging gates")
    assert fw.read(0xd2288,8)==bytes.fromhex("d417bfee2900003f")
    patch(0xd2288,struct.pack(">I",0x10800000|(((syms['c2_marker']-0xd2288)//4)&0x3fffff)),"c2_marker")
    # No new startup execution or update-state dependency. These are native
    # constants, including the initial capacity and the close/retry resets.
    for old,new,sites in [
      (0x412000,0x3a5800,(0x90524,0x90534,0x91de4,0x928f0,0x928fc,0x9407c,0x942c0,0x9e178)),
      (0x171e800,0x16b2000,(0x93d28,0x93d6c))]:
        for site in sites:
            ins=int.from_bytes(fw.read(site,4),'big')
            assert ins&0xc1ffffff==0x1000000|(old>>10)
            patch(site,struct.pack('>I',ins&0xffc00000|(new>>10)),f'Still JPEG partition {old:#x} -> {new:#x}')
    # Successors of RC3.1's entry gates. Keep their delay words and
    # every stock exit intact. C94C8 is private to the gated parser.
    movie=references(fw,0xc7654,0xc87d4)
    for start,reason in {
        0x94610:"Preferences, catalogue, frame acquisition in bypassed Movie worker",
        0xb9878:"Packed display service in disabled Movie encoder",
        0xc406c:"Bounded RAW, ISO and time continuations in disabled MOV playback",
        0xc4b6c:"Partition service in disabled MOV playback",
        0xc72a8:"Meter, iris and verified Core relocation in disabled MOV metadata",
        0xc7660:"RAW slot protocol in retired MOV parser",
        0xc89e8:"EXSLUA2 and preview in retired MOV table routines",
        0xc98c8:"Fixed assets and script value display in disabled Movie encoder",
        0xb9e1c:"EXC5 FAT stream in disabled Movie routine",
        0xba1e0:"C2SP compat in disabled Movie routine",
        0xba440:"C2SP directory in disabled Movie routine",
        0xba700:"C2SP activate in disabled Movie routine",
        0xbabe0:"C2SP staging in disabled Movie routine",
        0xbad64:"C2SP header validation and FILM setup in disabled Movie routine",
        0xbb21c:"C2SP dispatch and AF score gates in disabled Movie routine",
        0xca178:"Native imaging and monitor helpers in disabled Movie writer"
    }.items():
        patch(start,(build/f'mov-{start:x}.bin').read_bytes(),reason)
    entries = {0x549d4:(0x93322001,"c2_high_private"),0x5e3e0:(0x05005fbc,"c2_focus_result"),
        0x533d4:(0x05005fba,"c2_time"),0x9365c:(0x05005f75,"raw_still"),
        0xbfd58:(0x9de3bfa0,"gate_publish"),
        0xbfe54:(0x9de3bfa0,"gate_copy"),
        0x9dd4c:(0x05005fbe,"gate_save"),
        0xc0aa4:(0x29002802,"bank_c0aa8"),
        0xc0ac0:(0x29002802,"bank_c0ac4"),
        0xc1a14:(0x29002802,"bank_c1a18"),
        0xc1cf4:(0x29002802,"bank_c1cf8"),
        0xc3464:(0x29002802,"bank_c3468"),
        0xc3480:(0x29002802,"bank_c3484"),
        0xc3eec:(0x29002802,"bank_c3ef0"),
        0xc3f08:(0x29002802,"bank_c3f0c"),
        0xc488c:(0x29002802,"bank_c4890"),
        0xc6e78:(0x29002802,"bank_c6e7c"),

        0x92818:(0x9de3bf80,"gate_capture"),
        0xb939c:(0x9de3be50,"gate_encoder"),
        0xbcb6c:(0x9de3bfa0,"gate_dma"),
        0xbe53c:(0x9de3bfa0,"gate_launch"),
        0xbd694:(0xd8252394,"program_thumb"),
        0xbd804:(0xd6252394,"program_main"),
        0xbee84:(0x29005fc0,"band_limit"),
        0xc0c08:(0x9de3bfa0,"gate_read"),
        0xc6b0c:(0x92100010,"gate_small"),
        0xc6c58:(0x92100010,"gate_full"),
        0xc0858:(0xf6252394,"decoder_other"),
        0xc1584:(0xf2252394,"decoder_cache"),
        0xc3cac:(0xee252394,"decoder_main"),
        0xc4744:(0xee252394,"decoder_small"),
        0xc6cf8:(0xf2252394,"decoder_index"),
        0xb9e14:(0x9de3bfa0,"deny_movie"),
        0xb9fc8:(0x9de3bfa0,"deny_movie"),
        0xbabd8:(0x9de3bfa0,"deny_movie"),
        0xbad5c:(0x9de3bfa0,"deny_movie"),
        0xc89dc:(0x9de3bf90,"deny_movie"),
        0xca16c:(0x9de3b970,"deny_movie"),
        0xc4064:(0x9de3bfa0,"deny_movie"),
        0xc4b64:(0x9de3bfa0,"deny_movie"),
        0xc72a0:(0x9de3bfa0,"deny_movie"),
        0xc7654:(0x9de3bf70,"deny_movie"),
        0xc98c0:(0x9de3be80,"deny_encoder"),
        0xba438:(0x9de3bf78,"deny_movie"),
        0xba1d8:(0x9de3bfa0,"deny_movie"),
        0xba6f8:(0x9de3bfa0,"deny_movie"),
        0xbb214:(0x9de3bfa0,"deny_movie"),
        0xb9870:(0x9de3bf90,"deny_encoder"),
        0xa61f8:(0x9de3bfa0,"deny_movie"),
        0x9e51c:(0x29005fc2,"deny_selection"),
        0xa4c48:(0xb00e20ff,"allowed_drive"),
    }
    for site,(before,name) in entries.items():
        assert int.from_bytes(fw.read(site,4),'big')==before
        assert syms[name]%4==0
        patch(site,struct.pack(">I",0x30800000|(((syms[name]-site)//4)&0x3fffff)),name)
    # Route to existing stock exits. Non-photo files still participate in
    # stock filename accounting. Do not edit the physical directory.
    for site,old,dest,why in [
        (0x544c8,0x05005f75,0x5453c,'Route both multi-frame selectors to the single acquisition'),
        (0x939b0,0x1280006e,0x93b68,'No stale mode-150 image expansion or oversized source copy'),
        (0xbc924,0x1b005f8d,0xbc98c,'One still slot, fixed prefix before every JPEG'),
        (0x43474,0x80a3e04d,0x43770,'Catalogue: MOV uses the non-photo path'),
        (0x6a93c,0x90102001,0x6a9a8,'Format 6: return -1 before alternate open'),
        (0xd16f0,0x05005fc4,0xd1758,'MOV metadata: stock unsupported marker and exit'),
        (0xb1e08,0x02800012,0xb1e50,'Only the still capture entry'),
        (0x9441c,0x05005f76,0x95ac8,'Movie worker: stock exit before setup'),
        (0xbc28c,0x12800031,0xbc350,'No movie encoder setup'),
        (0x92ad0,0x08800010,0x92b10,'Skip sequential arm'),
        (0x93fd8,0x02800046,0x940f0,'Single completion, no held-shutter loop')]:
        assert fw.read(site,4)==struct.pack('>I',old),hex(site)
        patch(site,struct.pack('>I',0x30800000|(((dest-site)//4)&0x3fffff)),why)
    # Suppress the actual enable stores as well as recalled/temporary restores.
    # Preserve the self-timer byte at +0xa4. Never edit the queue or gauge.
    for off,sites in [
      (0xc3,(0x29ed0,0x29ee4,0xa10c0,0xa3af8,0xa9d3c,0xaa1dc,0xb47ec,
             0xb6374,0xb69e8,0xb6ac8,0xb6d40)),
      (0xc8,(0x29f34,0xa10fc,0xa2168,0xa3b08,0xa9d64,0xaa230,0xb47fc,
             0xb69f8,0xb6b10,0xb6d70,0xc5d00))]:
        for site in sites:
            ins=int.from_bytes(fw.read(site,4),'big')
            assert ins&0xc1ffffff==0xc02d2000|off and ins>>25&31
            assert bytes.fromhex("29005f76") in fw.read(site-8,8)
            patch(site,struct.pack('>I',ins&0xc1ffffff),
                  'Clear recalled '+('sequential' if off==0xc3 else 'movie')+' setting')
    assert fw.read(0xa8470,4)==struct.pack(">I",0xa8528)
    patch(0xa8470,struct.pack(">I",syms["c2_panorama"]),"c2_panorama")
    assert fw.read(0x5f994,8).hex()=="7ffff4ae01000000"
    patch(0x5f998,struct.pack(">I",0xf623a068),"Latch AF mode in CALL delay slot, st %i3,[%sp+104]")
    for pc,word,name in [(0x5d1ec,0x9807bac0,"c2_af_early"),
                         (0x5d7f4,0x9007bf70,"c2_af_final"),
                         (0x5d97c,0x9007bf70,"c2_af_rejected")]:
        assert fw.read(pc,4)==struct.pack(">I",word)
        patch(pc,struct.pack(">I",0x30800000|((syms[name]-pc)//4)),name)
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
    report={"firmware_version":"V3.3","core_version":"V1.4.1",
            "core_sha256":sha256((build/'CORE.BIN').read_bytes()).hexdigest(),
            "stock":fw.identity(),"candidate_sha256":sha256(data).hexdigest(),
            "header_patch":{"package_offset":"0x0","bytes":96,"address":None,
                "original_sha256":sha256(fw.package[:96]).hexdigest(),
                "patched_sha256":sha256(header).hexdigest(),"reason":"Update SUM bookkeeping only"},
            "candidate_payload_sha256":sha256(payload).hexdigest(),"patches":patches,
            "changed_payload_bytes":len(changed),"protected_ranges_unchanged":preserved,
            "movie_incoming_references":movie,"writer_incoming_references":writer,"formatter_incoming_references":refs,"build":str(build.relative_to(ROOT)),
            "version_policy":"Original VER and DVR retained; stock parser accepts equal/lower/higher labels offline",
            "status":"offline candidate only, IC102 isolation unverified"}
    (out/"patch-map.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(f"CANDIDATE {len(data)} bytes, SHA-256 {report['candidate_sha256']}")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--build",type=Path,required=True);p.add_argument("--out",type=Path,required=True)
    a=p.parse_args();create(a.build.resolve(),a.out.resolve())
