/* Local opt-in link. While MF is disabled its unused raster
 * scratch can hold one 128 x 84 packed 2-bit luma frame in USER BSS.
 * No pointer to a stock buffer survives the preview callback. */
#define SNAP ((volatile u8 *)0xc0123580u)
_Static_assert(__builtin_offsetof(struct focus,line)<=256 &&
               sizeof(struct focus)>=256+2688,"preview scratch");
_Static_assert(__builtin_offsetof(struct memory,pc)==0xc0122594u-0xc0122328u,"pc link");
extern unsigned exs_input(unsigned,unsigned);
enum { PC_IDLE, PC_AF, PC_LOCK, PC_DOWN, PC_SAVE, PC_DONE, PC_MISS, PC_ABORT, PC_FAIL };
/* Stock 6af3c / 6b17c switch table. Include OK, arrows and Flash.
 * The cable and dial are intentionally separate from the key mask. */
#define PC_KEYS 0xf6f0f300u
#define HELD (M.shooting==PC_AF || M.shooting==PC_LOCK || M.shooting==PC_MISS)
#define IN_FLIGHT (HELD || M.shooting==PC_DOWN || M.shooting==PC_SAVE)
enum { LOCAL=1, EXPIRED, CHANGED, INTERRUPTED, BUSY_UI, UNSAFE, DENIED, BUSY_SHOT, NO_CORE, STOPPED };
static void reject(u32 reason){
    if(M.pending){
        M.pc_age=CLOCK-M.queued_at;M.reason=reason;
        M.result=2;M.complete=M.pending>>8;M.pending=0;
    }
}
static void pc_stop(void){
    M.streaming=0;M.frame_tick=0;reject(STOPPED);
}
void pc_menu_exit(void){M.picker=0;reject(CHANGED);}
void pc_cancel(void){
    if(HELD)M.shooting=PC_ABORT;
    M.picker=0;reject(INTERRUPTED);pc_stop();
}
void pc_pause(void){
    if(X.run && !X.owned)script_end(XL_CANCEL);
    if(IN_FLIGHT)pc_stop();
    else pc_cancel();
}
static int local_key(u32 event){
    return (event>>24)==2 || event==0x04000040;
}
void pc_local(u32 event){
    if(X.run && ((event>>16)==0x0200 || event==0x04000040))script_end(XL_CANCEL);
    if(local_key(event)){
        if(M.pending){M.pc_event=event;reject(LOCAL);}
        if(HELD)M.shooting=PC_ABORT;
        if(M.picker)M.picker=1;
    }
}
void pc_return(void){
    if(HELD || M.shooting==PC_DOWN)M.shooting=PC_FAIL;
    M.pressed=0;
}
static int physical_ok(void){
    return (M.pc || (X.run && X.owned)) && M.dial_pc==DIAL && (CONTACT&PC_KEYS)==PC_KEYS &&
           CLOCK-M.started_pc<12*TIMER_HZ;
}
extern u32 switch_read(u32,u32);
u32 pc_contact(u32 base,u32 key){
    u32 up=switch_read(base,key);
    if(!HELD)return up;
    if(!up || !physical_ok()){M.shooting=PC_ABORT;return up;}
    return 0;
}
static int link_live(void){
    return M.pc && !M.pressed && !IN_FLIGHT && ACTIVE==1 && !STOPPING && STATE[6]==1 && !F.enabled &&
           DIAL-1<6 && !STATE[1] && (CONTACT&0x3000u)==0x3000u;
}
/* Zero response on bad protocol is never treated as an acknowledgement.
 * No file, queue, focus or display function is called from USB. */
