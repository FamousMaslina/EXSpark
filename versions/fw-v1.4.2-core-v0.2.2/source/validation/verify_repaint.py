"""Execute the actual stock OSD repaint reached from the native GUI exit.

Stock 0x6f390 and metadata open/close/parser run; glyph/MMIO helpers are explicit
boundaries. This verifies the repaint call path, not physical OSD restoration.
"""
import argparse
from hashlib import sha256
from pathlib import Path
import sys
from verify_native import Machine,NativeBlocks,SENTINEL
from verify_gui import send,loaded
from exs_cli import run_process,write_json


def child(build,candidate,out):
    m=Machine(build,candidate,'stock-repaint',(build/'CORE.BIN').read_bytes())
    try:
        loaded(m,'initial');send(m,1)
        m.word(0x17e1ff0,0);m.word(0x17e44d0,0)
        # Clear/OSD setup and glyph emission are scoped substitutes. Keep the
        # complete stock repaint and metadata parser native in this run.
        helpers=(0x6cdd0,0x6a830,0x6e998,0x11f94,0x6a854,0x8d4e8)
        old=m.runner.addresses;m.runner.close()
        m.runner=NativeBlocks(m.cpu,(*[x for x in old if x!=0x6f390],*helpers),SENTINEL)
        m.extra_services={address:lambda _args:0 for address in helpers}
        start=len(m.events);assert send(m,5)==1
        events=m.events[start:]
        assert any(e['entry']=='0x24a70' for e in events),'Stock repaint skipped metadata open'
        assert any(e['entry']=='0x26a70' for e in events),'Stock repaint did not close the file'
        assert sum(e['entry']=='0x11f94' for e in events)>=9,'Stock OSD erase resources not emitted'
        assert not m.opened
        assert not any(e['entry']=='0x1d65c' for e in events),'GUI exit unexpectedly read catalogue sectors'
        write_json(out,{'status':'passed','candidate_sha256':sha256(candidate.read_bytes()).hexdigest(),
            'core_sha256':sha256((build/'CORE.BIN').read_bytes()).hexdigest(),
            'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'stock_repaint_entry':'0x6f390','events':events,
            'native_metadata_open_close_and_parser':True,'native_GUI_exit_and_stack_return':True,
            'substituted_helpers':[hex(x) for x in helpers],'scope':__doc__})
        print('PASS native GUI exit to original stock metadata/OSD repaint')
    finally:m.runner.close()


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('build','candidate','out'):p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:child(a.build.resolve(),a.candidate.resolve(),a.out.resolve())
    else:
        a.out.mkdir(parents=True,exist_ok=False);report={'status':'running'}
        try:
            run_process([sys.executable,'-B',Path(__file__).resolve(),'--child','--build',a.build.resolve(),
                '--candidate',a.candidate.resolve(),'--out',a.out.resolve()/'checks.json'],a.out,'repaint',report,timeout=45)
            report['status']='passed';print('PASS',a.out/'report.json')
        finally:write_json(a.out/'report.json',report)
