"""Native foreground receive, dispatch and completion regression.

Full V3.3 NativeBlocks executes the original receiver and foreground branches.
MCU interrupt masking, ready packet bytes, outgoing MCU services and delay are
explicit fixtures. This does not emulate MCU firmware, timers or physical keys.
The preserved V1.4.1 negative control must reproduce the missing completion.
"""
import argparse
from hashlib import sha256
from pathlib import Path
import sys

from verify_native import Machine,NativeBlocks,SENTINEL,r
from verify_gui import catalogue,loaded,get_lists,finish_scan
from exs_cli import run_process,write_json

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
FRAME=0x17ff3c0
MESSAGE=FRAME-16


def prepare(build,firmware,core_build,one_file=True):
    m=Machine(build,firmware,'input-completion',(build/'CORE.BIN').read_bytes())
    if one_file:
        catalogue(m,1,0)
        # Replace generated SCRIPT00.LUA with the reported short name.
        disk=m.disk
        at=disk.find(b'UG000000TXT')
        assert at>=0 and at%32==0
        disk[at:at+11]=b'HELLO   LUA'
        m.disk_hash=sha256(disk).hexdigest()
    # This regression also loads the preserved V0.2.1 negative control.
    # Its historical version label is deliberately different from V0.2.2's
    # independent framebuffer oracle in verify_gui.py.
    assert m.view()==0x24 and not m.state()
    for _ in range(32):
        m.idle()
        if m.word(0x17ef8d0)&8:break
    else:raise AssertionError('Core did not load')
    cs={p[2]:int(p[0],16) for line in (core_build/'core.symbols.txt').read_text().splitlines()
        if len(p:=line.split())==3}
    def paint():
        for _ in range(16):
            if m.word(m.state()+888+cs['dirty_row'])==240:return
            m.idle()
        raise AssertionError('Painting exceeded sixteen bounded callbacks')
    m.paint=paint
    previous=m.runner.addresses
    m.runner.close()
    boundaries=tuple(x for x in previous if x!=0x29368)
    m.runner=NativeBlocks(m.cpu,(*boundaries,0x2c5e8,0x2c598,
        0x2bfc4,0x2a51c,0x9ad00),SENTINEL)
    m.extra_services={a:lambda _args:0 for a in (0x2c5e8,0x2c598,0x2bfc4,0x2a51c,0x8e62c)}
    m.word(0x17ef3ac,0x4567);m.word(0x17ef324,0x89)
    m.word(0x17efc40,0x12);m.word(0x17e3100,1)
    return m


def packet(m,key,group=14,timeout=False):
    # Ready packet state documented by the stock 0x29368 receiver. Exercise
    # its actual copying, ready clear and return value; never stub that return.
    for at,v in ((0x17f0718,1),(0x17f071a,0),(0x17f071c,0),
                 (0x17f0716,0),(0x17f0722,int(timeout)),(0x17e1cf6,1)):
        m.cpu.mem_write(at,v.to_bytes(2,'big'))
    m.cpu.mem_write(0x17e1cf8,bytes(((group<<4)|key,)))
    m.cpu.mem_write(MESSAGE,b'\xa5'*16)
    m.cpu.reg_write(r.UC_SPARC_REG_FP,FRAME)
    start=len(m.events)
    m.call(0x9adf8,stop=0x9ad00)
    events=m.events[start:]
    if not timeout:
        assert bytes(m.cpu.mem_read(MESSAGE,4))==bytes((0,0,group,key)),'Input packet changed'
    assert bytes(m.cpu.mem_read(0x17f0718,2))==b'\0\0','Native receiver did not clear ready'
    return events


def check_completion(events,completed=True,control=True,modes=(1,0)):
    outgoing=[e for e in events if e['entry'] in ('0x2bfc4','0x2a51c')]
    if not completed:
        assert not outgoing,events
    else:
        controls=[e for e in outgoing if e['entry']=='0x2bfc4']
        assert len(controls)==int(control),outgoing
        if control:assert controls[0]['args'][:2]==[0x92894567,2],controls
        assert tuple(e['args'][0] for e in outgoing if e['entry']=='0x2a51c')==modes,outgoing
    return outgoing


