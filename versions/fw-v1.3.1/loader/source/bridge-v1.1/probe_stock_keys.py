"""Execute original stock playback key branches; stop before hardware UI work."""
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[1]/'exsharness-full'))
from c2re.firmware import load_firmware
from c2re.sparc import NativeBlocks,new_cpu
from unicorn import UC_PROT_READ,UC_PROT_EXEC,sparc_const as r


def main():
    fw=load_firmware('global');results=[]
    for key,initial,expected,stop in ((10,0,1,0x200000),(11,0,1,0x200000),
        (15,1,0,0x200000),(15,0,0,0x200000),(0,1,0,0xa2544),(0,0,0,0x200000)):
        c=new_cpu();c.mem_map(0,0x100000);c.mem_write(0x10000,fw.payload)
        c.mem_protect(0,0x100000,UC_PROT_READ|UC_PROT_EXEC)
        c.mem_map(0x1000000,0x800000);c.mem_map(0x200000,0x1000)
        c.mem_write(0x200000,bytes.fromhex('0100000001000000'))
        c.mem_write(0x17dd84c,struct.pack('>I',1))
        c.mem_write(0x17f081b,bytes((initial,)))
        c.reg_write(r.UC_SPARC_REG_SP,0x17ff320)
        c.reg_write(r.UC_SPARC_REG_O7,0x200000-8);c.reg_write(r.UC_SPARC_REG_O0,key)
        runner=NativeBlocks(c,(0xa2544,),0x200000)
        try:
            hit=runner.run(0xa6878,timeout_us=1_000_000)
            value=c.mem_read(0x17f081b,1)[0]
            assert hit==stop and value==expected,(key,hex(hit),value)
            results.append({'key':key,'initial_17f081b':initial,'final_17f081b':value,
                            'stop':hex(hit),'returned':hit==0x200000})
        finally:runner.close()
    out=HERE/'evidence/stock-key-probe.json'
    with out.open('x',encoding='utf-8') as f:
        json.dump({'status':'passed','stock':fw.identity(),'entry':'0xa6878',
            'probe_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),'cases':results,
            'execution':'Full V3.3 NativeBlocks, no instruction hooks/counting or helper substitutions',
            'fixture':'Zero RAM except playback state 1 and stated gesture flag; image-present word is zero.',
            'scope':'Original key dispatch sets flag on A/B, clears it on F/0. For active 0, stops before stock UI helper a2544. Physical event delivery is not measured.'},f,indent=2)
        f.write('\n')
    print('PASS original stock playback key branches:',out)


if __name__=='__main__':main()
