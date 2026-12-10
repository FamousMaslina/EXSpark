"""Native UP routing regression; exact frozen v0.1.1 core on both bridges.

MCU messages are supplied explicitly. This proves routing/composition for those
messages, not the physical camera's press/repeat delivery or scanout timing.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
sys.path.insert(0,str(LOADER/'core-v0.1.1'))
from make_panel import panel,FIRST_ROW,ROWS,FIRST_WORD,WORDS,png
from verify_native import Machine,NativeBlocks,SENTINEL,r
from exs_cli import run_process,write_json


def reference(base):
    out=bytearray(base);words=panel()
    for row in range(ROWS):
        for col in range(WORDS):
            at=(row+FIRST_ROW)*184+(col+FIRST_WORD)*2
            old=int.from_bytes(base[at:at+2],'big')
            struct.pack_into('>H',out,at,words[row*WORDS+col]|(old&0x8000))
    return bytes(out)


def load(m,path='initial'):
    assert m.view(path)==0x24 and not m.state() and not m.reads
    reads=[]
    for _ in range(30):
        before=len(m.reads);m.idle();reads.append(len(m.reads)-before)
        if m.word(0x17ef8d0)&8:break
    else:raise AssertionError('Core did not load')
    assert all(n<=1 for n in reads[1:])
    assert m.screen()==reference(m.base_screen)
    return reads


def visible(m):
    return m.screen()!=m.base_screen


def child(build,firmware,out):
    core=(build/'CORE.BIN').read_bytes()
    assert sha256(core).hexdigest()=='eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29'
    v1=LOADER/'releases/C2-EXSPARK-LOADER-V1'
    old=Machine(v1/'build',v1/'Firmware/firmware.bin','regression-old',core)
    try:
        load(old)
        old_trace=[{'event':'automatic open','visible':visible(old)}]
        for key in (10,15,10,15,10,10,15):
            old.key(key);old.idle()
            old_trace.append({'event':key,'visible':visible(old),'stock_forwarded':list(old.forward)})
        assert [x['visible'] for x in old_trace]==[True,False,False,True,False,True,False,False]
        assert 15 in old.forward
    finally:old.runner.close()
    cases=[]
    for path in ('initial','step','mode'):
        m=Machine(build,firmware,'up-'+path,core)
        try:
            per_tick=load(m,path);state=m.state();base=m.base_screen;painted=reference(base)
            # Execute the actual main-loop class-7 branch and patched CALL,
            # using its decoded message slot in an explicit caller frame.
            boundaries=m.runner.addresses
            m.runner.close();m.runner=NativeBlocks(m.cpu,(*boundaries,0x9b36c),SENTINEL)
            m.cpu.reg_write(r.UC_SPARC_REG_FP,0x17ff3c0)
            for key,expected in ((10,base),(15,base),(10,painted),(15,painted)):
                m.cpu.mem_write(0x17ff3b2,bytes((7,key)))
                m.call(0x9b350,stop=0x9b36c)
                assert m.screen()==expected,'Main class-7 hook routing differs'
            m.runner.close();m.runner=NativeBlocks(m.cpu,boundaries,SENTINEL)
            # Existing struct layout and one-word state ownership remain exact.
            assert m.word(state+212)==0  # Old reserved word, now up_down.
            m.cpu.mem_write(0x17ef8d4,b'READ')  # Adjacent stock DPOF reader word.
            code_at=state+888
            native_code=bytes(m.cpu.mem_read(code_at,int.from_bytes(core[48:52],'big')))
            start=len(m.writes)
            for _ in range(10):
                m.call(m.syms['c2_core'],(7,));assert m.screen()==painted
                m.call(m.syms['c2_display']);assert m.screen()==painted
                m.call(m.syms['c2_receive'],(0x17c0000,));assert m.screen()==painted
                m.idle();assert m.screen()==painted
            assert not [(a,n) for a,n in m.writes[start:] if 0x1000000<=a<0x100ac80]
            taps=[]
            for i in range(10):
                expected=base if i%2==0 else painted
                m.key(10);assert m.screen()==expected
                assert m.word(state+212)==1
                # Held UP may emit many identical notifications: only one edge.
                for _ in range(12):m.key(10);m.idle();assert m.screen()==expected
                m.key(15);m.idle();assert m.screen()==expected
                assert m.word(state+212)==0
                m.key(15);assert m.screen()==expected  # Duplicate end is harmless.
                taps.append('hidden' if i%2==0 else 'visible')
            assert not m.forward,'UP leaked into stock zoom/menu handler'
            # DOWN/wide B/0 is not an UP release and remains stock-owned.
            m.key(11);m.key(0)
            assert m.forward==[11,0] and m.screen()==base
            m.key(10);m.key(15);assert m.screen()==painted
            # A release during temporary stock work must still rearm UP.
            m.key(10);assert m.screen()==base
            m.word(0x17ee180,0);m.key(15)
            assert m.word(state+212)==0 and m.forward==[11,0]
            m.word(0x17ee180,0xffffffff);m.key(10);m.key(15)
            assert m.screen()==painted
            # Leaving playback while a held gesture finishes cannot latch it.
            m.key(10);m.word(0x17dd84c,0x0f);m.key(15)
            assert m.word(state+212)==0
            m.key(10);m.key(15);assert m.forward[-2:]==[10,15]
            m.word(0x17dd84c,1);m.key(10);m.key(15);assert m.screen()==painted
            # Ordinary navigation hides, is forwarded, and allows a later UP.
            m.key(3);assert m.screen()==base and m.forward[-1]==3
            m.key(10);m.key(15);assert m.screen()==painted
            # A partial stock redraw preserves the independent 3-bit slot.
            changed=bytearray(base);offset=(FIRST_ROW+10)*184+(FIRST_WORD+12)*2
            old_word=int.from_bytes(changed[offset:offset+2],'big')
            current=int.from_bytes(m.screen()[offset:offset+2],'big')
            assert (current>>6)&7!=2
            m.cpu.mem_write(0x1000000+offset,((current&~(7<<6))|(2<<6)).to_bytes(2,'big'))
            struct.pack_into('>H',changed,offset,(old_word&~(7<<6))|(2<<6))
            m.idle();assert m.screen()==reference(changed)
            m.key(10);m.key(15);assert m.screen()==bytes(changed)
            count=len(m.reads);m.view(path);m.idle()
            assert m.state()==state and len(m.reads)==count and m.screen()==reference(changed)
            assert bytes(m.cpu.mem_read(code_at,len(native_code)))==native_code
            assert bytes(m.cpu.mem_read(0x17ef8d4,4))==b'READ'
            assert sha256(m.disk).hexdigest()==m.disk_hash
            if path=='initial':png(out.parent/'panel-preview.png',painted)
            cases.append({'path':path,'status':'passed','per_tick_reads':per_tick,
                'ten_taps':taps,'repeat_notifications_per_hold':12,
                'release_did_not_hide':True,'release_during_busy_and_mode_exit':True,
                'native_main_class7_CALL_and_return':True,
                'DOWN_and_navigation_forwarded':True,'idle_prepare_framebuffer_writes':0,
                'stock_partial_redraw_preserved':True,'core_RO_unchanged':True,
                'adjacent_DPOF_reader_word_unchanged':True,'resident_core_reused':True})
        finally:m.runner.close()
    write_json(out,{'status':'passed','candidate_sha256':sha256(firmware.read_bytes()).hexdigest(),
        'core_sha256':sha256(core).hexdigest(),'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
        'old_bridge_regression_reproduced':old_trace,'new_bridge':cases,'scope':__doc__,
        'limits':['Physical key event sequence and quick-view delivery require a camera test.',
                  'Identical-to-overlay stock pixel writes remain unobservable; compositor is unchanged.']})
    print('PASS native old-bridge regression and new UP gestures on three playback paths')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--build',type=Path,required=True);p.add_argument('--candidate',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True);p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:child(a.build.resolve(),a.candidate.resolve(),a.out.resolve())
    else:
        a.out.mkdir(parents=True,exist_ok=False)
        report={'status':'running'}
        try:
            run_process([sys.executable,'-B',Path(__file__).resolve(),'--child','--build',a.build.resolve(),
                '--candidate',a.candidate.resolve(),'--out',a.out.resolve()/'checks.json'],
                a.out,'input',report,timeout=90)
            report['status']='passed';print('PASS',a.out/'report.json')
        finally:write_json(a.out/'report.json',report)