static u32 context(void){
    if(M.picker)return M.picker==1?255:128+(M.picker&127);
    return M.open?1+(M.tab<<4)+M.selected:0;
}
void pc_command(u32 request,u32 *out,u32 expected){
    u32 op=request&255,id=request>>8,rc=0;
    if(op){
        if(!M.pc)rc=1;
        else if(op==2){if(HELD)M.shooting=PC_ABORT;pc_stop();}
        else if(op==1){
            if(!link_live() || M.writing)rc=2;
            else {M.frame_tick=0;M.streaming=1;}
        }
        else if(op>20 || !id)rc=3;
        else if(id==M.submitted)rc=4;
        else if(id<M.submitted || M.pending)rc=2;
        else if(HELD && (op==13 || (op==12 && M.shooting!=PC_AF && !M.wanted && physical_ok()))){
            M.submitted=id;
            if(op==13)M.shooting=PC_ABORT;
            else{M.shot_id=id;M.wanted=1;}
            M.expected=M.reason=M.pc_event=M.pc_age=0;M.result=0;M.complete=id;
        }
        else if(!link_live() || op==13 || M.picker==1 || ((op>=14 && op!=19)!=(M.picker>=4)) || expected!=context() || M.editing)rc=2;
        else{
            M.queued_at=CLOCK;
            M.expected=expected;M.dial_pc=DIAL;
            M.reason=M.pc_age=M.pc_event=0;
            M.submitted=id;
            M.pending=request;
        }
    }
    out[0]=0x32553743; /* C7U2 */
    out[1]=63; /* status, packed view, bounded menu */
    out[2]=rc;out[3]=M.pc;out[4]=M.pending;out[5]=M.submitted;
    out[6]=M.complete;out[7]=M.result|(M.shooting<<8)|((M.save_rc&65535)<<16);
    out[8]=M.seq;
    out[9]=link_live() && !M.writing && M.frame_tick &&
           CLOCK-M.frame_tick<TIMER_HZ?M.frame_tick:0;
    out[10]=M.pc_event;out[11]=M.pending?CLOCK-M.queued_at:M.pc_age;
    out[12]=M.reason|((!!M.fault)<<6)|(M.pressed<<7)|(M.expected&256)|(M.focus_seen<<9)|(M.menu_exit<<13)|(M.editing<<15)|((U32(GLOBAL+1070*4)&65535)<<16);
    out[13]=M.picker?(0x80000000u|M.picker):M.open && !M.editing?1+(M.tab<<8)+(M.selected<<16):0;
    out[14]=M.picker?M.value:M.open?M.panel_seq:M.shot_id;
    out[15]=M.iso|(M.extended<<8)|(M.lower<<16)|(M.upper<<24);
}
void pc_frame(u32 selector){
    if(!M.streaming || !link_live() || M.writing || F.dirty || F.painting ||
       (selector!=0x401 && selector!=0x402) ||
       U16(0xc00c8e90u)!=640 || U16(0xc00c8ea6u)!=selector)return;
    u32 rows=U16(0xc00c8e92u);
    if(rows!=420 && rows!=504)return;
    M.writing=1;
    if(!link_live() || !M.streaming){M.writing=0;return;}
    u32 tick=CLOCK;
    M.seq++;M.frame_tick=0;M.touched=1;
    const volatile u8 *src=(const volatile u8 *)(selector==0x401?0xc0eb1500u:0xc0f4ed00u);
    volatile u8 *dst=SNAP;
    for(u32 y=0;y<84;y++){
        for(u32 x=0;x<640;x+=20)
            *dst++=(src[x]>>6)|((src[x+5]>>6)<<2)|((src[x+10]>>6)<<4)|(src[x+15]&192);
        src+=rows==420?3200:3840;
    }
    if(link_live() && M.streaming && U16(0xc00c8ea6u)==selector &&
       U16(0xc00c8e92u)==rows)M.frame_tick=tick;
    M.streaming=0;M.writing=0;
}
/* Only rec_idle accepts the heartbeat. The wait adapter can provide
 * one after the native queue drain. No stock event is repurposed. */
