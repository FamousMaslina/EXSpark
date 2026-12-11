"""Native V1.4/Core V0.2.1 GUI checks with synthetic MCU/card/OSD fixtures.

Reuses Full V3.3 NativeBlocks. No instruction counting or instruction hooks.
Physical key delivery, scanout and the repaint's hardware effects need a camera.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
from verify_native import Machine,NativeBlocks,SENTINEL,r
from exs_cli import run_process,write_json
sys.path.insert(0,str(LOADER/'core-v0.2.2'))
from make_font import FONT
from preview import png


BaseMachine=Machine
CORE_BUILD=None
# Physical MCU keys confirmed by the camera inversion report.
LEFT=4
RIGHT=3
class Machine(BaseMachine):
    def __init__(self,*args):
        super().__init__(*args)
        self.is_new=len(args[3])>8000
        self.cs={p[2]:int(p[0],16) for line in (CORE_BUILD/'core.symbols.txt').read_text().splitlines()
                 if len(p:=line.split())==3}
    def paint(self):
        if not self.is_new or not self.state() or self.word(0x17dd84c)!=1 or self.word(0x17ee180)!=0xffffffff:return
        base=self.state()+888
        for _ in range(16):
            if self.word(base+self.cs['visible'])!=2 or self.word(base+self.cs['dirty_row'])==240:return
            self.idle()
        raise AssertionError('Painting exceeded sixteen bounded callbacks')
    def key(self,key):
        result=super().key(key);self.paint();return result


def reference(base,category=None,names=(),enabled=(),selected=0,busy=False,error=False,more=False):
    # Independent byte compositor, with direct slot writes rather than the C
    # scanline renderer, verifies all 44,160 bytes including unowned high bits.
    out=bytearray(base)
    def dot(x,y,c):
        at=y*184+(x//5)*2;shift=12-3*(x%5)
        w=int.from_bytes(out[at:at+2],'big')
        struct.pack_into('>H',out,at,(w&~(7<<shift))|(c<<shift))
    def fill(x,y,w,h,c):
        for yy in range(y,y+h):
            for xx in range(x,x+w):dot(xx,yy,c)
    def text(x,y,value,c=1):
        for char in value.upper():
            for col,bits in enumerate(FONT.get(char,FONT['?'])):
                for yy in range(7):
                    if bits&(1<<yy):dot(x*2+col*2,y+yy,c);dot(x*2+col*2+1,y+yy,c)
            x+=6
    if category is None:
        fill(20,72,420,64,2)
        for value,y in [('EXSPARK',80),('CORE V0.2.2',91),('CORE LOADED',102),
                        ('UP - HIDE OR SHOW',113),('OK/MENU - OPEN MENU',124)]:text(18,y,value)
    else:
        fill(0,0,460,240,2)
        first=(selected//7)*7
        if category<2 and names:fill(0,78+(selected-first)*16,460,13,6)
        fill(0,48,460,1,6);fill(0,190,460,1,6)
        text(10,12,'EXSPARK CORE V0.2.2')
        for i,(x,name) in enumerate([(10,'SCRIPTS'),(92,'FEATURES'),(174,'EXIT')]):
            text(x,34,name,1 if category==i else 6)
        if category==2:
            text(10,64,'OK/MENU WILL CLOSE THE');text(10,78,'EXSPARK CORE GUI NAVIGATOR')
        else:
            text(10,58,'EXSPARK/CORE' if category else 'EXSPARK/SCRIPTS',6)
            if not names:text(10,82,'READING CARD...' if busy else 'CARD READ ERROR' if error else
                              'NO FEATURES FOUND' if category else 'NO SCRIPTS FOUND')
            for i,name in enumerate(names[first:first+7]):
                top=81+i*16;text(10,top,'[ ]');text(34,top,name)
                if first+i in enabled:
                    for x,dy in [(4,2),(3,3),(0,4),(2,4),(1,5)]:
                        dot(32+2*x,top+dy,1);dot(33+2*x,top+dy,1)
            if names:
                text(160,174,str(selected+1));text(172,174,'/',6);text(184,174,str(len(names)))
            if more:text(10,184,'MORE FILES ON CARD',6)
        text(10,200,'LEFT/RIGHT - CATEGORY',6)
        text(10,213,'UP/DOWN - SELECT  OK - TOGGLE',6)
        text(10,226,'DISPLAY - CLOSE')
    return bytes(out)


def send(m,key,group=14):
    m.cpu.mem_write(0x17c0000,bytes((0,0,group,key)))
    result=m.call(m.syms['c2_receive'],(0x17c0000,0))
    assert result==1, 'GUI must not turn a successfully received message into a timeout'
    if group==14:m.call(m.syms['c2_button'],(key,))
    # The next foreground idle callback flushes a requested stock OSD repaint.
    # Only flush a pending close here; normal catalogue ticks stay explicit.
    if m.state() and m.word(m.state()+212)&4:m.call(m.syms['c2_idle'])
    if isinstance(m,Machine):m.paint()
    return result


def loaded(m,path):
    assert m.view(path)==0x24 and not m.state() and not m.reads
    for _ in range(32):
        m.idle()
        if m.word(0x17ef8d0)&8:break
    else:raise AssertionError('Core did not load')
    assert m.screen()==reference(m.base_screen)


def catalogue(m,script_count=11,feature_count=3,case='normal'):
    disk=m.disk
    base=32 if m.case=='fat16-mbr' else 0
    spc=disk[base*512+13];spf=int.from_bytes(disk[base*512+22:base*512+24],'little')
    root=base+1+2*spf;data=root+16
    fat16=spc==1
    def fat(c,n,copy=None):
        for i in range(2) if copy is None else [copy]:
            off=(base+1+i*spf)*512
            if fat16:struct.pack_into('<H',disk,off+c*2,n)
            else:
                off+=c*3//2;old=int.from_bytes(disk[off:off+2],'little')
                value=(old&15)|(n<<4) if c&1 else (old&0xf000)|n
                struct.pack_into('<H',disk,off,value)
    def entry(at,name,cluster=0,size=0,attr=32):
        disk[at:at+11]=name;disk[at+11]=attr
        struct.pack_into('<HI',disk,at+26,cluster,size)
    end=0xffff if fat16 else 0xfff
    dir1=(data+3*spc)*512;core=(data+7*spc)*512
    scripts=(data+11*spc)*512
    fat(13,end)
    entry(dir1+32,b'SCRIPTS    ',13,attr=16)
    script_names=[];feature_names=[]
    for i in range(script_count):
        name=f'UG{i:06}'.encode()+b'TXT'
        entry(scripts+i*32,name);script_names.append(f'UG{i:06}.TXT')
    for i in range(feature_count):
        name=f'FEAT{i:04}'.encode()+b'BIN'
        entry(core+(i+1)*32,name);feature_names.append(f'FEAT{i:04}.BIN')
    # Fragment both directories across clusters for FAT16 (one-sector clusters).
    for cluster,count in [(13,script_count),(9,feature_count+1)]:
        chain=[cluster]
        for index in range(1,(count+15)//16):chain.append(cluster+50+index)
        for i,c in enumerate(chain):
            fat(c,chain[i+1] if i+1<len(chain) else end)
        original=(data+(cluster-2)*spc)*512
        if fat16 and len(chain)>1:
            blocks=[bytes(disk[original+i*512:original+(i+1)*512]) for i in range(len(chain))]
            disk[original:original+len(chain)*512]=bytes(len(chain)*512)
            for c,block in zip(chain,blocks):
                at=(data+(c-2)*spc)*512;disk[at:at+512]=block
    if case=='missing-scripts':disk[dir1+32]=0
    elif case=='empty':disk[scripts]=0;script_names=[]
    elif case in ('directory-loop','fat-conflict'):
        # Fill a complete directory cluster with deleted entries, then require
        # the scanner to follow and reject its corrupt allocation chain.
        disk[scripts:scripts+spc*512]=bytes(spc*512)
        for off in range(scripts,scripts+spc*512,32):disk[off]=0xe5
        fat(13,13 if case=='directory-loop' else end)
        if case=='fat-conflict':fat(13,14,copy=1)
        script_names=[]
    elif case=='skips':
        for i,attr in enumerate((16,15,8)):
            entry(scripts+(script_count+i)*32,b'IGNORE  TXT',0,attr=attr)
        entry(scripts+(script_count+3)*32,b'DELETED TXT');disk[scripts+(script_count+3)*32]=0xe5
    m.disk_hash=sha256(disk).hexdigest()
    return script_names[:32],feature_names[:32]


def get_lists(m,core_build):
    symbols={p[2]:int(p[0],16) for line in (core_build/'core.symbols.txt').read_text().splitlines()
             if len(p:=line.split())==3}
    address=m.state()+888+symbols['lists'];result=[]
    for category in range(2):
        raw=bytes(m.cpu.mem_read(address+460*category,460))
        count,error,more=struct.unpack_from('>III',raw,448)
        names=[raw[i*14:i*14+13].split(b'\0')[0].decode() for i in range(count)]
        enabled={i for i in range(count) if raw[i*14+13]}
        result.append((names,enabled,error,more))
    return result


def finish_scan(m,core_build):
    observations=[]
    for _ in range(270):
        n=len(m.reads);m.idle();delta=len(m.reads)-n;observations.append(delta)
        assert delta<=1,'More than one catalogue sector in an idle callback'
        values=get_lists(m,core_build)
        # Done is checked by the native function, avoiding a replica state machine.
        symbols={p[2]:int(p[0],16) for line in (core_build/'core.symbols.txt').read_text().splitlines()
                 if len(p:=line.split())==3}
        busy=m.call(m.state()+888+symbols['catalog_busy'])
        if not busy:
            m.paint()
            return values,observations
    raise AssertionError('Catalogue did not finish in its read budget')


def child(build,core_build,candidate,out):
    global CORE_BUILD
    CORE_BUILD=core_build
    core=(build/'CORE.BIN').read_bytes();results=[]
    for path in ('initial','step','mode'):
        m=Machine(build,candidate,'gui-'+path,core)
        try:
            scripts,features=catalogue(m,case='skips');loaded(m,path)
            image=bytes(m.cpu.mem_read(m.state()+888,int.from_bytes(core[48:52],'big')))
            start=len(m.writes)
            for _ in range(3):m.idle()
            assert not [(a,n) for a,n in m.writes[start:] if 0x1000000<=a<0x100ac80]
            # Existing UP tap/release/hold behavior remains, while DOWN and
            # hidden OK/MENU keep stock handling until a visible message exists.
            m.key(10);m.key(15);assert m.screen()==m.base_screen
            assert send(m,1)==1 and m.screen()==m.base_screen
            m.key(11);m.key(0);assert m.forward[-2:]==[11,0]
            m.key(10)
            for _ in range(8):m.key(10)
            m.key(15);assert m.screen()==reference(m.base_screen)
            assert send(m,1)==1
            # DISPLAY can abort before a single directory read.
            assert m.screen()==reference(m.base_screen,0,busy=True)
            count=len(m.reads);assert send(m,5)==1 and len(m.reads)==count
            assert m.screen()==m.base_screen
            m.key(10);m.key(15);send(m,1)
            values,reads=finish_scan(m,core_build)
            assert values==[(scripts,set(),0,0),(features,set(),0,0)],values
            assert m.screen()==reference(m.base_screen,0,scripts)
            assert send(m,0,group=6)==1
            assert m.screen()==reference(m.base_screen,0,scripts),'Unrelated MCU traffic hid the GUI'
            if path=='initial':png(out.parent/'scripts.png',m.screen())
            send(m,1);assert m.screen()==reference(m.base_screen,0,scripts,{0})
            send(m,1);assert m.screen()==reference(m.base_screen,0,scripts)
            for i in range(1,9):
                m.key(11)
                for _ in range(3):m.key(11)
                m.key(0)
                assert m.screen()==reference(m.base_screen,0,scripts,selected=i)
            send(m,1);assert m.screen()==reference(m.base_screen,0,scripts,{8},8)
            if path=='initial':png(out.parent/'scripts-scrolled.png',m.screen())
            m.key(10);m.key(15);assert m.screen()==reference(m.base_screen,0,scripts,{8},7)
            send(m,RIGHT);assert m.screen()==reference(m.base_screen,1,features)
            send(m,1);assert m.screen()==reference(m.base_screen,1,features,{0})
            if path=='initial':png(out.parent/'features.png',m.screen())
            # DISPLAY from FEATURES and EXIT; enabled choices survive reopening.
            send(m,5);assert m.screen()==m.base_screen
            m.key(10);m.key(15);send(m,1)
            assert get_lists(m,core_build)[0][1]=={8} and get_lists(m,core_build)[1][1]=={0}
            send(m,LEFT);assert m.screen()==reference(m.base_screen,2)
            if path=='initial':png(out.parent/'exit.png',m.screen())
            assert send(m,1)==1 and m.screen()==m.base_screen
            m.key(10);m.key(15);send(m,1);send(m,LEFT);send(m,5);assert m.screen()==m.base_screen
            m.key(10);m.key(15);send(m,1)
            # Recognized power/state messages pass to stock and dismiss the GUI.
            assert send(m,4,group=1)==1 and m.screen()==m.base_screen
            # Execute the original main-loop branches and patched CALL sites,
            # including the successful receive-result branch. Full message
            # completion and old-binary negative control are checked separately.
            boundaries=m.runner.addresses;m.runner.close()
            m.runner=NativeBlocks(m.cpu,(*boundaries,0x9b36c,0x9ad00,0x9ae14),SENTINEL)
            m.cpu.reg_write(r.UC_SPARC_REG_FP,0x17ff3c0)
            for key in (10,15):
                m.cpu.mem_write(0x17ff3b2,bytes((7,key)))
                m.call(0x9b350,stop=0x9b36c)
            assert m.screen()==reference(m.base_screen)
            for key in (1,5):
                m.cpu.mem_write(0x17ff3b0,bytes((0,0,14,key)))
                m.call(0x9adf8,stop=0x9ae14)
                m.call(m.syms['c2_button'],(key,))
            m.call(m.syms['c2_idle']);assert m.screen()==m.base_screen
            m.cpu.mem_write(0x17ff3b0,bytes((0,0,14,1)))
            m.call(0x9adf8,stop=0x9ae14) # Hidden OK remains stock-owned.
            m.runner.close();m.runner=NativeBlocks(m.cpu,boundaries,SENTINEL)
            # Busy/mode transitions must still finish owned UP/DOWN gestures.
            m.key(10);m.word(0x17ee180,0);m.key(15)
            assert m.word(m.state()+212)&1==0
            m.word(0x17ee180,0xffffffff);send(m,1);m.key(11)
            m.word(0x17dd84c,15);m.key(0);assert m.word(m.state()+212)&2==0
            m.word(0x17dd84c,1);send(m,5)
            assert bytes(m.cpu.mem_read(m.state()+888,len(image)))==image
            assert sha256(m.disk).hexdigest()==m.disk_hash
            assert m.forward==[11,0],'GUI direction leaked to the stock key dispatcher'
            results.append({'path':path,'status':'passed','per_catalog_tick_reads':reads,
                'script_names':scripts,'feature_names':features,
                'full_frame_oracle':True,'hold_edges':True,'DISPLAY_during_scan_and_categories':True,
                'choices_survive_gui_reopen':True,'native_core_code_unchanged':True,
                'native_main_class7_and_receiver_success_branch':True,
                'owned_releases_during_busy_and_mode_transition':True,
                'stock_power_message_forwarded':True,'card_unchanged':True})
        finally:m.runner.close()
    catalog_cases=[]
    for case,fixture,count in [('empty','gui',0),('missing-scripts','gui',0),
        ('directory-loop','gui',0),('fat-conflict','gui',0),('normal','fat16-fragmented',20),
        ('normal','fat16-mbr',35),('normal','gui',35)]:
        m=Machine(build,candidate,fixture,core)
        try:
            scripts,features=catalogue(m,count,18 if 'fat16' in fixture else 0,case)
            loaded(m,'initial');send(m,1);values,reads=finish_scan(m,core_build)
            expected=[] if case=='missing-scripts' else scripts
            assert values[0][0]==expected and values[1][0]==features,values
            error=int(case in ('directory-loop','fat-conflict'))
            assert values[0][2]==error and values[0][3]==int(count>32)
            assert m.screen()==reference(m.base_screen,0,expected,error=bool(error),more=count>32)
            # Empty lists and limits remain safe under navigation/toggle.
            for _ in range(36):m.key(11);m.key(0)
            send(m,1);send(m,RIGHT)
            send(m,5);assert m.screen()==m.base_screen
            catalog_cases.append({'case':case,'volume':fixture,'scripts':len(expected),
                'features':len(features),'error':error,'more':count>32,'reads':sum(reads),'status':'passed'})
        finally:m.runner.close()
    # Firmware V1.4 still accepts the exact old ABI-1 core. Its ignored service
    # binding cannot alter its legacy descriptor or panel behavior.
    legacy=(LOADER/'releases/EXSPARK-CORE-V0.1.1/card/EXSPARK/CORE/CORE.BIN').read_bytes()
    m=Machine(build,candidate,'legacy',legacy)
    try:
        m.view()
        for _ in range(30):
            m.idle()
            if m.word(0x17ef8d0)&8:break
        panel=m.screen();assert panel!=m.base_screen
        m.key(10);m.key(15);assert m.screen()==m.base_screen
        m.key(10);m.key(15);assert m.screen()==panel
        assert send(m,1)==1 and m.screen()==m.base_screen
    finally:m.runner.close()
    write_json(out,{'status':'passed','candidate_sha256':sha256(candidate.read_bytes()).hexdigest(),
        'core_sha256':sha256(core).hexdigest(),'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
        'navigation':results,'catalogues':catalog_cases,'legacy_core_compatible':True,
        'scope':__doc__,'restore_fixture':'Stock 0x6f390 is a declared OSD fixture boundary that restores the synthetic base screen.'})
    print('PASS native menu/navigation, FAT12/FAT16 catalogue and legacy core compatibility')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('build','core-build','candidate','out'):p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--child',action='store_true');a=p.parse_args()
    if a.child:child(a.build.resolve(),a.core_build.resolve(),a.candidate.resolve(),a.out.resolve())
    else:
        a.out.mkdir(parents=True,exist_ok=False);report={'status':'running'}
        try:
            run_process([sys.executable,'-B',Path(__file__).resolve(),'--child','--build',a.build.resolve(),
                '--core-build',a.core_build.resolve(),'--candidate',a.candidate.resolve(),
                '--out',a.out.resolve()/'checks.json'],a.out,'gui',report,timeout=120)
            report['status']='passed';print('PASS',a.out/'report.json')
        finally:write_json(a.out/'report.json',report)
