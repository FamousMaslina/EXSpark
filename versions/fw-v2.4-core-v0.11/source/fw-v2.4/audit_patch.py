"""Independent byte/ELF, code-reference, RAM-state and native stub audit."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import struct
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"exsharness-full"))
from c2re.firmware import load_firmware,read_update
from c2re.sparc import new_cpu,run_native_to_nop
from unicorn import UC_PROT_READ,UC_PROT_EXEC,sparc_const as r
from candidate import references,symbols,call_target


def require(value,message):
    if not value:raise AssertionError(message)


def audit(build,candidate,out):
    fw=load_firmware("global");package,payload,*_=read_update(candidate)
    blob=(build/"bridge.bin").read_bytes();syms=symbols(build)
    config=json.loads((build/"build.json").read_text())
    require(config.get("profile")=="exspark-fw-v2.4","Wrong final output profile")
    for name,digest in config["sources"].items():
        require(sha256((HERE/name).read_bytes()).hexdigest()==digest,f"Source differs from build: {name}")
    elf=(build/"bridge.elf").read_bytes()
    require(elf[:7]==b"\x7fELF\x01\x02\x01","Expected ELF32 big endian")
    header=struct.unpack_from(">HHIIIIIHHHHHH",elf,16)
    require(header[:3]==(2,2,1) and header[3]==syms["c2_playback_open"],"Wrong ELF architecture/entry")
    extra=(build/"writer.bin").read_bytes()
    allocated=[]
    for i in range(header[11]):
        sh=struct.unpack_from(">10I",elf,header[5]+i*header[10])
        if sh[2]&2:
            require(sh[1]==1 and not sh[2]&1,"Unexpected writable/NOLOAD allocated section")
            start,end,data=(0x8ab3c,0x8b600,extra) if sh[3]>=0x8ab3c else (0x86d94,0x88f20,blob)
            require(start<=sh[3]<sh[3]+sh[5]<=end,"ELF allocation escapes DPOF")
            require(elf[sh[4]:sh[4]+sh[5]]==data[sh[3]-start:sh[3]-start+sh[5]],"ELF/raw section bytes differ")
            allocated.append({"address":hex(sh[3]),"bytes":sh[5],"flags":sh[2]})
        if sh[1]==2:
            for j in range(sh[4],sh[4]+sh[5],sh[9]):
                sym=struct.unpack_from(">IIIBBH",elf,j)
                require(not (sym[0] and sym[5]==0),"Undefined ELF symbol")
    require(len(blob)==syms["c2_payload_end"]-0x86d94,"Raw range differs from linker end")
    # The stock OSD entry must be reached without keeping an additional wrapper
    # frame; merely returning a call's value did not make GCC tail-call it.
    tail_calls=[]
    for at in range(syms['c2_idle'],syms['c2_display']-4,4):
        word=int.from_bytes(blob[at-0x86d94:at-0x86d94+4],'big')
        if word>>30==1 and call_target(at,word)==syms['c2_repaint_tail']:
            require(blob[at-0x86d94+4:at-0x86d94+8]==bytes.fromhex('81e80000'),
                    'Repaint dispatch retains the wrapper register window')
            tail_calls.append(hex(at))
    require(len(tail_calls)==1,'Expected one native idle repaint tail dispatch')
    read_tails=[]
    for at in range(syms['c2_idle'],syms['c2_display']-4,4):
        word=int.from_bytes(blob[at-0x86d94:at-0x86d94+4],'big')
        if word>>30==1 and call_target(at,word)==syms['c2_sector_tail']:
            require(blob[at-0x86d94+4:at-0x86d94+8]==bytes.fromhex('91e8001d'),
                    'Sector dispatch retains a core/bridge register window')
            read_tails.append(hex(at))
    require(len(read_tails)==1,'Expected one native sector tail dispatch')
    changes={0x4e4c4:(0x4be44,"c2_iris"),0x4c890:(0x5b95c,"c2_iris"),0x4555c:(0xd159c,"c2_metadata"),0x45598:(0xd159c,"c2_metadata"),
             0x9644c:(0x47cf4,"c2_playback_open"),0x96458:(0x48b94,"c2_playback_close"),
             0x98350:(0x47cf4,"c2_playback_open"),0x9835c:(0x48b94,"c2_playback_close"),
             0x9b810:(0x47cf4,"c2_playback_open"),0x9b81c:(0x48b94,"c2_playback_close"),
             0x9ade8:(0x9c6f8,"c2_idle"),0x9adfc:(0x29368,"c2_receive"),
             0x9add8:(0x9c338,"c2_display"),
             0x9afd4:(0xb6bc8,"c2_button"),
             0xb1e50:(0x92818,"c2_iso_still"),0x92d7c:(0x297f8,"c2_meter_wait"),0x94604:(0x297f8,"c2_meter_wait"),
             0x9b364:(0xb6f60,"c2_key")}
    changes[0x9ad80]=(0x9bf88,"c2_live_prepare")
    permitted=[(0x86d8c,0x86d94+len(blob)),(0x8ab34,0x8ab3c+len(extra))]
    require(len(extra)==syms["c2_writer_end"]-0x8ab3c and payload[0x7ab3c:0x7ab3c+len(extra)]==extra,'writer section differs')
    for site in (0xa7588,0xa7e64,0xaa5c8):
        opcode=int.from_bytes(payload[site-65536:site-65532],'big')
        require(opcode>>22==0xc2 and site+4*(opcode&0x3fffff)==0xb18a8,'Wrong zoom exit')
        permitted.append((site,site+4))
    require(fw.read(0xb18a8,8)==bytes.fromhex('81c7e00891ee0000'),'Wrong stock key return')
    require(payload[0xa523c:0xa5240]==bytes.fromhex('90100000'),'Deferred zoom request')
    permitted.append((0xb523c,0xb5240))
    for site,target in [(0x9365c,'raw_still'),(0x533d4,'c2_time')]:
        word=struct.unpack_from('>I',payload,site-65536)[0]
        require(word>>22==0xc2 and (word&0x3fffff)==((syms[target]-site)//4)&0x3fffff,'trace BA,A differs')
        permitted.append((site,site+4))
    for address,value in [(0x697d4,0x10800000+(syms['c2_diagnostic']-0x697d4)//4)]:
        require(struct.unpack_from(">I",payload,address-65536)[0]==value,"unexpected dispatch or return")
        permitted.append((address,address+4))
    require(fw.read(0x697d8,4)==bytes.fromhex("91ee0000"),"stock restore changed")
    for address,(original,target) in changes.items():
        require(call_target(address,int.from_bytes(fw.read(address,4),"big"))==original,"Original CALL target differs")
        require(call_target(address,int.from_bytes(payload[address-0x10000:address-0x10000+4],"big"))==syms[target],"Patched CALL target differs")
        require(payload[address-0x10000+4:address-0x10000+8]==bytes.fromhex("01000000"),"Delay slot changed")
        permitted.append((address,address+4))
    require(payload[0x76d94:0x76d94+len(blob)]==blob,"Candidate contains different raw payload")
    require(len(fw.payload)==len(payload),"Application length changed")
    changed=0
    for i,(before,after) in enumerate(zip(fw.payload,payload)):
        if before!=after:
            changed+=1
            require(any(a<=0x10000+i<b for a,b in permitted),f"Unapproved changed byte {0x10000+i:#x}")
    require(re.sub(rb"SUM=\d+",b"SUM=X",package[:96]).rstrip()==
            re.sub(rb"SUM=\d+",b"SUM=X",fw.package[:96]).rstrip(),"Header differs beyond SUM")
    formatter=references(fw,0x86d8c,0x88f20)
    writer=references(fw,0x8ab34,0x8b600)
    require(formatter==[{"site":"0x8b020","target":"0x86d8c","kind":"direct_call"}],"Formatter references differ")
    require(writer and all(x["target"]=="0x8ab34" and x["kind"]=="direct_call" for x in writer),"Interior/table references to disabled writer")
    indirect=[];counter=[]
    for off in range(0,len(fw.payload)-12,4):
        address=0x10000+off;w=int.from_bytes(fw.payload[off:off+4],"big")
        if w>>30!=0 or (w>>22)&7!=4:continue
        rd=(w>>25)&31;value=(w&0x3fffff)<<10
        for delta in (4,8):
            x=int.from_bytes(fw.payload[off+delta:off+delta+4],"big");op=x>>30;op3=(x>>19)&63
            if not x&(1<<13) or (x>>14)&31!=rd:continue
            imm=x&8191
            if imm&4096:imm-=8192
            if op==3 or op==2 and op3==0:target=(value+imm)&0xffffffff
            elif op==2 and op3==2:target=value|(imm&0xffffffff)
            else:continue
            if (0x86d8c<=target<0x88f20 and not 0x86d8c<=address<0x88f20) or (0x8ab34<=target<0x8b600 and not 0x8ab34<=address<0x8b600):
                indirect.append({"site":hex(address),"target":hex(target)})
            if target==0x17ef8d0:counter.append({"site":hex(address),"access":hex(address+delta)})
    require(not indirect,"Potential materialized formatter pointer")
    require(counter and all(0x8ab34<=int(x["site"],16)<0x8b600 for x in counter),"DPOF flag word also referenced outside writer")
    dest,value,count=struct.unpack(">III",fw.read(0xf7ef8,12))
    require(value==0 and dest<=0x17ef8d0 and 0x17ef8d4<=dest+count,"State is not covered by unchanged startup BSS clear")
    cpu=new_cpu();cpu.mem_map(0,0x100000);cpu.mem_write(0x10000,payload)
    cpu.mem_protect(0,0x100000,UC_PROT_READ|UC_PROT_EXEC)
    cpu.mem_map(0x1000000,0x800000);cpu.mem_map(0x200000,0x1000)
    cpu.mem_write(0x200000,bytes.fromhex("01000000")*2)
    cpu.mem_protect(0x200000,0x1000,UC_PROT_EXEC)
    stubs=[]
    for entry,expected in ((0x86d8c,0xffffffff),(0x8ab34,1)):
        cpu.mem_write(0x17ef8d0,bytes.fromhex("cafebabe"))
        cpu.reg_write(r.UC_SPARC_REG_SP,0x17ff320);cpu.reg_write(r.UC_SPARC_REG_O7,0x200000-8)
        run_native_to_nop(cpu,entry,0x200000)
        require(cpu.reg_read(r.UC_SPARC_REG_O0)==expected,"DPOF failure result differs")
        require(cpu.reg_read(r.UC_SPARC_REG_SP)==0x17ff320,"DPOF stub changed stack")
        require(bytes(cpu.mem_read(0x17ef8d0,4))==bytes.fromhex("cafebabe"),"DPOF stub changed once flag")
        stubs.append({"entry":hex(entry),"return":hex(expected),"native_return":True})
    # Execute the actual unchanged startup fill helper with the original record.
    cpu.mem_write(dest-8,b"G"*8+b"\xa5"*count+b"H"*8)
    for reg,val in ((r.UC_SPARC_REG_SP,0x17ff320),(r.UC_SPARC_REG_O7,0x200000-8),
                    (r.UC_SPARC_REG_O0,dest),(r.UC_SPARC_REG_O1,value),(r.UC_SPARC_REG_O2,count)):
        cpu.reg_write(reg,val)
    run_native_to_nop(cpu,0xdd300,0x200000)
    require(bytes(cpu.mem_read(dest,count))==bytes(count),"Startup clear helper did not zero BSS")
    require(bytes(cpu.mem_read(dest-8,8))==b"G"*8 and bytes(cpu.mem_read(dest+count,8))==b"H"*8,"Startup clear escaped its record")
    # Independently execute the errno-pointer helper used as an explicit deep-
    # allocator fixture substitution in verify_native.py. No substitution here.
    cpu.reg_write(r.UC_SPARC_REG_SP,0x17ff320);cpu.reg_write(r.UC_SPARC_REG_O7,0x200000-8)
    run_native_to_nop(cpu,0xdcf08,0x200000)
    require(cpu.reg_read(r.UC_SPARC_REG_O0)==0x17f0608,"Stock errno pointer differs")
    report={"status":"passed","candidate_sha256":sha256(package).hexdigest(),"payload_bytes":len(blob)+len(extra),
            "changed_application_bytes":changed,"everything_outside_listed_spans_identical_to_stock":True,
            "ELF_allocated_sections_match_raw_export":allocated,"undefined_symbols":False,
            "formatter_incoming_references":formatter,"writer_incoming_references":writer,
            "materialized_formatter_references":indirect,"reused_flag_original_references":counter,
            "startup_record":[hex(dest),value,count],"native_startup_clear_and_flag_zero":True,"native_DPOF_stubs":stubs,
            "native_errno_pointer_helper":hex(cpu.reg_read(r.UC_SPARC_REG_O0)),
            "scope":"static direct branches, aligned words and adjacent sethi/immediate idioms; not a proof against arbitrary computed pointers or physical boot"}
    with out.open("x",encoding="utf-8") as stream:stream.write(json.dumps(report,indent=2)+"\n")
    print(f"PASS independent patch/ELF/state audit: {out}")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--build",type=Path,required=True)
    p.add_argument("--candidate",type=Path,required=True);p.add_argument("--out",type=Path,required=True)
    a=p.parse_args();audit(a.build,a.candidate,a.out)