static int shot_safe(void){
    return !M.open && !M.picker && !M.writing && !STATE[29] &&
        !tag_at(0x8601,0) && !tag_at(0x8641,0) && !tag_at(0x84e1,0) &&
        !U32(0xc0121b94u) && !U32(0xc00e2bf0u);
}
static void begin_shot(u32 wanted,u32 id){
    M.started_pc=CLOCK;M.dial_pc=DIAL;
    M.wanted=wanted;M.shot_id=id;
    M.menu_exit=M.fault=M.save_rc=M.shot_row=M.focus_seen=M.frame_tick=M.streaming=0;
    M.shooting=PC_AF;M.pressed=1;M.result=0;
}
u32 pc_idle(u32 event){
    if(X.run)return script_idle(event);
    u32 req=M.pending;
    if(!req)return 0;
    u32 op=req&255;
    if(!M.pc_event || local_key(event))M.pc_event=event;
    M.pc_age=CLOCK-M.queued_at;
    if(local_key(event))reject(LOCAL);
    else if(M.pc_age>=TIMER_HZ)reject(EXPIRED);
    else if(M.dial_pc!=DIAL || (M.expected&255)!=context() || M.picker)reject(CHANGED);
    else if(event!=0x03000109)return 0; /* deliver housekeeping unchanged */
    else if(M.editing || M.aim || M.waiting || STATE[17])reject(BUSY_UI);
    else if(!link_live() || !idle_safe() || (CONTACT&PC_KEYS)!=PC_KEYS)reject(UNSAFE);
    else if(M.pc && M.pending==req){
        M.result=2;M.reason=DENIED;
        if(op==3 && !M.open){STATE[19]=DIAL;M.menu_exit=0;exs_input(6,0);M.result=M.open?0:2;M.reason=NO_CORE;}
        else if((op==19 || (op==10 && !M.iso)) && !M.open){
            M.picker=1;STATE[24]=op==19?600:1;M.result=0;
        }
        else if((op==11 || op==12) && shot_safe() && M.pending==req && M.dial_pc==DIAL)
            begin_shot(op==12,req>>8);
        else if(op==9 && M.open){hide();M.result=0;}
        else if(op>=4 && op<=8 && M.open){
            u32 row=shown_row(M.selected)->op;
            if(op!=4 || row==ISO_OP || row==HIGH_OP || row==JPEG_OP ||
               row==EXT_OP || row==MIN_OP || row==MAX_OP || row==EXIF_OP || row==CLOSE_OP){
                exs_input(0,0x02000000u+op);M.result=0;
            }else M.result=3;
        }
        if(!M.result)M.reason=0;
        else if(op==11 || op==12)M.reason=BUSY_SHOT;
        M.complete=req>>8;
        M.pending=0;
    }
    return M.pressed;
}

/* Called at the application wait boundary or after a finite timeout.
 * Never enqueue a held key. */
