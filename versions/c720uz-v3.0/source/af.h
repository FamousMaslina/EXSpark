/* EXS AF Tune 1.0. Only rec release mode 3 can arm the worker.
 * Nothing from a previous sweep is used as a score or lock result. */
#define AF_OUT 0xc00c73f0u
#define STAGE U32(0xc0121b94u)
#define ABORT_AF (U32(0xc00e2bf0u) || U32(0xc0121b90u) || (CONTACT&0x1000u))
#define TRACK46 U16(0xc011e5fau)
_Static_assert(__builtin_offsetof(struct memory,tune)==168,"tune control");
_Static_assert(__builtin_offsetof(struct memory,retrying)==200,"retry guard");

_Static_assert(__builtin_offsetof(struct memory,af_trace)==268,"AF diagnostic");
/* Diagnostic bits for the last release. No control decision reads them. */
enum {
    AF_STOCK=1u<<0,
    AF_ELIGIBLE=1u<<1,
    AF_LOCAL=1u<<2,
    AF_RETRY=1u<<3,
    AF_ACCEPT=1u<<4,
    AF_REJECT=1u<<5,
    AF_PENDING=1u<<6,
    AF_READY=1u<<7,
    AF_SAVED=1u<<8,
    AF_PAUSE_PREP=1u<<9,
    AF_PAUSE_RESULT=1u<<10,
    AF_LOST=1u<<11,
};

static int tele_base(void){
    return M.tune && !M.open && !STATE[1] &&
        !F.enabled && !F.active && !F.busy && !F.fault && !F.hold &&
        DIAL==2 && ZOOM==46 && (CONTACT&0x02000300u)==0x02000300u &&
        TRACK46==POS;
}
static int tele_context(void){
    return tele_base() && POS>=293 && POS<=527;
}
static int tele(void){return ACTIVE==1 && !STOPPING && tele_context();}
static void forget_af(void){
    if(M.seed || M.confirmed || M.armed)M.af_trace|=AF_LOST;
    M.seed=M.confirmed=M.armed=0;
}
/* During normal release the preview task stops briefly. Keep only the
 * specific value needed across this boundary. Never authorize a search
 * here. The next down still requires a fully resumed, matching view. */
static int shutter_pause(void){
    if(!M.tune || (CONTACT&0x1000u) || U32(0xc0121b90u) || !tele_context())return 0;
    u32 stage=STAGE;
    if(stage==2 && M.seed==POS && !M.armed && !M.confirmed &&
       CLOCK-M.stamp_af<8*TIMER_HZ){
        M.af_trace|=AF_PAUSE_PREP;
        return 1;
    }
    if(stage==4 && !M.seed && !M.armed && M.confirmed==POS && !M.fault &&
       !U32(0xc00e2bf0u) && U32(0xc0121b9cu)==0x300 &&
       U32(0xc00c73ecu)==0x03000003u){
        M.af_trace|=AF_PAUSE_RESULT;
        return 1;
    }
    return 0;
}
void af_idle(u32 keycode){
    if(M.seed && (!tele() || CLOCK-M.stamp_af>=8*TIMER_HZ ||
        ((keycode>>16)==0x0200 && keycode!=0x02000100u)))forget_af();
}
static void af_down(u32 normal){
    u32 old=M.seed;
    u32 prep=M.af_trace&AF_PAUSE_PREP;
    forget_af();
    M.af_trace=AF_STOCK|(old?prep:0);
    /* Allow a full native sweep to learn from the measured 545 entry.
     * Starting in the margin never qualifies as a shortcut. */
    if(normal && (tele() || (ACTIVE==1 && !STOPPING && tele_base() && POS==545)) && STAGE==3 && !(CONTACT&0x1000u) && U32(0xc00c73e8u)==1 &&
        !tag_at(0x8601,0) && !tag_at(0x8641,0) && !tag_at(0x8091,0) &&
        !tag_at(0x84e1,0) && tag_at(0x8372,0)==100){
        M.armed=1;
        if(tele() && old==POS && CLOCK-M.stamp_af<8*TIMER_HZ){M.armed=old;M.af_trace|=AF_ELIGIBLE;}
    }
}
/* Commit only after the release coordinator has finished phase 4.
 * A matching half-up must follow before a subsequent down can use it. */
