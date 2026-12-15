"""Native bridge/core integration; explicit file/NAND/cache/display fixtures.

No instruction counting or instruction hooks. Original JPEG parser, application
open/close, raw sector wrappers and allocator execute. ASIC JPEG decode, MCU key
delivery, NAND dispatch and cache ASIs are not modeled by these tests.
"""
import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import struct
import sys
import time
import zlib

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'exsharness-full'))
from c2re.firmware import load_firmware,read_update
from c2re.sparc import NativeBlocks,new_cpu
from exs_cli import run_process,write_json
from unicorn import UC_PROT_READ,UC_PROT_EXEC,UC_HOOK_MEM_WRITE,sparc_const as r
from candidate import symbols
from trigger import insert
SENTINEL=0x200000


def fix_header(core):
    p=bytearray(core)
    struct.pack_into('>I',p,68,zlib.crc32(p[80:]))
    struct.pack_into('>I',p,72,zlib.crc32(p[:72]))
    return bytes(p)


def disk_fixture(core,case):
    bits=16 if case in ('fat16-fragmented','fat16-mbr') else 12
    base=32 if case=='fat16-mbr' else 0
    total,spc,spf=(64000,1,250) if bits==16 else (65536,32,8)
    root=base+1+spf*2;data=root+16
    disk=bytearray((base+total)*512)
    disk[base*512]=0xeb
    struct.pack_into('<HBHBHHBHHHII',disk,base*512+11,512,spc,1,2,256,0,0xf8,spf,32,2,base,total)
    disk[base*512+510:base*512+512]=b'\x55\xaa'
    if base:
        disk[450]=6;struct.pack_into('<II',disk,454,base,total);disk[510:512]=b'\x55\xaa'
    def fat(c,n,copy=None):
        for i in range(2) if copy is None else (copy,):
            off=(base+1+i*spf)*512
            if bits==12:
                off+=c*3//2;old=int.from_bytes(disk[off:off+2],'little')
                nword=(old&15)|(n<<4) if c&1 else (old&0xf000)|n
            else:off+=c*2;nword=n
            disk[off:off+2]=nword.to_bytes(2,'little')
    end=0xfff if bits==12 else 0xffff
    fat(0,end-7);fat(1,end);fat(5,end);fat(9,end)
    def entry(at,name,cluster,size=0,directory=False):
        disk[at:at+11]=name;disk[at+11]=0x10 if directory else 0x20
        struct.pack_into('<HI',disk,at+26,cluster,size)
    entry(root*512,b'EXSPARK    ',5,directory=True)
    dir1=(data+3*spc)*512;dir2=(data+7*spc)*512
    entry(dir1,b'CORE       ',9,directory=True)
    entry(dir2,b'CORE    BIN',341,len(core))
    ncl=(len(core)+spc*512-1)//(spc*512)
    clusters=[341+i*7 for i in range(ncl)]
    file_lbas=[]
    for i,c in enumerate(clusters):
        fat(c,clusters[i+1] if i+1<ncl else end)
        at=data+(c-2)*spc
        file_lbas.extend(range(at,at+spc))
    for i in range((len(core)+511)//512):
        block=core[i*512:(i+1)*512]
        disk[file_lbas[i]*512:file_lbas[i]*512+len(block)]=block
    if case=='missing':disk[dir2]=0
    if case=='missing-directory':disk[dir1]=0
    if case=='bad-volume':disk[base*512+510]=0
    if case=='fat-conflict':fat(341,0,copy=1)
    if case=='chain-loop':fat(341,341)
    if case=='long-chain':fat(clusters[-1],700);fat(700,end)
    if case=='directory-loop':
        disk[dir1:dir1+spc*512]=b'\xe5'+bytes(511)
        for off in range(dir1,dir1+spc*512,32):disk[off]=0xe5
        fat(5,5)
    return disk,file_lbas


class Machine:
    def __init__(self,build,candidate,case,core):
        self.case=case;self.fw=load_firmware('global');self.syms=symbols(build)
        self.cpu=new_cpu();c=self.cpu
        c.mem_map(0,0x100000);c.mem_write(0x10000,read_update(candidate)[1])
        c.mem_protect(0,0x100000,UC_PROT_READ|UC_PROT_EXEC)
        c.mem_map(0x1000000,0x800000)
        for at in (0xf7f04,0xf7f10):
            dest,src,n=struct.unpack('>III',self.fw.read(at,12));c.mem_write(dest,self.fw.read(src,n))
        c.mem_map(SENTINEL,0x1000);c.mem_write(SENTINEL,bytes.fromhex('01000000')*2)
        c.mem_protect(SENTINEL,0x1000,UC_PROT_EXEC)
        self.disk,self.file_lbas=disk_fixture(core,case)
        self.disk_hash=sha256(self.disk).hexdigest()
        self.photo=insert((ROOT/'P7100009.JPG').read_bytes())[0]
        if case=='ordinary':self.photo=(ROOT/'P7100009.JPG').read_bytes()
        if case=='wrong-marker':self.photo=self.photo.replace(b'EXSLDR1\0',b'EXSLDR2\0')
        if case=='old-dumper-marker':self.photo=self.photo.replace(b'EXSLDR1\0',b'C2DUMP1\0')
        self.opened=False;self.cursor=0;self.events=[];self.reads=[];self.cache=[];self.forward=[]
        self.writes=[];self.started=time.monotonic();self.allocations=[];self.button_forward=[];self.sector_writes=[]
        self.base_screen=bytes((i*37^(i>>8))&255 for i in range(44160))
        c.mem_write(0x1000000,self.base_screen)
        self.word(0x17dd904,184) # Stock blitter stride, never a framebuffer pointer.
        for a,v in ((0x17dd82c,1),(0x17dd7cc,1),(0x17dd97c,1),(0x17dd84c,1),
                    (0x17e1cc0,0x17d0000),(0x17dd9b8,0x1780000),(0x17ee180,0xffffffff),
                    (0x17e1cec,0xffffffff)):
            self.word(a,v)
        c.mem_write(0x178001c,len(self.photo).to_bytes(4,'little'))
        c.mem_write(0x17f078c,b'\x01') # Actual camera capture: playback idle branch is active.
        services=(0x2726c,0x24a70,0x25c40,0x26700,0x26a70,0x1d65c,
                  0x8e314,0x8e62c,0x11e30,0x11e08,0x9c6f8,0x9c338,0xb6f60,0x29368,0xdcf08,0x6f390,
                  0xb6bc8,0x96460,0x98364,0x9b824)
        self.runner=NativeBlocks(c,services,SENTINEL)
        def watch(_c,_access,address,size,_value,_data):self.writes.append((address,size))
        if os.environ.get('EXS_LOADER_TRACE','1')=='1':
            c.hook_add(UC_HOOK_MEM_WRITE,watch,begin=0x1000000,end=0x17fffff)

    def word(self,a,v=None):
        if v is not None:self.cpu.mem_write(a,struct.pack('>I',v))
        return int.from_bytes(self.cpu.mem_read(a,4),'big')

    def state(self):return self.word(0x17ef8d0)&~31

    def screen(self):return bytes(self.cpu.mem_read(0x1000000,44160))

    def call(self,entry,args=(),stop=None):
        c=self.cpu;c.reg_write(r.UC_SPARC_REG_SP,0x17ff320);c.reg_write(r.UC_SPARC_REG_O7,SENTINEL-8)
        for i,v in enumerate(args):c.reg_write(getattr(r,f'UC_SPARC_REG_O{i}'),v)
        for _ in range(1200):
            if time.monotonic()-self.started>35:raise RuntimeError('Case watchdog exceeded')
            try:hit=self.runner.run(entry,timeout_us=0,external_watchdog=True)
            except Exception:
                # The parent runner retains stderr in the requested output
                # directory. Never create diagnostics inside a source tree.
                print(json.dumps({'case':self.case,'events':self.events,'writes':self.writes[-100:],
                    'flags':hex(self.word(0x17ef8d0)),'state':hex(self.state()),'entry':hex(entry)}),file=sys.stderr)
                raise
            if hit in (SENTINEL,stop):
                assert c.reg_read(r.UC_SPARC_REG_SP)==0x17ff320,'Stack not restored'
                return c.reg_read(r.UC_SPARC_REG_O0)
            args=[c.reg_read(getattr(r,f'UC_SPARC_REG_O{i}')) for i in range(4)]
            caller=c.reg_read(r.UC_SPARC_REG_O7);ret=0
            if hit in getattr(self,'extra_services',{}):ret=self.extra_services[hit](args)
            elif hit==0x2726c:c.mem_write(args[1],b'P7100009JPG\0'+bytes(12))
            elif hit==0x24a70:
                assert bytes(c.mem_read(args[0],11))==b'P7100009JPG'
                self.opened=True;self.cursor=0;self.word(0x17e1cc4,0);c.mem_write(0x17f0796,b'\0')
            elif hit==0x25c40:
                assert self.opened and args[1]<=4096 and self.cursor+args[1]<=len(self.photo)
                c.mem_write(args[0],self.photo[self.cursor:self.cursor+args[1]])
                self.cursor+=args[1];self.word(0x17e1cc4,self.cursor)
            elif hit==0x26700:
                assert self.opened and self.cursor+args[0]<=len(self.photo)
                self.cursor+=args[0];self.word(0x17e1cc4,self.cursor)
            elif hit==0x26a70:
                self.opened=False
                if self.case=='late-reject' and 0x48b94<=caller<0x491a0:c.mem_write(0x17e303d,b'\xee')
            elif hit==0x1d65c:
                selector=c.mem_read(0x17e1cb4,1)[0]
                remaining,lba,buffer=struct.unpack('>III',c.mem_read(0x17e1cb8,12))
                assert selector in (0x20,0x30) and remaining==1 and buffer==0x17d0000 and lba<len(self.disk)//512,(hex(selector),remaining,hex(buffer),lba)
                assert not self.opened and self.word(0x17ee180)==0xffffffff,'Card read before JPEG close'
                if selector==0x30:
                    self.disk[lba*512:(lba+1)*512]=bytes(c.mem_read(buffer,512));self.sector_writes.append(lba)
                    self.word(0x17e1cb8,0);self.word(0x17e1cbc,lba+1)
                elif self.case=='read-error' and lba==0 or self.case=='payload-read-error' and lba==self.file_lbas[1]:
                    self.reads.append(lba);ret=3
                else:
                    self.reads.append(lba)
                    block=bytes(self.disk[lba*512:(lba+1)*512])
                    if self.case=='header-change' and lba==self.file_lbas[0] and self.state():
                        p=bytearray(block);struct.pack_into('>I',p,52,20480);struct.pack_into('>I',p,72,zlib.crc32(p[:72]));block=bytes(p)
                    c.mem_write(buffer,block);self.word(0x17e1cb8,0);self.word(0x17e1cbc,lba+1)
            elif hit in (0x11e30,0x11e08):self.cache.append(hex(hit))
            elif hit in (0x9c6f8,0x9c338):pass # Stock rendering/MMIO are declared fixture boundaries.
            elif hit==0x6f390:
                # GUI exit requests the original metadata/OSD repaint. Rendering
                # itself is a declared fixture here; separately probed below.
                c.mem_write(0x1000000,self.base_screen)
            elif hit==0xb6f60:
                self.forward.append(args[0]);ret=args[0]
                # Navigation's new stock screen is an explicit display fixture.
                # The dedicated camera-regression test disables repaint repair.
                c.mem_write(0x1000000,self.base_screen)
            elif hit==0xb6bc8:self.button_forward.append(args[0]);ret=args[0]
            elif hit==0x29368:ret=1
            elif hit==0xdcf08:ret=0x17f0608 # Exact stock errno pointer, avoids unsupported window overflow.
            else:raise AssertionError(f'Unexpected stock error/timer/stop {hit:#x}, args={args}, caller={caller:#x}')
            self.events.append({'entry':hex(hit),'caller':hex(caller),'args':args,'return':ret})
            c.reg_write(r.UC_SPARC_REG_O0,ret);entry=caller+8
        raise RuntimeError('Service budget exceeded')

    def view(self,path='initial'):
        start,stop={'initial':(0x96444,0x96460),'step':(0x98348,0x98364),'mode':(0x9b808,0x9b824)}[path]
        return self.call(start,(0x24,0,1),stop)

    def idle(self):
        self.call(self.syms['c2_display'])
        return self.call(self.syms['c2_idle'])
    def key(self,key):return self.call(self.syms['c2_key'],(key,0))


def execute(build,candidate,name,path='initial',panel_out=None):
    core=bytearray((build/'CORE.BIN').read_bytes())
    bad={'bad-magic','wrong-firmware','wrong-abi','bad-header-crc','bad-body-crc','bad-entry',
         'bad-memory','bad-image','bad-reloc-type','bad-reloc-target','duplicate-reloc','truncated'}
    if name=='bad-magic':core[0]^=1
    if name=='wrong-firmware':core[8]^=1
    if name=='wrong-abi':struct.pack_into('>I',core,40,2)
    if name=='bad-header-crc':core[72]^=1
    if name=='bad-body-crc':core[80+100]^=1
    if name=='bad-entry':struct.pack_into('>I',core,56,0xfffffffc)
    if name=='bad-memory':struct.pack_into('>I',core,52,26632)
    if name=='bad-image':struct.pack_into('>I',core,48,0)
    image=int.from_bytes(core[48:52],'big')
    if name=='bad-reloc-type':struct.pack_into('>I',core,80+image,0xc0000000)
    if name=='bad-reloc-target':
        value=int.from_bytes(core[80+image:84+image],'big');struct.pack_into('>I',core,80+image,(value&~0x7fff)|0x7fff)
    if name=='duplicate-reloc':core[80+image+4:80+image+8]=core[80+image:80+image+4]
    if name=='truncated':core=core[:-3]
    if name in bad-{'bad-header-crc','bad-body-crc','truncated'}:core=bytearray(fix_header(core))
    m=Machine(build,candidate,name,bytes(core))
    try:
        prior=m.call(0xd8ab4,(257,)) if name=='prior-allocation' else 0
        if prior:m.cpu.mem_write(prior,b'P'*257)
        assert m.view(path)==0x24
        assert not m.reads and not m.state(),'Loading ran on JPEG stack'
        triggered=name not in ('ordinary','wrong-marker','old-dumper-marker','late-reject')
        assert bool(m.word(0x17ef8d0)&2)==triggered,('Trigger state',m.word(0x17ef8d0))
        if name=='busy':
            for address,value in ((0x17e1cec,0),(0x17ee180,0),(0x17ef8b0,1)):
                old=m.word(address);m.word(address,value);m.idle();assert not m.reads;m.word(address,old)
        if name=='heap-exhausted':m.word(0x17dd780,0x17fac90)
        for _ in range(160):
            m.idle()
            flags=m.word(0x17ef8d0)
            if flags&16 or flags&8 and not flags&4:break
        success=triggered and name not in bad and name not in (
            'missing','missing-directory','bad-volume','fat-conflict','chain-loop','long-chain',
            'directory-loop','read-error','payload-read-error','header-change','heap-exhausted')
        flags=m.word(0x17ef8d0)
        assert bool(flags&8)==success,(name,hex(flags),'ready expected',success)
        if triggered and not success:assert flags&16 and not m.state() and m.screen()==m.base_screen
        if success:
            assert m.cache==['0x11e30','0x11e08']
            loaded=m.state();panel=m.screen();assert panel!=m.base_screen
            # Compare the new pair with both Build 2 / V0.9.1 mixed combinations.
            old_core=sha256(core).hexdigest()=='837a3a235b64259cd34f6b01b4f2e558be90f18aaa4943002ebeea8fb3be341e'
            old_fw=sha256(candidate.read_bytes()).hexdigest()=='38853258ded6209534d51187567188405119a92c23b5a644c36fc443b64b971a'
            mixed=old_core!=old_fw
            if mixed:
                assert not m.word(loaded+292) and not m.cpu.mem_read(loaded+344,1)[0]
                for _ in range(90):m.idle()
                m.key(10);m.idle()
                assert not m.forward and m.screen()==panel and m.word(loaded+340)&1
                m.key(15)
                assert not m.word(loaded+340)&1
                m.key(3)
                assert m.forward==[3]
                assert not m.call(m.syms['c2_core'],(19,)) and not m.sector_writes
                assert not m.word(loaded+292)
            else:
                # Welcome hide uses a deferred stock repaint after core return.
                for _ in range(90):m.idle()
                m.key(10);m.idle();assert m.screen()==m.base_screen
                for _ in range(4):m.key(10);m.idle();assert m.screen()==m.base_screen
                m.key(15);m.key(10);assert m.screen()==panel
                for _ in range(4):m.key(10);m.idle();assert m.screen()==panel
                m.key(15)
                for i,(before,after) in enumerate(zip(m.base_screen,panel)):
                    y,x=divmod(i,184)
                    if before!=after:assert 72<=y<136 and 8<=x<176
                m.call(m.syms['c2_core'],(7,));assert m.screen()==panel
                count=len(m.reads);m.view(path);m.idle()
                assert m.state()==loaded and len(m.reads)==count,'Repeated marker reloaded core'
                m.key(3);m.idle();assert m.screen()==m.base_screen and m.forward[-1]==3
                m.key(10);assert m.screen()!=m.base_screen;m.key(15)
            # Execute stock allocator with the resident component plus a native
            # 4096-byte camera buffer. This is a heap-fixture check, not a claim
            # that every possible stock allocation pattern has been reproduced.
            allocation=936+max(len(core),80+int.from_bytes(core[52:56],'big'))
            p=m.call(0xd8ab4,(4096,))
            assert p and (p+4096<=loaded or p>=loaded+allocation),(hex(p),hex(loaded),allocation)
            m.cpu.mem_write(p,b'B'*4096)
            assert bytes(m.cpu.mem_read(p,4096))==b'B'*4096
            m.call(0xd8ad8,(p,))
            if name=='clean' and panel_out is not None:
                panel_out.write_bytes(panel)
            assert len(m.reads)<257+32
            if prior:assert bytes(m.cpu.mem_read(prior,257))==b'P'*257
        else:
            count=len(m.reads)
            for _ in range(3):m.idle()
            assert len(m.reads)==count,'Rejected file retried without a power cycle'
            m.key(10);assert m.forward[-1]==10,'Failure swallowed stock UP'
        assert sha256(m.disk).hexdigest()==m.disk_hash,'Read-only loader changed card'
        # Firmware/loader writes are limited to screen, runtime globals, heap and stack.
        for address,n in m.writes:
            assert (0x1000000<=address and address+n<=0x100ac80 or
                    0x17dc000<=address and address+n<=0x1800000),hex(address)
        return {'case':name,'path':path,'status':'passed','core_loaded':success,
                'flags':hex(flags),'sector_reads':m.reads,'cache_publication_substitutions':m.cache,
                'stock_keys_forwarded':m.forward,'native_returns_preserved_stack':True,
                'errno_pointer_substitutions':sum(e['entry']=='0xdcf08' for e in m.events),
                'card_unchanged':True,'events':m.events,'elapsed_seconds':time.monotonic()-m.started}
    finally:m.runner.close()


CASES=['clean','busy','ordinary','wrong-marker','old-dumper-marker','late-reject',
       'missing','missing-directory','bad-volume','fat-conflict','chain-loop','long-chain','directory-loop',
       'bad-magic','wrong-firmware','wrong-abi','bad-header-crc','bad-body-crc','bad-entry',
       'bad-memory','bad-image','bad-reloc-type','bad-reloc-target','duplicate-reloc','truncated',
       'read-error','payload-read-error','header-change','heap-exhausted','fat16-fragmented','fat16-mbr','prior-allocation']


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--build',type=Path,required=True)
    p.add_argument('--candidate',type=Path,required=True);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--case',choices=CASES);p.add_argument('--path',choices=('initial','step','mode'),default='initial')
    p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:
        write_json(a.out,execute(a.build,a.candidate,a.case,a.path,a.out.with_suffix('.panel.bin')));print('PASS',a.case,a.path)
    else:
        a.out.mkdir(parents=True,exist_ok=False)
        report={'children':[],'candidate_sha256':sha256(a.candidate.read_bytes()).hexdigest(),
                'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
                'core_sha256':sha256((a.build/'CORE.BIN').read_bytes()).hexdigest(),
                'scope':__doc__,'execution':'Full V3.4 NativeBlocks, native uncounted SPARC',
                'status':'running'}
        cases=[(a.case,a.path)] if a.case else [(name,'initial') for name in CASES]+[('clean','step'),('clean','mode')]
        try:
            for case,path in cases:
                argv=[sys.executable,'-B',Path(__file__).resolve(),'--child','--case',case,'--path',path,
                      '--build',a.build.resolve(),'--candidate',a.candidate.resolve(),
                      '--out',a.out.resolve()/f'{case}-{path}.json']
                run_process(argv,a.out,f'{case}-{path}',report,timeout=45)
                print('PASS',case,path,flush=True)
            report['status']='passed';report['cases']=len(cases)
        finally:write_json(a.out/'report.json',report)