u32 pc_poll(u32 caller,u32 page){
    if(caller==0x40043661)return (X.run || M.pending) && !M.picker?0x03000109u:0;
    if(caller==0x400381ce){
        if(!M.picker || !M.pc)return 0;
        if(!page || page!=U32(GLOBAL+1167*4) || U32(page)!=0x40841f00u){
            M.picker=1;reject(CHANGED);return 0;
        }
        u32 row=U16(page+12),req=M.pending,op=req&255;
        int iso=row-30u<4,wb=row-46u<5;
        if(row>14 && row-30u>=27){
            M.picker=1;reject(CHANGED);return 0;
        }
        /* The two tabs use 128 and 129. 0 and 1 mean closed and transitioning. */
        u32 val=0;
        if(row==4 || iso)val=param_get(GLOBAL,10);
        if(row==12 || wb)val=param_get(GLOBAL,13)|(param_get(GLOBAL,14)<<8);
        if(req && M.value!=val)reject(CHANGED);
        M.value=val;
        M.picker=row<4?row+128:row;
        if(!req || req!=M.pending)return 0;
        M.pc_age=CLOCK-M.queued_at;
        if(M.pc_age>=TIMER_HZ){reject(EXPIRED);return 0;}
        if((M.expected&255)!=context() || M.dial_pc!=DIAL){reject(CHANGED);return 0;}
        if(!link_live() || !idle_safe() || (CONTACT&PC_KEYS)!=PC_KEYS){
            reject(UNSAFE);return 0;
        }
        /* Back exits a tab, otherwise LEFT. Olympus commits while scrolling. */
        if(op==20)op=row<4?16:17;
        /* 40841f00. Delegate boundaries and wrap to the native table.
         * Block entry to Card, Setup and untracked nested dialogs. */
        int ok=op>=14 && op<=18 && !(op==18 &&
            (row==2 || row==3 || row==7 || row==9 || row==10 || row==45));
        if((op==14 || op==15) && wb && M.override)ok=0;
        if(!ok){reject(DENIED);return 0;}
        if(!M.pc || M.pending!=req)return 0;
        M.pc_event=op==14?0x02000005:op==15?0x02000006:op==16?0x02000004:op==17?0x02000007:0x02000008;
        M.picker=1;M.result=0;M.complete=req>>8;M.pending=0;
        return M.pc_event;
    }
    if(!M.pressed)return 0;
    if(HELD){
        if(!physical_ok())M.shooting=PC_ABORT;
        else if(U32(0xc00e2bf0u) || U32(0xc0121b90u))M.shooting=PC_ABORT;
        else if(M.fault || M.focus_seen>=8 || U32(GLOBAL+1414*4))M.shooting=PC_FAIL;
        else if((M.focus_seen==2 || M.focus_seen==3) && U32(GLOBAL+1408*4)==7 && HELD){
            M.shooting=M.focus_seen==2?PC_LOCK:PC_MISS;
            if(M.wanted && (M.pc || (X.run && X.owned)) && HELD && physical_ok()){
                M.shooting=PC_DOWN;
                return 0x02000101;
            }
        }
        if(HELD)return 0;
    }
    M.pressed=0;
    return 0x02010100;
}
void pc_saved(u32 row,u32 status){
    if(M.shooting!=PC_SAVE || row!=M.shot_row)return;
    M.save_rc=status;
    M.shooting=status?PC_FAIL:PC_DONE;
}

/* Each Olympus ring holds pairs of words. Native 2770c and 277bc use
 * byte offsets 0,4,8,12,14 for head, tail, base, capacity and count.
 * Inspect only small snapshots made of known display notifications.
 * Any unknown event, local action, cable or malformed ring goes first. */
static int pc_background(u32 ring){
    u32 count=U16(ring+14);
    if(!count)return 1;
    u32 base=U32(ring+8),head=U32(ring),capacity=U16(ring+12);
    if(count>8 || count>capacity || capacity>256 || base<0xc0000000u ||
       base>0xc1000000u-capacity*8 || (base&3) || ((head-base)&7) ||
       head-base>=capacity*8)return 0;
    for(u32 i=0;i<count;i++){
        u32 event=U32(head);
        if(event!=0x04000020u && event!=0x03000105u && event!=0x04000060u)return 0;
        head+=8;
        if(head==base+capacity*8)head=base;
    }
    return head==U32(ring+4) && U16(ring+14)==count;
}
u32 pc_turn(u32 caller,u32 page){
    if(caller==0x40043661u){
        if((!M.pending && !X.run) || M.picker)return 0;
        if(X.run && !STREAM.seen)return 0; /* one turn per notification or timeout */
    }else if(caller==0x400381ceu){
        if(!M.picker)return 0;
    }else if(caller!=0x4004cc26u || !M.pressed)return 0;
    if(M.pending && CLOCK-M.queued_at>=TIMER_HZ)reject(EXPIRED);
    if(!pc_background(GLOBAL+61*4) || !pc_background(GLOBAL+57*4))return 0;
    if(M.pending)M.expected|=0x100;
    return pc_poll(caller,page);
}