void af_ready(u32 status){
    if(M.shooting==1 && M.focus_seen==1){
        u32 result=U32(0xc0121b9cu), worker=U32(0xc00c73ecu);
        /* Only the completed low-contrast reply is eligible without lock.
         * Preserve all three checks for host diagnostics on any other exit. */
        u32 flags=(!!status)|((result!=0x300)<<1)|((worker!=0x03000003u)<<2);
        M.focus_seen=!flags?2:!status && result==0x202 && worker==0x02020003u?3:8|flags;
    }
    if(M.indicator)M.ticks[6]=CLOCK;
    if(!status && M.confirmed && M.confirmed==POS && tele_context() && !ABORT_AF &&
       U32(0xc0121b9cu)==0x300 && U32(0xc00c73ecu)==0x03000003u){
        M.af_trace|=AF_READY;
        M.stamp_af=CLOCK;
        M.confirmed=POS|0x10000u;
    }else M.confirmed=0;
}
static void af_up(void){
    if(tele() && M.confirmed==(POS|0x10000u) && (CONTACT&0x3000u)==0x3000u &&
       CLOCK-M.stamp_af<8*TIMER_HZ){M.seed=POS;M.af_trace=(M.af_trace&~AF_PAUSE_PREP)|AF_SAVED;}
    else M.seed=0;
    M.armed=M.confirmed=0;
}
void af_begin(volatile u8 *req){
    M.shortcut=M.retrying=M.fault=M.samples=M.early=0;
    if(M.indicator)M.ticks[3]=CLOCK;
    if(!M.armed)return;
    if(!(tele() || (M.armed==1 && ACTIVE==1 && !STOPPING && tele_base() && POS==545)) || STAGE!=3 || req[0]!=1 || U32(req+20)!=AF_OUT ||
       U32(0xc00c73e8u)!=9 || U32(0xc00c73ecu)!=3 || (CONTACT&0x1000u)){
        M.armed=0;return;
    }
    M.started=CLOCK;
}
/* Only the native midpoint branch enters here. Temporarily shorten the
 * first excursion by five or six observed coarse steps. Restore the original
 * margins before the first score dispatch, including on the retry path. */
void af_start(volatile u8 *ctx){
    if(M.armed!=POS || !tele() || M.retrying || M.fault || ABORT_AF ||
       POS<380 || POS>450 || U16(ctx+546)!=POS || U16(ctx+526)!=293 ||
       U16(ctx+528)!=527 || U16(ctx+542)!=263 || U16(ctx+544)!=557)return;
    u32 lock=POS;
    M.shortcut=lock;
    M.activity=2;
    M.af_trace|=AF_LOCAL;
    /* Leave at least 37 counts for the approach. After the three
     * nine-count steps both starts meet the original 14-count grid. */
    if(lock<410)U16(ctx+542)=lock<384?333:347;
    else U16(ctx+544)=lock>436?487:473;
}
void af_bounds(volatile u8 *ctx){
    if(!M.shortcut)return;
    U16(ctx+542)=263;
    U16(ctx+544)=557;
}
void af_wait_result(int rc){
    if((M.armed || M.shooting==1) && rc<0)M.fault=1;
}
/* Only consecutive fresh native score visits from the first sweep.
 * Repositioning skips an index. Never inspect the stale end rows. */
