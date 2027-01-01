"""C-720UZ V2.1 PC client. One Windows SPTI owner, DATA IN only."""
from pathlib import Path
import argparse, json, struct, time, sys
from hashlib import sha256
HERE=Path(__file__).resolve().parent
from spti import camera,require
INQUIRY=bytes.fromhex("120000002400")
INFO=(bytes.fromhex("d70045585301000000000000"),64)
PAGE=(bytes.fromhex("d70045585301020091000000"),8192)
CONTROL=b'\xd7\x00EXS\x01\x03\x00'
TAPS={'menu':3,'ok':4,'up':5,'down':6,'left':7,'right':8,'back':9,'olympus-iso':10,'oly-up':14,'oly-down':15,'oly-ok':16,'oly-left':17,'oly-right':18,'olympus':19,'oly-back':20}

STAGES=('idle','focusing','locked','triggered','saving','saved','focus unconfirmed','released','camera or card error')
SHUTTER={'half':11,'shot':12,'release':13}

NATIVE=0x80000000
UPDATING=NATIVE+1
PLANES={0x501:0xfec500,0x502:0xff6280}
def pages(base):
    return [PAGE[0][:8]+struct.pack('<I',i) for i in range(base//8192,(base+34400+8191)//8192)]
OSD={cmd for base in PLANES.values() for cmd in pages(base)}
INK=(48,0,175,125,94,208,255,140,80,224,70,200,112,162,183,240)
GUARDS=('ready','local input','expired','context changed','interrupted','UI busy','unsafe mode or contacts',
        'key blocked','shutter busy','menu unavailable','stopped')
NAMES={128:'Camera tab',129:'Picture tab',4:'ISO',11:'Picture / quality',12:'Picture / WB',
       30:'ISO Auto',31:'ISO 100',32:'ISO 200',33:'ISO 400',46:'WB Auto',47:'WB preset 4',
       48:'WB preset 5',49:'WB preset 0',50:'WB preset 3',1:'waiting for a supported screen'}
NAMES.update({130:'Card tab',131:'Setup tab'})
KEYS={i:'up down left right ok back' for i in (*range(128,132),*range(4,15),*range(30,57))}
CLOSE_REASONS=('','mode or dial changed','Olympus overlay conflict','local control or mode exit')

def describe(s):
    screen=s['screen']
    if screen&NATIVE:
        row=screen&65535
        value=s['paint']
        suffix=''
        if row in (4,30,31,32,33):suffix=f' / Sv {value}'
        if row in (12,46,47,48,49,50):suffix=f' / WB {value&255},{value>>8}'
        return f"Olympus / {NAMES.get(row,'Camera' if row<=10 else 'Picture' if row<=14 else 'option')} / row {row}"+suffix
    if screen:return f"EXSGUI tab {(screen>>8)&255}, row {screen>>16}"
    if s.get('editing'):return 'EXSGUI updating'
    message=STAGES[s['stage']]
    if s.get('focus')==3 and s['stage'] in (3,4,5,8):message+=' / focus unconfirmed'
    if s.get('menu_exit'):return 'EXSGUI closed / '+CLOSE_REASONS[s['menu_exit']]+' / '+message
    return message

def diagnostic(s):
    reason=s.get('guard',0)
    return dict(guard=GUARDS[reason] if reason<len(GUARDS) else str(reason),
                event=hex(s.get('event',0)),age_ticks=s.get('age',0))

def pgm(pixels):
    size={12800:b'128 100',68800:b'320 215'}[len(pixels)]
    return b'P5\n'+size+b'\n255\n'+pixels

def check_request(cmd,n):
    if (cmd,n) in ((INQUIRY,36),INFO,PAGE) or (n==8192 and cmd in OSD):return
    require(len(cmd)==12 and cmd[:7]==CONTROL[:7] and n==64 and cmd[8]<=20,'invalid PC command')

def unpack(blob):
    return bytes(((v>>s)&3)*85 for v in blob for s in (0,2,4,6))

class Monitor:
    """Append observed transitions immediately, even when the GUI stays open."""
    def __init__(self,path):
        self.path=path
        self.last=None
        self.next_sample=0
    def observe(self,op,number,state):
        now=time.monotonic()
        signature=tuple(state[k] for k in ('enabled','pending','last','done','result',
                                           'stage','guard','screen','after_drain','focus','editing','menu_exit'))
        if op<3 and signature==self.last and now<self.next_sample:return
        entry=dict(time=time.time(),op=op,request=number,state=state,**diagnostic(state))
        try:
            with self.path.open('a',encoding='utf-8') as log:
                print(json.dumps(entry),file=log)
        except OSError as err:
            # Never interrupt an accepted exposure to retry a log write.
            print('Monitor log unavailable',err,file=sys.stderr,flush=True)
        self.last=signature
        self.next_sample=now+5

class Link:
    monitor=None
    def __init__(self,exchange,manifest,monitor=None):
        self.monitor=monitor
        self.exchange=exchange
        q=exchange(INQUIRY,36)
        require(len(q)==36 and q[8:16].strip()==b'OLYMPUS' and q[16:32].strip()==b'C720UZ'
                and q[32:]==b'1030','unexpected camera identity')
        values=struct.unpack('<8s14I',exchange(*INFO))
        require(values[:4]==(b'EXS7RAW1',0x1000,0x1030,manifest['checksum']) and
                values[11]==1,'V2.1 required, USB manager not active')
        self.last=0
        self.actions=[]
        self.last_panel=None
        self.results=[]
        self.state()
    def state(self,op=0,number=0):
        context=self.token if op>=3 else 0
        raw=self.exchange(CONTROL[:7]+bytes([context])+struct.pack('<I',op|(number<<8)),64)
        w=struct.unpack('<16I',raw)
        require(w[:2]==(0x32553743,63),'unknown PC profile')
        result=dict(zip(('status','enabled','pending','last','done','result','seq','tick','event','age','diagnostic','screen','paint','settings'),w[2:]))
        result.update(result=w[7]&255,stage=(w[7]>>8)&255,save_code=w[7]>>16)
        screen=w[13]
        self.token=(128+(screen&127) if screen&0x80000000 else
                    1+16*((screen>>8)&255)+(screen>>16) if screen else 0)
        result.update(guard=w[12]&63,pressed=bool(w[12]&128),af_fault=bool(w[12]&64),after_drain=bool(w[12]&256),plane=w[12]>>16)
        focus=(w[12]>>9)&15
        flags=6 if focus==3 else focus&7 if focus>=8 else 0
        result.update(focus=focus,editing=bool(w[12]&32768),menu_exit=(w[12]>>13)&3,
                      af_status_error=bool(flags&1),af_result_unlocked=bool(flags&2),
                      af_worker_unlocked=bool(flags&4))
        if self.monitor is not None:self.monitor.observe(op,number,result)
        return result
    def wait(self,condition,timeout=3):
        deadline=time.monotonic()+timeout
        while time.monotonic()<deadline:
            cur=self.state()
            if condition(cur):return cur
            time.sleep(.015)
        raise TimeoutError('unexpected camera state')
    def tap(self,name,before,after,settings=None,value=None):
        require(name in TAPS,'unknown key')
        s=self.wait(lambda r:not r['pending'] and r['screen']!=UPDATING)
        if s['screen']&NATIVE:self.overlay()
        latest=self.state()
        require(all(s[k]==latest[k] for k in ('screen','paint','settings','last','stage')),'context changed')
        require(s['enabled'] and s['screen']==before and not s['pending'],'unexpected screen or disabled')
        number=s['last']+1
        require(number<=0xffffff,'reboot required')
        self.actions.append([name,number,s])
        require(self.state(TAPS[name],number)['status']==0,'tap refused')
        s=self.wait(lambda r:r['done']==number and (r['result'] or r['screen']!=UPDATING))
        self.results.append(dict(key=name,state=s,**diagnostic(s)))
        require(not s['result'],f'tap failed {diagnostic(s)}')
        require(s['screen']==after,f"expected screen {after}, got {describe(s)}")
        if value is not None:require(s['paint']==value,'wrong native property')
        if settings is not None:require(s['settings']==settings,'wrong ISO or limits')
        return s
    def shutter(self,name,number,timeout=45):
        """A refocus consumes two IDs. Never retry a lost command."""
        s=self.state()
        require(type(number) is int and 0<number<=0xffffff,'expected a positive 24-bit request ID')
        require(not s['screen'] and s['enabled'],'close menus and enable PC LINK locally')
        require(number>s['last'] and not s['pending'],'old or pending request, check status')
        # A fresh Half Press while held is an explicit refocus. Release
        # first and wait for the camera to consume the old virtual contact.
        # Neither command can request a full press.
        if name=='half' and s['stage'] in (2,6):
            require(number<0xffffff,'two IDs needed for refocus')
            self.shutter('release',number)
            s=self.wait(lambda r:not r['pressed'] or not r['enabled'])
            require(s['enabled'] and s['stage']==7 and s['last']==number and
                    not s['pending'] and not s['screen'],'camera changed during refocus')
            number+=1
        if name=='release':require(s['stage'] in (1,2,6),'no held shutter')
        if name=='shot':require(s['stage'] not in (1,3,4),'already shooting')
        self.actions.append([name,number,s])
        print('Sending',name,number,flush=True)
        sent=self.state(SHUTTER[name],number)
        require(not sent['status'],'request refused')
        end=time.monotonic()+timeout
        last=None
        while time.monotonic()<end:
            r=self.state()
            require(r['last']==number,'another request superseded this one')
            if r['done']==number:
                if r['stage']!=last or r['result']:
                    self.results.append(dict(key=name,state=r,**diagnostic(r)))
                require(not r['result'],f"request cancelled / {diagnostic(r)['guard']}")
                if r['stage']!=last:
                    print(number,describe(r),flush=True)
                    last=r['stage']
                if name!='release':require(r['paint']==number,'mismatched shot ID')
                if name=='half' and last==6:return r
                if last==dict(half=2,release=7,shot=5)[name]:return r
                if last in (7,8):
                    raise RuntimeError(describe(r)+(f", save code {r['save_code']:#x}" if r['save_code'] else ''))
            time.sleep(.025)
        raise TimeoutError('outcome unknown, query status before sending any new shot')
    def frame(self):
        require(self.state(1)['status']==0,'preview unavailable')
        a=self.wait(lambda r:r['tick'] and r['seq']!=self.last)
        block=self.exchange(*PAGE)
        b=self.state()
        require(len(block)==8192 and a['seq']==b['seq'] and a['tick']==b['tick'],'stale frame')
        self.last=a['seq']
        return unpack(block[0x1580:0x2000])
    def overlay(self):
        a=self.state()
        if not a['screen'] or a['screen']==UPDATING:return None
        native=a['screen']&NATIVE
        if native:
            base=PLANES.get(a['plane'])
            if base is None:return None
            raw=b''.join(self.exchange(cmd,8192) for cmd in pages(base))
            start=base%8192
            raw=raw[start:start+34400]
            require(len(raw)==34400,'short native overlay')
            pixels=bytes(INK[v>>shift&15] for v in raw for shift in (4,0))
        else:
            page=self.exchange(*PAGE)
            require(len(page)==8192,'short overlay')
            pixels=unpack(page[0x800:0x1480])
        b=self.state()
        keys=('screen','paint','last','plane') if native else ('screen','paint','last')
        require(all(a[k]==b[k] for k in keys),'overlay changed')
        self.last_panel=pgm(pixels)
        return pixels

def interactive(link,log):
    """Single owner. Send at most one action before the next image."""
    import tkinter as tk
    from tkinter import ttk
    root=tk.Tk()
    root.title('EXSpark  /  C-720UZ V2.1  /  Live')
    root.configure(background='#15232c')
    area=tk.Frame(root,bg='#15232c',padx=14,pady=14)
    area.pack()
    view=tk.Label(area,bg='#081116',width=640,height=430)
    blank=tk.PhotoImage(width=640,height=430)
    view.configure(image=blank)
    view.grid(row=0,column=0,columnspan=6)
    menu=tk.Label(area,bg='#081116')
    note=tk.StringVar(value='Connecting')
    tk.Label(area,textvariable=note,bg='#15232c',fg='#ffffff',font=('Segoe UI',11)).grid(row=1,column=0,columnspan=6,pady=10)
    pending=[]
    history=[]
    current={}
    def request(name):
        # A double click cannot queue a second exposure.
        if not pending and current:pending.append((name,current.copy()))
    labels=[('EXSGUI','menu'),('Olympus ISO','olympus-iso'),('Half press','half'),
            ('Release','release'),('Take one','shot'),('Back','back'),
            ('Left','left'),('Up','up'),('Down','down'),('Right','right'),('OK','ok'),('Olympus','olympus')]
    controls=[]
    for i,(label,name) in enumerate(labels):
        widget=ttk.Button(area,text=label,command=lambda n=name:request(n),width=13)
        widget.grid(row=2+i//6,column=i%6,padx=3,pady=4,sticky='ew')
        controls.append((widget,name))
    last_overlay=None
    warning=''
    until=0
    def report(message,state):
        nonlocal warning,until
        warning=message
        until=time.monotonic()+5
        note.set(message)
        print(message,state,diagnostic(state),flush=True)
        with (log/'events.jsonl').open('a') as f:
            print(json.dumps(dict(time=time.time(),message=message,state=state,**diagnostic(state))),file=f)
    def step():
        nonlocal last_overlay
        try:
            s=link.state()
            if pending:
                name,expected=pending.pop()
                try:
                    require(s['enabled'] and not s['pending'] and
                            all(s[k]==expected[k] for k in ('screen','settings','last','stage','paint')),
                            'Camera state changed before tap')
                    if name in SHUTTER:
                        link.shutter(name,s['last']+1)
                    else:
                        if s['screen']&0x80000000:name='oly-'+name
                        number=s['last']+1
                        require(number<=0xffffff,'request ID exhausted')
                        link.actions.append([name,number,s])
                        reply=link.state(TAPS[name],number)
                        require(not reply['status'],f"USB request refused (code {reply['status']})")
                        r=link.wait(lambda x:x['done']==number or not x['enabled'] or not x['pending'])
                        require(r['done']==number,'Camera cancelled the pending tap')
                        require(not r['result'],f"Tap refused / {diagnostic(r)['guard']}")
                        if name=='menu':
                            require(r['screen'] and not r['editing'],'EXSGUI did not stay open / '+describe(r))
                            # Acknowledge only a stable pair of state reads around the panel.
                            require(link.overlay() is not None,'EXSGUI closed before first display')
                        link.results.append(dict(key=name,state=r,**diagnostic(r)))
                except (ValueError,RuntimeError,TimeoutError) as err:
                    # Never replay an input, especially if a shot acknowledgement was lost.
                    report(f'{name} / {err}',link.state())
                s=link.state()
            if current.get('screen') and not current['screen']&NATIVE and not s['screen'] and s.get('menu_exit'):
                report(describe(s),s)
            current.clear()
            current.update(s)
            screen=s['screen']
            native=bool(screen&0x80000000)
            live=s['enabled'] and not s.get('pending') and s['stage'] not in (1,2,3,4,6) and not s.get('editing')
            for button,name in controls:
                if not s['enabled'] or s.get('pending') or s.get('editing'):allowed=False
                elif native:
                    allowed=name in KEYS.get(screen&65535,'').split()
                elif screen:
                    allowed=name in ('left','up','down','right','back')
                    if name=='ok':
                        tab,row=(screen>>8)&255,screen>>16
                        # Standard C7AF layout. Only expose verified image edits.
                        allowed=(tab==1 and row<=5) or (tab==0 and row==7)
                elif s['stage'] in (2,6):allowed=name in ('half','release','shot')
                else:allowed=live and name in ('menu','olympus-iso','olympus','half','shot')
                if name=='olympus-iso' and s.get('settings',0)&255:allowed=False
                button.configure(state='normal' if allowed else 'disabled')
            info=(describe(s)+'  /  ID '+str(s['last'])) if s['enabled'] else 'Enable DISPLAY / PC LINK on camera'
            note.set((warning+'   |   ' if time.monotonic()<until else '')+info)
            if screen and screen!=UPDATING:
                key=screen,s['paint'],s.get('plane') if native else None
                if key!=last_overlay:
                    pixels=link.overlay()
                    if pixels:
                        menu.image=tk.PhotoImage(data=pgm(pixels),format='PPM').zoom(2 if native else 4,2)
                        menu.configure(image=menu.image)
                        menu.place(in_=view,relx=.5,rely=.5,anchor='center')
                        last_overlay=key
                    else:menu.place_forget()
            else:
                menu.place_forget()
                last_overlay=None
            if live and not native:
                start=time.monotonic()
                pixels=link.frame()
                view.image=tk.PhotoImage(data=b'P5\n128 84\n255\n'+pixels,format='PPM').zoom(5)
                view.configure(image=view.image)
                history.append((link.last,start,time.monotonic()))
            root.after(30,step)
        except (ValueError,OSError,TimeoutError,RuntimeError) as err:
            if str(err) in ('stale frame','overlay changed','preview unavailable') or isinstance(err,TimeoutError):
                report('Preview paused / '+str(err),current)
                pending.clear()
                root.after(350,step)
                return
            note.set(str(err)+'  /  USB stopped')
            for button,_ in controls:button.configure(state='disabled')
            current.clear()
    # Send one tap per press. Ignore repeat presses while a key is held.
    held=set()
    bindings={'Left':'left','Right':'right','Up':'up','Down':'down','Return':'ok','Escape':'back'}
    def keyboard(event):
        if event.keysym not in bindings:return
        if event.type==tk.EventType.KeyPress:
            if event.keysym in held:return 'break'
            held.add(event.keysym)
            for button,name in controls:
                if name==bindings[event.keysym] and not button.instate(['disabled']):request(name)
        else:held.discard(event.keysym)
        return 'break'
    root.bind('<KeyPress>',keyboard)
    root.bind('<KeyRelease>',keyboard)
    root.bind('<FocusOut>',lambda event:held.clear())
    root.after(1,step)
    root.mainloop()
    (log/'display.json').write_text(json.dumps(history))
    if current.get('stage') in (2,6) and link.actions and link.actions[-1][0]=='half':link.shutter('release',current['last']+1)
    link.state(2)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('volume')
    parser.add_argument('--gui',action='store_true',help='live preview and controls')
    parser.add_argument('--frames',type=int,default=0)
    parser.add_argument('--shutter',choices=SHUTTER)
    parser.add_argument('--id',type=int,help='unique positive shutter request ID for this power cycle')
    parser.add_argument('--script',type=Path,help='JSON list of [tap, screen before, after, optional settings, optional native value]')
    args=parser.parse_args()
    require(bool(args.shutter)==(args.id is not None),'use --shutter and --id together')
    require(0<=args.frames<=500,'invalid frame count')
    folder=HERE.parent/'update-8MB/DCOLYMP'
    m=dict(firmware='V2.1',checksum=0xf44a9f22,sha256='8b43190dc05bd17f6ef1091d0895527531a7dd9041666a9ea4532d92331b1bfe')
    require(m['firmware']=='V2.1' and sha256((folder/'E0031030.bin').read_bytes()).hexdigest()==m['sha256'],'V2.1 required')
    log=HERE/('pc-'+str(time.time_ns()))
    log.mkdir()
    with camera(args.volume.upper(),check_request) as ex:
        link=Link(ex,m,Monitor(log/'monitor.jsonl'))
        print(link.state(),log,flush=True)
        try:
            if args.script:
                for step in json.loads(args.script.read_bytes()):
                    if step[0] in SHUTTER:print(link.shutter(*step))
                    else:print(link.tap(*step))
            if args.shutter:print(link.shutter(args.shutter,args.id))
            if args.gui:interactive(link,log)
            elif args.frames:
                import tkinter as tk
                root=tk.Tk()
                root.title('C-720UZ V2.1')
                label=tk.Label(root)
                label.pack()
                panel_label=tk.Label(root)
                panel_label.pack()
                status=tk.Label(root)
                status.pack()
                overlay_key=None
                stats=[]
                for i in range(args.frames):
                    started=time.monotonic()
                    data=link.frame()
                    blob=b'P5\n128 84\n255\n'+data
                    image=tk.PhotoImage(data=blob,format='PPM').zoom(5)
                    label.configure(image=image)
                    s=link.state()
                    key=s['screen'],s['paint']
                    if overlay_key!=key:
                        overlay_key=key
                        pixels=link.overlay() if key[0] else None
                        if pixels:
                            panel=tk.PhotoImage(data=pgm(pixels),format='PPM').zoom(2 if len(pixels)==68800 else 4,2)
                            panel_label.configure(image=panel)
                        else:panel_label.configure(image='')
                    status.configure(text=describe(s))
                    root.update()
                    stats.append(dict(sequence=link.last,request=started,display=time.monotonic()))
                (log/'display.json').write_text(json.dumps(stats,indent=2))
        finally:
            (log/'inputs.json').write_text(json.dumps(link.actions,indent=2))
            (log/'results.json').write_text(json.dumps(link.results,indent=2))
            if link.last_panel:(log/'menu.pgm').write_bytes(link.last_panel)
            try:
                if args.frames or args.gui:link.state(2)
                (log/'status.json').write_text(json.dumps(link.state(),indent=2))
                panel=link.overlay()
                if panel:(log/'menu.pgm').write_bytes(pgm(panel))
            except (OSError,ValueError,TimeoutError) as err:
                print('Final status unavailable',err,file=sys.stderr)
if __name__=='__main__':main()
