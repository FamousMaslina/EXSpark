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
    require(config.get("profile")=="exspark-fw-rc2-v3.0","Wrong final output profile")
    for name,digest in config["sources"].items():
        require(sha256((HERE/name).read_bytes()).hexdigest()==digest,f"Source differs from build: {name}")
    elf=(build/"bridge.elf").read_bytes()
    require(elf[:7]==b"\x7fELF\x01\x02\x01","Expected ELF32 big endian")
    header=struct.unpack_from(">HHIIIIIHHHHHH",elf,16)
    require(header[:3]==(2,2,1) and header[3]==syms["c2_playback_open"],"Wrong ELF architecture/entry")
    extra=(build/"writer.bin").read_bytes()
    # Independent allowed intervals, from original function boundaries.
    # Retain gates, their delay words and the original movie worker exit.
    budgets={0x94610:0x95ac8,0xb9878:0xb9e14,0xc406c:0xc4508,
        0xc4b6c:0xc4f4c,0xc72a8:0xc7654,0xc7660:0xc87d4,
        0xc89e8:0xc98c0,0xc98c8:0xca16c,0xca178:0xcbd24}
    mov={a:(build/f'mov-{a:x}.bin').read_bytes() for a in budgets}
    for a,data in mov.items():
        require(0<len(data)<=budgets[a]-a and fw.read(a,len(data))!=data and
                payload[a-65536:a-65536+len(data)]==data,'MOV export '+hex(a))
    core=(build.parent/'core/core.elf').read_bytes()
    body=(build/'CORE.BIN').read_bytes()
    core_sections={}
    for i in range(struct.unpack_from('>H',core,48)[0]):
        sh=struct.unpack_from('>10I',core,struct.unpack_from('>I',core,32)[0]+40*i)
        if sh[2]&2 and sh[5]:
            require(sh[1]==1 and not sh[2]&1,'writable Core section')
            section=core[sh[4]:sh[4]+sh[5]]
            if sh[3]:
                require(mov[sh[3]]==section,'helper ELF')
                core_sections[sh[3]]=section
            else:require(section==body[80:80+sh[5]],'card ELF')
    require(set(core_sections)==set(mov)-{0xc406c,0xc4b6c,0xc72a8},'support sections')
    digest=sha256()
    for a,b in sorted(core_sections.items()):digest.update(struct.pack('>II',a,len(b))+b)
    require(body[-32:]==digest.digest(),'helper identity')
    require(payload[syms['paired_header']-65536:syms['paired_header']-65536+80]==body[:80],'firmware pair')
    # Incoming direct references from stock. The C94C8 caller at C85B4
    # disappears with the parser. Other aligned hits are font data.
    incoming=[]
    glyphs={0xdeab0,0xdf6a0,0xe02a8,0xe1edc,0xe202c,0xe25b4,0xe49d4,0xe58d8}
    for lo,hi in [(0x94424,0x95ac8),*[(a,b) for a,b in budgets.items() if a!=0x94610]]:
        for ref in references(fw,lo,hi):
            src=int(ref['site'],16)
            require((src in glyphs and ref['kind']=='aligned_word_candidate') or
                    (src==0xc85b4 and ref['target']=='0xc94c8' and src<0xc7660+len(mov[0xc7660])),
                    'Unexpected Movie reference '+str(ref))
            incoming.append(ref)
    require(fw.read(0x94d6c,24)==struct.pack('>6I',0x94d84,0x94d98,0x94da8,0x94dbc,0x94dd0,0x94de0),'worker jump table')
    require(fw.read(0x95ac8,12)==payload[0x85ac8:0x85ad4],'worker return')
    allocated=[]
    for i in range(header[11]):
        sh=struct.unpack_from(">10I",elf,header[5]+i*header[10])
        if sh[2]&2:
            require(sh[1]==1 and not sh[2]&1,"Unexpected writable/NOLOAD allocated section")
            start,end,data=(0x8ab3c,0x8b600,extra) if sh[3]>=0x8ab3c else (0x86d94,0x88f20,blob)
            if sh[3] in mov:start,end,data=sh[3],budgets[sh[3]],mov[sh[3]]
            require(start<=sh[3]<sh[3]+sh[5]<=end,"ELF allocation escapes permitted regions")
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
    begin=syms['c2_sector_tail']-0x86d94
    require(blob[begin:begin+52].hex()=='de222038d202202cd402203096102001c202203480a0600402800006030000809fc060989010200110800004010000009fc06174',
            'Check stock sector continuations')
    dispatch_sites=[pc for pc in range(syms['c2_core'],syms['load']-4,4)
        if int.from_bytes(blob[pc-0x86d94:pc-0x86d90],'big')>>30==1 and
        call_target(pc,int.from_bytes(blob[pc-0x86d94:pc-0x86d90],'big'))==syms['c2_dispatch']]
    require(len(dispatch_sites)==1,'missing Core tail')
    at=dispatch_sites[0]+4-0x86d94
    require(int.from_bytes(blob[at:at+4],'big')&0xc1f80000==0x81e80000,'Core dispatch retains a register window')
    changes={0xa90c4:(0xa4618,"c2_drive"),0x4e4c4:(0x4be44,"c2_iris"),0x4c890:(0x5b95c,"c2_iris"),
             0x9644c:(0x47cf4,"c2_playback_open"),0x96458:(0x48b94,"c2_playback_close"),
             0x98350:(0x47cf4,"c2_playback_open"),0x9835c:(0x48b94,"c2_playback_close"),
             0x9b810:(0x47cf4,"c2_playback_open"),0x9b81c:(0x48b94,"c2_playback_close"),
             0x9ade8:(0x9c6f8,"c2_idle"),0x9adfc:(0x29368,"c2_receive"),
             0x9add8:(0x9c338,"c2_display"),
             0x9afd4:(0xb6bc8,"c2_button"),
             0xb1e50:(0x92818,"c2_iso_still"),0x92d7c:(0x297f8,"c2_meter_wait"),0x94604:(0x297f8,"c2_meter_wait"),
             0x9b364:(0xb6f60,"c2_key")}
    changes[0x9ad80]=(0x9bf88,"c2_live_prepare")
    permitted=[(a,a+len(b)) for a,b in mov.items()]+[(0x86d8c,0x86d94+len(blob)),(0x8ab34,0x8ab3c+len(extra))]
    require(len(extra)==syms["c2_writer_end"]-0x8ab3c and payload[0x7ab3c:0x7ab3c+len(extra)]==extra,'writer section differs')
    site=0xd2288
    word=struct.unpack_from(">I",payload,site-65536)[0]
    require(word>>22==0x42 and site+((word&0x3fffff)-0x400000)*4==syms['c2_marker'],"observer branch differs")
    require(fw.read(site,8).hex()=="d417bfee2900003f" and syms["scanner_resume"]==0xd2290,"scanner changed")
    require(fw.read(0x4555c,64)==payload[0x3555c:0x3559c],"metadata calls differ from stock")
    permitted.append((site,site+4))
    for site in (0xa7588,0xa7e64,0xaa5c8):
        opcode=int.from_bytes(payload[site-65536:site-65532],'big')
        require(opcode>>22==0xc2 and site+4*(opcode&0x3fffff)==0xb18a8,'Wrong zoom exit')
        permitted.append((site,site+4))
    require(fw.read(0xb18a8,8)==bytes.fromhex('81c7e00891ee0000'),'Wrong stock key return')
    require(payload[0xa523c:0xa5240]==bytes.fromhex('90100000'),'Deferred zoom request')
    permitted.append((0xb523c,0xb5240))
    def instruction(addr):return struct.unpack_from('>I',payload,addr-65536)[0]
    def branch(addr,op,dest):
        require(instruction(addr)==op|(((dest-addr)//4)&0x3fffff),'wrong branch '+hex(addr))
    # Derive capacities from the memory map and inventory all old producers.
    for value,target,count in [(0x412000,0x16b2000-0x130c800,8),(0x171e800,0x16b2000,2)]:
        found=[]
        for pc in range(0x10000,0xdd980,4):
            old=int.from_bytes(fw.read(pc,4),'big')
            if old&0xc1ffffff==0x01000000+(value>>10):
                require(instruction(pc)==old+(target-value)//1024,'JPEG map')
                permitted.append((pc,pc+4));found.append(pc)
        require(len(found)==count,'unexpected capacity producer')
    require(payload[0x18f50:0x19064]==fw.read(0x28f50,0x114),'IRQ14 differs')
    require(payload[0x8a6ac:0x8ad80]==fw.read(0x9a6ac,0x6d4),'application startup differs')
    require(payload[0xdeab0-0x10000:0xdeab4-0x10000]==bytes.fromhex('000c80a0'),'glyph data changed')
    require(references(fw,0xc7654,0xc765c)==[dict(site='0xc7624',target='0xc7654',kind='direct_call')],'MOV interior reference')
    def allow(site,dest):
        require(not dest%4,'misaligned target')
        branch(site,0x30800000,dest)
        permitted.append((site,site+4))
    for label,addresses in {
        'raw_still':[0x9365c], 'c2_time':[0x533d4],
        'deny_movie':[0xa61f8,0xba1d8,0xba438,0xba6f8,0xbb214,0xc4064,0xc4b64,0xc72a0,0xc7654,0xb9e14,0xb9fc8,0xbabd8,0xbad5c,0xc89dc,0xca16c],
        'deny_encoder':[0xb9870,0xc98c0],
        'deny_selection':[0x9e51c],'allowed_drive':[0xa4c48],
        'gate_publish':[0xbfd58],'gate_copy':[0xbfe54],'gate_save':[0x9dd4c],
        'gate_capture' :[0x92818],'gate_encoder':[0xb939c],'gate_dma':[0xbcb6c],
        'gate_launch':[0xbe53c],'gate_read':[0xc0c08],
        'program_main':[0xbd804],'program_thumb':[0xbd694],'band_limit':[0xbee84],
        'decoder_cache':[0xc1584],'decoder_index':[0xc6cf8],'decoder_other':[0xc0858],
        'decoder_main':[0xc3cac],'decoder_small':[0xc4744],
        'gate_small':[0xc6b0c],'gate_full':[0xc6c58]
    }.items():
        for site in addresses:allow(site,syms[label])
    for store in [0xc0aa8,0xc0ac4,0xc1a18,0xc1cf8,0xc3468,0xc3484,0xc3ef0,0xc3f0c,0xc4890,0xc6e7c]:
        allow(store-4,syms['bank_'+format(store,'x')])
        require(not references(fw,store,store+4) and syms['store_'+format(store,'x')]==store,'Bank bypass')
    for site,dest in [(0x544c8,0x5453c),(0x939b0,0x93b68),(0xbc924,0xbc98c),(0x43474,0x43770),(0x6a93c,0x6a9a8),(0x92ad0,0x92b10),
                      (0x93fd8,0x940f0),(0x9441c,0x95ac8),(0xb1e08,0xb1e50),
                      (0xbc28c,0xbc350),(0xd16f0,0xd1758)]:allow(site,dest)
    stores=[]
    for site in range(0x10008,0xdd980,4):
        old=int.from_bytes(fw.read(site,4),'big')
        if old&0xc1ffffff not in (0xc02d20c3,0xc02d20c8) or not old>>25&31:continue
        if fw.read(site-4,4).hex()!='29005f76' and fw.read(site-8,4).hex()!='29005f76':continue
        if site in (0xa4d74,0xa4da4):continue # unreachable arms after allowed_drive
        require(instruction(site)==old&0xc1ffffff,hex(site))
        permitted.append((site,site+4))
        stores.append(hex(site))
    require(len(stores)==22,'mode stores')
    require(payload[0x7e314:0x7e62c]==fw.read(0x8e314,0x318),'shared error service')
    require(fw.read(0xa8470,4).hex()=="000a8528" and struct.unpack_from(">I",payload,0x98470)[0]==syms["c2_panorama"],"mode 72 menu dispatch")
    permitted.append((0xa8470,0xa8474))
    require(payload[0x597d4:0x597dc]==fw.read(0x697d4,8),"stock error path")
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
            if any(a<=target<b and not a<=address<b for a,b in budgets.items()) or (0x86d8c<=target<0x88f20 and not 0x86d8c<=address<0x88f20) or (0x8ab34<=target<0x8b600 and not 0x8ab34<=address<0x8b600):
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
    patch_map=json.loads((candidate.parent/'patch-map.json').read_bytes())
    original=bytearray(fw.package)
    declared=[]
    for e in patch_map['patches']:
        a=int(e['address'],16);n=e['bytes'];off=int(e['package_offset'],16)
        require(off==a-0x10000+96 and n>0,'coordinate')
        require(sha256(original[off:off+n]).hexdigest()==e['original_sha256'],'original span')
        require(sha256(package[off:off+n]).hexdigest()==e['patched_sha256'],'candidate span')
        original[off:off+n]=package[off:off+n]
        declared.append((a,a+n))
    require(all(b<=c for (a,b),(c,d) in zip(sorted(declared),sorted(declared)[1:])),'overlap')
    require(original[96:]==payload and sorted(declared)==sorted([(a,b) for a,b in permitted if a not in (0x86d8c,0x8ab34)]
              +[(0x86d8c,0x86d94),(0x86d94,0x86d94+len(blob)),(0x8ab34,0x8ab3c),(0x8ab3c,0x8ab3c+len(extra))]),'map and oracle differ')
    report={"status":"passed","retired_bytes":sum(map(len,mov.values())),"mov_incoming":incoming,"patch_count":len(declared),"candidate_sha256":sha256(package).hexdigest(),"dpof_bytes":len(blob)+len(extra),"total_code_and_data_bytes":len(blob)+len(extra)+sum(map(len,mov.values())),
            "changed_application_bytes":changed,"disabled_mode_stores":stores,"everything_outside_listed_spans_identical_to_stock":True,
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

