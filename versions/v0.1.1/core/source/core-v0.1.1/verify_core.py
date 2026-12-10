"""Run Core 0.1.1 through the exact released V1 loader and native SPARC code.

Host file/NAND/MCU/display/cache fixtures are inherited and explicitly retained.
Inspect intermediate callbacks and guest framebuffer writes, not just the final
image after a whole idle cycle. Physical UP autorepeat remains a camera check.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
ROOT=LOADER.parent
sys.path.insert(0,str(LOADER))
from verify_native import Machine
import verify_native as original_checks
from exs_cli import run_process,write_json
from make_panel import panel,FIRST_ROW,ROWS,FIRST_WORD,WORDS,png
BASELINE=LOADER/'releases/C2-EXSPARK-LOADER-V1'
FIRMWARE=BASELINE/'Firmware/firmware.bin'
V1_BUILD=BASELINE/'build'


def reference(base):
    out=bytearray(base);words=panel()
    for row in range(ROWS):
        for col in range(WORDS):
            at=(row+FIRST_ROW)*184+(col+FIRST_WORD)*2
            old=int.from_bytes(base[at:at+2],'big')
            struct.pack_into('>H',out,at,words[row*WORDS+col]|(old&0x8000))
    return bytes(out)


def frame_writes(machine,start):
    return [(at,n) for at,n in machine.writes[start:] if 0x1000000<=at<0x100ac80]


def child(build,out):
    core=(build/'CORE.BIN').read_bytes()
    assert sha256(FIRMWARE.read_bytes()).hexdigest()=='ffaf10770b2a4f6d784de3ab6b42c3acf1c50dda22c717f158f7f1155c063974'
    cases=[]
    for path in ('initial','step','mode'):
        m=Machine(V1_BUILD,FIRMWARE,'clean',core)
        try:
            assert m.view(path)==0x24 and not m.state() and not m.reads
            # First tick discovers; later ticks read one core sector apiece.
            per_tick=[]
            for _ in range(30):
                previous=len(m.reads);m.idle();per_tick.append(len(m.reads)-previous)
                if m.word(0x17ef8d0)&8:break
            else:raise AssertionError('Core did not load')
            state=m.state();assert state
            assert all(n<=1 for n in per_tick[1:]),per_tick
            base=m.base_screen;painted=reference(base)
            code_at=state+808+80
            native_image=bytes(m.cpu.mem_read(code_at,int.from_bytes(core[48:52],'big')))
            assert m.screen()==painted,'Rendered panel differs from independent pixels'
            # The regression: inspect every preparation callback before the
            # next idle. V0.1 uncovered the plane here.
            before=len(m.writes)
            for _ in range(12):
                m.call(m.syms['c2_core'],(7,))
                assert m.screen()==painted,'PREPARE uncovered panel'
                m.call(m.syms['c2_display'])
                assert m.screen()==painted,'Display callback uncovered panel'
                m.call(m.syms['c2_receive'],(0x17c0000,))
                assert m.screen()==painted,'Receiver callback uncovered panel'
                m.idle();assert m.screen()==painted
            assert not frame_writes(m,before),'Unchanged idle/prepare wrote the framebuffer'
            # Match the camera failure: distinct bridge UP notifications with
            # no intervening EXS_RELEASE. No assumption of an invented release.
            taps=[]
            for i in range(8):
                m.key(10);m.idle()
                expected=base if i%2==0 else painted
                assert m.screen()==expected,'Subsequent UP was latched out'
                taps.append('hidden' if i%2==0 else 'visible')
            assert not m.forward,'UP leaked into stock zoom dispatcher'
            # Optional release consumption is limited to a matching UP; an
            # unrelated stock gesture end must still be forwarded.
            m.key(0);assert not m.forward
            m.key(0);assert m.forward==[0]
            # Unrelated key leaves the menu and forwards normally.
            m.key(3);assert m.screen()==base and m.forward[-1]==3
            m.key(10);assert m.screen()==painted
            # Simulate a stock update of one 3-bit slot in a shared halfword.
            # Other slots are still our overlay and must not enter the underlay.
            changed=bytearray(base)
            offset=(FIRST_ROW+10)*184+(FIRST_WORD+12)*2
            old=int.from_bytes(changed[offset:offset+2],'big')
            value=int.from_bytes(m.screen()[offset:offset+2],'big')
            shift=6;shade=2
            assert (value>>shift)&7!=shade
            current=(value&~(7<<shift))|(shade<<shift)
            m.cpu.mem_write(0x1000000+offset,current.to_bytes(2,'big'))
            struct.pack_into('>H',changed,offset,(old&~(7<<shift))|(shade<<shift))
            m.idle();assert m.screen()==reference(changed)
            m.key(10);assert m.screen()==bytes(changed),'Hide lost stock partial-word update'
            # Different current high bit is preserved even while menu owns
            # low 15 bits. Leave never changes bytes outside the panel.
            m.key(10)
            high_at=(FIRST_ROW+11)*184+(FIRST_WORD+20)*2
            m.cpu.mem_write(0x1000000+high_at,bytes([m.screen()[high_at]^0x80,m.screen()[high_at+1]]))
            changed[high_at]^=0x80
            m.idle();m.key(10);assert m.screen()==bytes(changed)
            # A complete underlying redraw with low-three-bit shade 2 differs
            # from our shades 1/7, making every new pixel observable.
            m.key(10)
            for row in range(ROWS):
                at=(FIRST_ROW+row)*184+FIRST_WORD*2
                m.cpu.mem_write(0x1000000+at,b'\x24\x92'*WORDS)
                changed[at:at+WORDS*2]=b'\x24\x92'*WORDS
            m.idle();assert m.screen()==reference(changed)
            m.key(10);assert m.screen()==bytes(changed),'Complete stock repaint was lost'
            # Hidden idle remains hidden and does not write the display.
            before=len(m.writes)
            for _ in range(6):m.idle()
            assert not frame_writes(m,before) and m.screen()==bytes(changed)
            # The marked photo opens the same allocation without more card I/O.
            count=len(m.reads);m.view(path);m.idle()
            assert m.state()==state and len(m.reads)==count and m.screen()==reference(changed)
            # Core memory remains independent of a following stock allocation.
            allocation=808+max(len(core),80+int.from_bytes(core[52:56],'big'))
            p=m.call(0xd8ab4,(128,))
            assert p and (p+128<=state or p>=state+allocation)
            m.call(0xd8ad8,(p,))
            assert bytes(m.cpu.mem_read(code_at,len(native_image)))==native_image,'Core modified code/RO data'
            assert sha256(m.disk).hexdigest()==m.disk_hash
            if path=='initial':
                (out.parent/'panel.bin').write_bytes(painted);png(out.parent/'panel-preview.png',painted)
            cases.append({'path':path,'status':'passed','core_address':hex(state),
                'first_and_subsequent_idle_reads':per_tick,'UP_without_release':taps,
                'idle_prepare_framebuffer_writes':0,'stock_partial_word_and_full_repaint_preserved':True,
                'repeated_marker_reused_allocation':True,'card_unchanged':True,
                'native_stack_returns_checked':True,'cache_helpers_substituted':m.cache})
        finally:m.runner.close()
    # Retain the old loader's negative matrix with the new file. Its positive
    # hold test assumed releases, so positive callback behavior is tested above
    # using the camera-reported no-release sequence instead.
    extra_fixtures=[]
    for kind in ('fat16-fragmented','fat16-mbr','prior-allocation'):
        m=Machine(V1_BUILD,FIRMWARE,kind,core)
        try:
            prior=m.call(0xd8ab4,(257,)) if kind=='prior-allocation' else 0
            if prior:m.cpu.mem_write(prior,b'Q'*257)
            m.view()
            for _ in range(30):
                m.idle()
                if m.word(0x17ef8d0)&8:break
            else:raise AssertionError(('Fixture did not load',kind))
            assert m.screen()==reference(m.base_screen)
            m.key(10);assert m.screen()==m.base_screen
            m.key(10);assert m.screen()==reference(m.base_screen)
            if prior:assert bytes(m.cpu.mem_read(prior,257))==b'Q'*257
            assert sha256(m.disk).hexdigest()==m.disk_hash
            extra_fixtures.append({'case':kind,'status':'passed','core_address':hex(m.state())})
        finally:m.runner.close()
    old_machine=original_checks.Machine
    negatives=[]
    original_checks.Machine=lambda _build,candidate,case,blob: old_machine(V1_BUILD,candidate,case,blob)
    try:
        for case in original_checks.CASES:
            if case in ('clean','busy','fat16-fragmented','fat16-mbr','prior-allocation'):continue
            negatives.append(original_checks.execute(build,FIRMWARE,case))
    finally:original_checks.Machine=old_machine
    result={'status':'passed','core_sha256':sha256(core).hexdigest(),
        'firmware_sha256':sha256(FIRMWARE.read_bytes()).hexdigest(),
        'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
        'cases':cases,'extra_fixtures':extra_fixtures,'loader_negative_cases':negatives,
        'execution':'Unchanged Full V3.3 NativeBlocks, no instruction hooks/counting',
        'scope':__doc__,
        'remaining_limits':[
            'One UP event is one toggle; physical hold autorepeat is not identified by V1 ABI.',
            'Identical-to-overlay stock pixel writes cannot be inferred by a core-only compositor.',
            'Physical refresh, quick-view timing and continued playback need camera observation.']}
    write_json(out,result);print('PASS core 0.1.1 on exact V1 bridge: 3 playback paths')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--build',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True);p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:child(a.build.resolve(),a.out.resolve())
    else:
        a.out.mkdir(parents=True,exist_ok=False)
        report={'status':'running','core_sha256':sha256((a.build/'CORE.BIN').read_bytes()).hexdigest()}
        try:
            run_process([sys.executable,'-B',Path(__file__).resolve(),'--child','--build',a.build.resolve(),
                '--out',a.out.resolve()/'checks.json'],a.out,'core',report,timeout=60)
            report['status']='passed';print('PASS',a.out/'report.json')
        finally:write_json(a.out/'report.json',report)
