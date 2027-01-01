/* C-720 adapter. Only run in rec_idle. No settings sector writes, direct
 * register service, synthetic contact memory, or unguarded shutter path. */
static const u16 iso_number_table[18]={0,100,125,160,200,250,320,400,500,640,800,1000,1250,1600,1800,0,0,80};
static const u16 white_table[9]={0,3000,3700,4000,4500,5500,6500,7500,0xffff};
static int xl_supports(unsigned id){
    u32 need=0;
    if(!id || id>XL_WB_SAMPLE)return 0;
    if(id==XL_SHOOT)need=H_SHOOT|H_AF;
    if(id==XL_RAW || id==XL_SET_RAW || id==XL_EXIF || id==XL_SET_EXIF)need=H_RAW;
    if(id==XL_WB_SAMPLE || id==XL_WB || id==XL_SET_WB || id==XL_WB_LOCK || id==XL_NATIVE_WB)need=H_WB;
    if((id>=XL_AF_TUNE && id<=XL_DENSITY) || (id>=XL_SET_AF_TUNE && id<=XL_SET_DENSITY) ||
        (id>=XL_FOCUS_LOW && id<=XL_FOCUS_SAVED) || (id>=XL_FOCUS_MOVE && id<=XL_FOCUS_STORE))need=H_AF;
    if(id==XL_BULB || id==XL_SET_BULB || id==XL_ISO || id==XL_JPEG || id==XL_SET_ISO ||
        id==XL_SET_JPEG || id==XL_NATIVE_ISO || (id>=XL_AUTO_ISO && id<=XL_AUTO_MAX) ||
        (id>=XL_SET_AUTO_ISO && id<=XL_SET_AUTO_MAX))need=H_EXPOSURE;
    if((id>=XL_FLASH_TAP && id<=XL_FLASH_HOLD) || (id>=XL_SET_FLASH_TAP && id<=XL_SET_FLASH_HOLD))need=H_FLASH;
    return (M.caps&need)==need;
}
static void script_end(u32 rc){
    if(X.owned && HELD)M.shooting=PC_ABORT;
    WB_SAMPLE=0;X.status=rc;X.run=0;X.owned=0;X.wait=0;X.loaded=0;
}
static void script_start(void){
    if(!X.choice || X.run || M.pc || M.pending || M.picker || M.pressed || IN_FLIGHT || M.writing ||
       F.busy || F.down || M.waiting || !idle_safe()){X.status=XL_DENIED;return;}
    scan_scripts();
    if(!X.choice){X.status=XL_IO;return;}
    u32 c=FILES[X.choice-1].cluster,n=FILES[X.choice-1].blocks;
    hide();
    X.loaded=X.shots=X.wait=X.owned=X.line=X.printed=X.output=0;
    X.dial=DIAL;
    X.status=script_header(c,n);
    if(X.status)return;
    X.stamp=CLOCK;
    X.run=1;
}
static unsigned xl_native(unsigned id,unsigned v,unsigned second,unsigned *out){
    u32 r=1;
    if(!X.run || M.pc || DIAL!=X.dial || !idle_safe())return XL_CANCEL;
    switch(id){
    case XL_HAL:r=EXS_HAL_VERSION;break;
    case XL_MODEL:r=hal_model();break;
    case XL_CAPS:r=M.caps;break;
    case XL_RAM:r=VM->limit*4;break;
    case XL_TICKS:r=CLOCK;break;
    case XL_LIVE_VIEW:r=XTRUE;break;
    case XL_DIAL:r=DIAL;break;
    case XL_ZOOM:r=ZOOM;break;
    case XL_POSITION:r=POS;break;
    case XL_FOCUS_RESULT:r=M.focus_seen;break;
    case XL_SHOTS:r=X.shots;break;
    case XL_SHOOT:
        if(WB_SAMPLE || !shot_safe() || (CONTACT&PC_KEYS)!=PC_KEYS || M.pressed || IN_FLIGHT ||
           F.busy || F.active || M.waiting || STATE[17] || M.picker)return XL_DENIED;
        X.owned=1;X.stamp=CLOCK;begin_shot(1,0);break;
    case XL_ISO:r=iso_number_table[M.iso];break;
    case XL_RAW:r=hal_raw()?1+!!STATE[25]:0;break;
    case XL_JPEG:r=M.quality;break;
    case XL_WB:r=white_table[M.wb_mode];break;
    case XL_AUTO_ISO:r=M.extended;break;
    case XL_AUTO_MIN:r=iso_number_table[iso_id(M.lower)];break;
    case XL_AUTO_MAX:r=iso_number_table[iso_id(M.upper)];break;
    case XL_EXIF:r=M.exif;break;
    case XL_AF_TUNE:r=M.tune;break;
    case XL_AF_RETRY:r=!M.no_retry;break;
    case XL_AF_LABEL:r=M.indicator;break;
    case XL_BULB:r=STATE[29];break;
    case XL_MANUAL:r=F.enabled;break;
    case XL_COARSE:r=F.coarse;break;
    case XL_MAGNIFY:r=F.mag;break;
    case XL_PEAKING:r=F.peak;break;
    case XL_COLOR:r=F.color;break;
    case XL_AREA:r=F.area;break;
    case XL_DENSITY:r=F.density;break;
    case XL_THEME:r=M.theme;break;
    case XL_STOP_ROWS:r=M.stop;break;
    case XL_RECALL:r=M.recall;break;
    case XL_FLASH_TAP:case XL_FLASH_DOUBLE:case XL_FLASH_HOLD:r=key((id-XL_FLASH_TAP)*4);break;
    case XL_PC_LINK:r=M.pc;break;
    case XL_NATIVE_ISO:r=param_get(GLOBAL,10);break;
    case XL_NATIVE_WB:r=param_get(GLOBAL,13)|(param_get(GLOBAL,14)<<8);break;
    case XL_FOCUS_LOW:r=F.low;break;
    case XL_FOCUS_HIGH:r=F.high;break;
    case XL_FOCUS_ACTIVE:r=F.active;break;
    case XL_FOCUS_SAVED:r=F.saved;break;
    case XL_SLEEP:
        if(v>3600000)return XL_BAD;
        X.wait=v;X.stamp=CLOCK;break;
    case XL_SET_ISO:case XL_SET_AUTO_MIN:case XL_SET_AUTO_MAX:{
        u32 i=0;
        while(i<18 && iso_number_table[i]!=v)i++;
        if(i==18)return XL_BAD;
        if(id==XL_SET_ISO){M.iso=i;if(i!=14)M.std_iso=i;break;}
        if(!i || i==14)return XL_BAD;
        i=i==17?2:i+2;
        if(id==XL_SET_AUTO_MIN){if(i>M.upper)return XL_BAD;M.lower=i;}
        else{if(i<M.lower)return XL_BAD;M.upper=i;}
        break;
    }
    case XL_SET_RAW:if(v>2 || !set_mode(v!=0,v==2))return XL_DENIED;break;
    case XL_SET_JPEG:if(v>4)return XL_BAD;M.quality=v;break;
    case XL_SET_WB:{
        u32 i=0;
        while(i<8 && white_table[i]!=v)i++;
        if(i==8)return XL_BAD;
        u32 old=M.wb_mode;
        M.wb_mode=i?i-1:7;
        if(!choose_wb()){M.wb_mode=old;return XL_DENIED;}
        break;
    }
    case XL_SET_AUTO_ISO:if(v>1)return XL_BAD;M.extended=v;break;
    case XL_SET_EXIF:if(v>1)return XL_BAD;M.exif=v;break;
    case XL_SET_AF_TUNE:if(v>1)return XL_BAD;forget_af();M.tune=v;break;
    case XL_SET_AF_RETRY:if(v>1)return XL_BAD;forget_af();M.no_retry=!v;break;
    case XL_SET_AF_LABEL:if(v>1)return XL_BAD;M.indicator=v;break;
    case XL_SET_BULB:if(v>1)return XL_BAD;STATE[29]=v;paint();break;
    case XL_SET_MANUAL:
        if(v>1 || F.busy || M.writing || M.touched)return XL_DENIED;
        retire();clear_marks();F.enabled=v;break;
    case XL_SET_COARSE:if(v>1)return XL_BAD;F.coarse=v;break;
    case XL_SET_MAGNIFY:if(v>3)return XL_BAD;F.mag=v;break;
    case XL_SET_PEAKING:case XL_SET_COLOR:case XL_SET_AREA:case XL_SET_DENSITY:
        if(v>(id==XL_SET_COLOR?1:id==XL_SET_DENSITY?4:2))return XL_BAD;
        clear_marks();
        if(id==XL_SET_PEAKING)F.peak=v;
        if(id==XL_SET_COLOR)F.color=v;
        if(id==XL_SET_AREA)F.area=v;
        if(id==XL_SET_DENSITY)F.density=v;
        break;
    case XL_SET_THEME:if(v>1)return XL_BAD;M.theme=v;break;
    case XL_SET_STOP_ROWS:if(v>1)return XL_BAD;M.stop=v;break;
    case XL_SET_RECALL:if(v>1)return XL_BAD;M.recall=v;break;
    case XL_SET_FLASH_TAP:case XL_SET_FLASH_DOUBLE:case XL_SET_FLASH_HOLD:{
        if(v>KEY_IMAGE)return XL_BAD;
        u32 shift=4*(id-XL_SET_FLASH_TAP);
        M.swap=0x4b330000u|(bindings()&~(15u<<shift))|(v<<shift);break;
    }
    case XL_FOCUS_MOVE:
        if(!F.enabled || !F.active || !eligible() || !in_range(v) || F.fault || F.busy)return XL_DENIED;
        move_to(v);
        if(F.fault || (!F.busy && POS!=v))return XL_DENIED;
        break;
    case XL_FOCUS_ENABLE:
        if(v>1 || !F.enabled || F.busy)return XL_DENIED;
        if(!v){retire();clear_marks();}
        else if(!F.active){retire();F.dial=DIAL;toggle_focus();if(!F.active)return XL_DENIED;}
        break;
    case XL_FOCUS_STORE:
        if(v>1 || F.busy || (v && (!F.active || !eligible() || !in_range(POS))))return XL_DENIED;
        F.saved=v?POS:0;F.saved_zoom=v?ZOOM:0;break;
    case XL_WB_SAMPLE:
        if(v>1)return XL_BAD;
        M.last=M.serial;M.count=0;WB_SAMPLE=v;break;
    case XL_WB_LOCK:
        if(v>1 || (v && (!WB_SAMPLE || !lock_wb())))return XL_DENIED;
        WB_SAMPLE=0;
        if(!v)M.override=M.wb_mode=0;
        break;
    case XL_PRINT:X.output=v;X.printed=1;break;
    case XL_WORKSPACE:r=STREAM.lease.workspace;break;
    case XL_GENERATION:r=STREAM.lease.epoch;break;
    case XL_CACHE:r=STREAM.lease.cache;break;
    case XL_SCRATCH_READ:case XL_SCRATCH_WRITE:r=xl_scratch(&STREAM.lease,v,second,id==XL_SCRATCH_WRITE);break;
    default:return XL_ABI;
    }
    *out=r;
    return XL_MORE;
}
/* One preflight sector or one bounded VM slice per application turn. */
static u32 script_idle(u32 event){
    if(!X.run)return 0;
    if((event>>16)==0x0200 || event==0x04000040 || event==0x0202010f ||
       X.dial!=DIAL || M.pc || M.open){script_end(XL_CANCEL);return 0;}
    if(event!=0x03000109){
        if(event==0x04000020 || event==0x03000105 || event==0x04000060)STREAM.seen=1;
        return 0;
    }
    STREAM.seen=0;
    if(X.owned){
        if(IN_FLIGHT || M.pressed){
            if(CLOCK-X.stamp>=90*TIMER_HZ)script_end(XL_TIMEOUT);
            return 0;
        }
        if(M.shooting!=PC_DONE || M.save_rc){script_end(XL_SAVE_ERROR);return 0;}
        X.owned=0;X.shots++;
    }
    if(F.busy){
        if(CLOCK-F.started>=2*TIMER_HZ)script_end(XL_TIMEOUT);
        return 0;
    }
    if(!idle_safe() || F.fault || !valid_volume()){script_end(XL_CANCEL);return 0;}
    if(X.wait){
        u32 elapsed=(CLOCK-X.stamp)/(TIMER_HZ/1000);
        if(elapsed<X.wait){X.wait-=elapsed;X.stamp+=elapsed*(TIMER_HZ/1000);return 0;}
        X.wait=0;
    }
    if(STREAM.validate+1<STREAM.size){
        if(!xl_page(STREAM.validate))script_end(XL_IO);
        else STREAM.validate++;
        return 0;
    }
    u32 rc=xl_slice(VM);
    X.line=VM->line;
    if(rc)script_end(rc);
    return X.owned && M.pressed;
}
