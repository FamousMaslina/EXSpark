"""Continue the native selected-image caller to its stock JPEG launch boundary."""
from hashlib import sha256
import argparse
import json
from pathlib import Path
from verify_native import Machine,NativeBlocks,SENTINEL,r
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--build',type=Path,required=True);p.add_argument('--candidate',type=Path,required=True)
p.add_argument('--out',type=Path,required=True);a=p.parse_args()
m=Machine(a.build,a.candidate,'clean',(a.build/'CORE.BIN').read_bytes())
try:
    assert m.view()==0x24 and not m.state() and not m.reads
    m.word(0x17e1ff0,0);m.word(0x17e44d0,0);m.word(0x17ee138,0x17b0000)
    m.cpu.mem_write(0x17b0000,b'P7100009JPG\0')
    m.runner.close();m.runner=NativeBlocks(m.cpu,(0x68f14,0x6f390,0x9f8c0),SENTINEL)
    entry=0x96460;events=[]
    for _ in range(8):
        hit=m.runner.run(entry,timeout_us=1_000_000);events.append(hex(hit))
        if hit==0x9f8c0:break
        assert hit in (0x68f14,0x6f390)
        entry=m.cpu.reg_read(r.UC_SPARC_REG_O7)+8;m.cpu.reg_write(r.UC_SPARC_REG_O0,0)
    else:raise AssertionError('JPEG launch not reached')
    assert bytes(m.cpu.mem_read(0x17ee11c,12))==b'P7100009JPG\0'
    assert not m.state() and not m.reads
    a.out.write_text(json.dumps({'status':'passed','events':events,'firmware_sha256':sha256(a.candidate.read_bytes()).hexdigest(),'core_sha256':sha256((a.build/'CORE.BIN').read_bytes()).hexdigest(),
        'stock_name_restored':True,'loader_did_not_run_before_JPEG_launch':True,
        'scope':'Native unchanged caller, rejection branches and name copy. Stock display setup substituted; stops before ASIC JPEG launch. No camera rendering claim.'},indent=2)+'\n')
    print('PASS native deferred-load/JPEG continuation',a.out)
finally:m.runner.close()