def child(build,core_build,firmware,out):
    cs={p[2]:int(p[0],16) for line in (core_build/'core.symbols.txt').read_text().splitlines()
        if len(p:=line.split())==3}
    results=[]
    # Negative control uses the exact preserved failed binary, same core and
    # same native receiver/foreground fixture. Success here means reproducing
    # the defect, never calling that previous firmware a passing build.
    old_build=LOADER/'fw-v1.4.1/build/final'
    old_fw=LOADER/'fw-v1.4.1/candidates/final/candidate.bin'
    m=prepare(old_build,old_fw,core_build)
    try:
        events=packet(m,1)
        assert m.word(m.state()+888+cs['visible'])==2
        check_completion(events,False)
        results.append({'case':'preserved_V1.4.1_MENU_negative_control',
            'firmware_sha256':sha256(old_fw.read_bytes()).hexdigest(),
            'GUI_opened':True,'completion_skipped_reproduced':True,'events':events})
    finally:m.runner.close()
    m=prepare(build,firmware,core_build)
    try:
        base=m.state()+888
        events=packet(m,1);outgoing=check_completion(events)
        assert m.word(base+cs['visible'])==2 and not m.button_forward
        values,_=finish_scan(m,core_build)
        assert values[0][0]==['HELLO.LUA'] and not values[1][0],values
        # All follow-up buttons traverse the real patched foreground call,
        # not direct callbacks. Compare choices/category/visibility afterward.
        for label,key,category,visible,enabled in [
            ('toggle HELLO',1,0,2,{0}),('FEATURES',3,1,2,{0}),
            ('SCRIPTS',4,0,2,{0}),('toggle HELLO off',1,0,2,set()),
            ('EXIT',4,2,2,set()),('EXIT MENU close',1,2,0,set())]:
            events=packet(m,key);check_completion(events)
            assert m.word(base+cs['category'])==category
            assert m.word(base+cs['visible'])==visible
            assert get_lists(m,core_build)[0][1]==enabled
            results.append({'case':label,'native_receive_dispatch_completion':True,'events':events})
        assert not m.button_forward
        m.idle()
        m.key(10);m.key(15)
        check_completion(packet(m,1));check_completion(packet(m,5))
        assert m.word(base+cs['visible'])==0 and not m.button_forward
        # Hidden MENU, unknown class-E keys and unsupported/update mode retain
        # the stock handler. The receiver still reports true packet status.
        check_completion(packet(m,1));assert m.button_forward==[1]
        check_completion(packet(m,2));assert m.button_forward==[1,2]
        m.word(0x17dd84c,15);m.word(0x17ef8d0,0xdeadbee8)
        check_completion(packet(m,1));assert m.button_forward==[1,2,1]
        check_completion(packet(m,1,timeout=True),False)
        results.append({'case':'hidden_unknown_update_mode_and_real_timeout',
            'stock_forwarded':[1,2,1],'poisoned_resident_pointer_untouched':True})
    finally:m.runner.close()
    # Branch variants in the unchanged completion path, independent of GUI.
    for value,override,control,modes in [(1,0,False,(4,)),(2,0,False,(7,)),(1,1,True,(1,0))]:
        m=prepare(build,firmware,core_build,False)
        try:
            m.cpu.mem_write(0x17f07d9,bytes((value,)))
            m.cpu.mem_write(0x17f0868,bytes((override,)))
            events=packet(m,1);check_completion(events,control=control,modes=modes)
            results.append({'case':f'completion branch {value}/{override}','events':events})
        finally:m.runner.close()
    write_json(out,{'status':'passed','firmware_sha256':sha256(firmware.read_bytes()).hexdigest(),
        'core_sha256':sha256((build/'CORE.BIN').read_bytes()).hexdigest(),
        'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
        'native_receiver':True,'old_binary_negative_control':True,'cases':results,'scope':__doc__})
    print('PASS native receiver, foreground completion, old-binary negative control and forwarding')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('build','core-build','firmware','out'):p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:child(a.build.resolve(),a.core_build.resolve(),a.firmware.resolve(),a.out.resolve())
    else:
        a.out.mkdir(parents=True,exist_ok=False);report={'status':'running'}
        try:
            run_process([sys.executable,'-B',Path(__file__).resolve(),'--child',
                '--build',a.build.resolve(),'--core-build',a.core_build.resolve(),
                '--firmware',a.firmware.resolve(),'--out',a.out.resolve()/'checks.json'],
                a.out,'input',report,timeout=90)
            report['status']='passed';print('PASS',a.out/'report.json')
        finally:write_json(a.out/'report.json',report)
