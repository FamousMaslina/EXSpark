"""Bounded GUI work, queued stock reads and isolated native NAND/ECC checks.

The caller executes the real raw sector wrappers. Each NAND boundary runs the
unchanged Full V3.3 NativeCard worker on a separate initialized CPU, then supplies
its independently checked bytes to the caller. This is not a single-CPU complete
camera run. The direct full-wrapper control's emulator fault is retained outside
this passing check; it does not establish a hardware stack fault.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
from verify_native import Machine,NativeBlocks,SENTINEL,r
from c2re.firmware import load_firmware
from c2re.smartmedia import CardImage,NativeCard
from unicorn import UC_HOOK_BLOCK
from exs_cli import run_process,write_json


def child(build,core_build,firmware,out):
    core=(core_build/'CORE.BIN').read_bytes()
    m=Machine(build,firmware,'responsive-empty-card',core)
    cs={p[2]:int(p[0],16) for line in (core_build/'core.symbols.txt').read_text().splitlines()
        if len(p:=line.split())==3}
    card=None
    try:
        counts=[0];raw_stacks=[]
        def observe(cpu,address,size,_data):
            counts[0]+=size//4
            if address==0x20098:raw_stacks.append(cpu.reg_read(r.UC_SPARC_REG_SP))
        # Install before the first execution; adding a block observer after
        # translation misses already-cached blocks on this Unicorn build.
        hook=m.cpu.hook_add(UC_HOOK_BLOCK,observe)
        # Match the user's no-script/no-feature installation. The existing
        # fixture has CORE.BIN only and no SCRIPTS directory. Use 32 MiB geometry.
        disk=bytearray(m.disk[:64000*512]);struct.pack_into('<I',disk,32,64000)
        m.disk=disk;m.disk_hash=sha256(disk).hexdigest()
        m.view()
        for _ in range(32):
            m.idle()
            if m.word(0x17ef8d0)&8:break
        else:raise AssertionError('Core did not load')
        base=m.state()+888
        raw_stacks.clear()
        card=NativeCard(load_firmware('global'),CardImage(disk,identifier=bytes.fromhex('ec75')))
        read_jobs=[]
        def nand(_args):
            assert m.word(0x17e1cb8)==1
            lba=m.word(0x17e1cbc);buffer=m.word(0x17e1cc0)
            block=card.read_sector(lba)
            assert block==bytes(disk[lba*512:(lba+1)*512])
            m.cpu.mem_write(buffer,block);m.word(0x17e1cb8,0);m.word(0x17e1cbc,lba+1)
            read_jobs.append(lba)
            return 0
        m.extra_services={0x1d65c:nand}
        def event(key):
            m.cpu.mem_write(0x17c0000,bytes((0,0,14,key)))
            status=m.call(m.syms['c2_receive'],(0x17c0000,0))
            assert status==1
            m.call(m.syms['c2_button'],(key,))
            return status
        counts[0]=0;assert event(1)==1;opening=counts[0]
        measured=[]
        for tick in range(300):
            before=m.screen();reads=len(read_jobs);counts[0]=0
            m.idle()
            rows={i//184 for i,(a,b) in enumerate(zip(before,m.screen())) if a!=b}
            assert len(rows)<=16,('Too many painted rows',len(rows))
            assert len(read_jobs)-reads<=1
            measured.append({'tick':tick,'approx_instructions':counts[0],'painted_rows':len(rows),
                             'native_reads':len(read_jobs)-reads})
            if m.word(base+cs['dirty_row'])==240 and not m.call(base+cs['catalog_busy']):break
        else:raise AssertionError('Empty card catalogue did not complete')
        assert read_jobs and raw_stacks,{'read_jobs':read_jobs,'raw_stacks':raw_stacks,
            'flags':hex(m.word(0x17ef8d0)),'visible':m.word(base+cs['visible']),
            'phase':m.word(base+cs['s']+44),'ticks':measured,
            'job':bytes(m.cpu.mem_read(m.state()+44,16)).hex()}
        assert all(sp==0x17ff320 for sp in raw_stacks),[hex(sp) for sp in raw_stacks]
        lists=base+cs['lists']
        assert m.word(lists+448)==0 and m.word(lists+460+448)==0,'Empty category contains files'
        # Once the catalogue is done, no frame regeneration, card read or screen
        # traffic may occur. These ticks are not a physical 90-second test.
        screen=m.screen();reads=len(read_jobs);steady=[]
        for _ in range(600):
            counts[0]=0;m.idle();steady.append(counts[0]);assert m.screen()==screen
        assert len(read_jobs)==reads
        assert max(steady)<1500,('Idle work did not become bounded',max(steady))
        # Input remains consumed from the idle state; paint yields between each
        # small slice. Exercise all categories and a single DISPLAY close.
        event(3)
        for _ in range(15):m.idle()
        assert m.word(base+cs['category'])==1
        event(3)
        for _ in range(15):m.idle()
        assert m.word(base+cs['category'])==2
        assert event(5)==1 and m.word(base+cs['visible'])==0
        m.idle();assert m.screen()==m.base_screen
        m.cpu.hook_del(hook)
        assert sha256(m.disk).hexdigest()==m.disk_hash
        assert not card.board.card.rejected_writes
        write_json(out,{'status':'passed','firmware_sha256':sha256(firmware.read_bytes()).hexdigest(),
            'core_sha256':sha256(core).hexdigest(),'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'scope':__doc__,'opening_approx_instructions':opening,'catalogue_ticks':measured,
            'max_render_rows_per_idle':max(x['painted_rows'] for x in measured),
            'max_idle_approx_instructions':max(steady),'steady_idle_ticks':len(steady),
            'native_sector_worker_reads':card.reads,'raw_wrapper_entry_stack':[hex(x) for x in raw_stacks],
            'all_core_and_bridge_callback_frames_unwound_before_raw_read':True,
            'native_sector_worker_summary':card.summary(),'single_DISPLAY_exit':True,'card_unchanged':True})
        print('PASS bounded GUI and queued read; isolated stock NAND/ECC worker')
    finally:
        m.runner.close()
        if card:card.close()


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('build','core-build','firmware','out'):p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:child(a.build.resolve(),a.core_build.resolve(),a.firmware.resolve(),a.out.resolve())
    else:
        a.out.mkdir(parents=True,exist_ok=False);report={'status':'running'}
        try:
            run_process([sys.executable,'-B',Path(__file__).resolve(),'--child','--build',a.build.resolve(),
                '--core-build',a.core_build.resolve(),'--firmware',a.firmware.resolve(),
                '--out',a.out.resolve()/'checks.json'],a.out,'responsive',report,timeout=90)
            report['status']='passed';print('PASS',a.out/'report.json')
        finally:write_json(a.out/'report.json',report)