void af_sample(volatile u8 *ctx){
    if(!M.shortcut)return;
    u32 i=U16(ctx+520);
    if(i!=M.samples+1 || i>10 || U32(ctx+456)!=AF_OUT)return;
    M.scores[i-1]=U32(ctx+460);
    M.samples=i;
    /* Stop only after crossing the prior lock. A flat local response
     * cannot pass the two-sided test. Drain the current native move. */
    if(i>=6 && !M.early && !M.fault && !ABORT_AF){
        u32 p=U16(AF_OUT+240+20*i),lo=~0u,hi=0,local=0;
        if(M.shortcut<410?p<=M.shortcut+18:p+18>=M.shortcut)return;
        for(u32 j=0;j<i;j++){
            u32 v=M.scores[j];
            u32 at=U16(AF_OUT+260+20*j);
            if(at+18>=M.shortcut && at<=M.shortcut+18 && v>local)local=v;
            if(v<lo)lo=v;
            if(v>hi)hi=v;
        }
        if(!lo || hi-lo<=(hi>>5) || hi>local)M.early=1;
    }
}
static int strong_peak(void){
    u32 peak=0,rival=0,left=0,right=0;
    if(M.samples<5 || M.samples>10 || POS+18<M.shortcut || POS>M.shortcut+18)return 0;
    for(u32 j=0;j<M.samples;j++){
        u32 pos=U16(AF_OUT+260+20*j),v=M.scores[j];
        if(!v || pos<263 || pos>557)return 0;
        if(pos+18<POS || pos>POS+18){
            if(pos<POS)left=1;else right=1;
            if(v>rival)rival=v;
        }else if(v>peak)peak=v;
    }
    return left && right && peak>rival && peak-rival>(peak>>5);
}
/* 0x2700 is a native no-lock. The selector sends a single reply after
 * teardown. Never retry a cancellation, a failed wait or an unknown rc. */
u32 af_finish(u32 rc){
    if(M.shooting==1 && rc && rc!=0x2700)M.fault=1;
    if(M.indicator)M.ticks[4]=CLOCK;
    if(M.early && M.shortcut && !rc)rc=0x2700;
    M.early=0;
    if(!M.armed){
        if(!rc && (M.shortcut || M.retrying))rc=0x2700;
        M.shortcut=M.retrying=0;
        return rc;
    }
    u32 bytes=U16(AF_OUT+4);
    int complete=tele() && !ABORT_AF && !M.fault && STAGE==3 &&
        CLOCK-M.started<5*TIMER_HZ && U16(AF_OUT+6)==1 &&
        bytes>=60 && bytes<=960 && U16(AF_OUT+220+bytes)==POS;
    if(M.shortcut && complete && (!rc || rc==0x2700) && (rc || !strong_peak())){
        /* AUTO permits one full search after at most 24 local rows.
         * Never report a doubtful shortcut as a successful lock. */
        if(M.no_retry || bytes>480 || CLOCK-M.started>=3*TIMER_HZ){
            M.af_trace|=AF_REJECT;
            M.shortcut=M.armed=M.retrying=0;
            return 0x2700;
        }
        M.shortcut=0;
        M.activity=3;
        M.af_trace|=AF_RETRY;
        M.retrying=1;
        M.armed=1;
        M.started=CLOCK;
        return rc;
    }
    if((M.shortcut || M.retrying) && !complete && !rc)rc=0x2700;
    if(!rc && complete){
        /* A fallback may focus correctly on a new subject. Require a
         * separate clean stock confirmation before the next shortcut. */
        if(!M.retrying && POS>=380 && POS<=450)M.confirmed=POS;
        M.af_trace|=M.shortcut?AF_ACCEPT:AF_PENDING;
    }else M.af_trace|=AF_REJECT;
    M.shortcut=M.armed=M.retrying=0;
    return rc;
}

/* Only the optional AF label enables observation. The final fields
 * are the most recent request/reply for each stage and selector. */
void timing_reset(void){
    if(M.shooting==1)M.focus_seen=1;
    if(!M.indicator)return;
    for(u32 i=0;i<32;i++)M.ticks[i]=0;
    M.ticks[0]=CLOCK;
}
void timing_exchange(u32 code,u32 end){
    if(!M.indicator)return;
    u32 stage=STAGE;
    if(stage!=2 && stage!=4)return;
    if(stage==2 && !end)M.ticks[7]=(M.ticks[7]<<4)|(code<15?code:15);
    u32 slot=code==1?0:code==2?1:code==11?2:code==12?3:code==13?4:5;
    M.ticks[(stage==2?8:20)+2*slot+end]=CLOCK;
}
