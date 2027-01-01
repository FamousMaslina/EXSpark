/* Application owns configuration, saved position and input. Only the lens task
 * executes the position command. The focus task pairs release on and off.
 * Display scratch and diagnostics fit entirely inside the old USER spare. */
#define U32(a) (*(volatile u32 *)(a))
#define U16(a) (*(volatile u16 *)(a))
#define ZOOM U32(0xc011e4c0u)
#define POS U16(0xc00c50a0u)
#define CONTACT U32(0xc00c5574u)
#define DIAL U32(0xc00c558cu)
#define GLOBAL 0xc00c3000u
#define ACTIVE U32(0xc00c8e78u)
#define STOPPING U32(0xc00c8e74u)
#define DRIVE 0x02000108u
#define TAPS (TIMER_HZ*35/100)
#define TICKET 0x4d464331u
#define F (*(volatile struct focus *)0xc0123480u)
enum { NORMAL, STORED, LIMIT, FIRST, ERROR, MOVING, UNSUPPORTED };
struct focus {
    u32 enabled,coarse,mag,peak,active,zoom,position,low,high,saved,saved_zoom;
    u32 down,pending,stamp,dial,notice,busy,serial,started,target;
    u32 moving,waits,fault,hold,holds,last_event,singles,doubles;
    u32 frame,selector,scans,marks,last_scan,dirty,painting,drawn;
    u32 envelope[4],request[3],payload,send_result,wait_result;
    u32 notice_time,accepted,cancelled;
    u32 presents,repairs,clearing;
    u32 color,area,paint_color,paint_area;
    u32 density,paint_density,cursor,tally;
    u32 late,interrupts,deferred;
    u8 line[7][27],hud[2][7][27];
    union {
        struct { u32 mask[70],edges[2][70]; };
        u8 contour[2628];
    };

};
_Static_assert(0xc0123480u+sizeof(F)<=0xc01241f8u,"focus scratch");
_Static_assert(__builtin_offsetof(struct memory,spare)+0xc0122328u==0xc0123480u,"spare");
extern u32 tag_value(u32,u32,u32,u32);
extern int mf_post(u32,u32,volatile u32 *);
extern int mf_position(u32,volatile u32 *);
extern int mf_select(u32,u32,u32);
extern u32 idle_safe(void);
static const u8 scales[4][10]={"OFF","1.5X","2X","3X"};
static const u8 colors[2][10]={"WHITE","RED"};
static const u8 areas[3][10]={"LOW","MED","HIGH"};
static const u8 densities[5][10]={"DEFAULT","20%","50%","75%","100%"};
static const u8 peaks[3][10]={"OFF","LOW","HIGH"};
static u32 tag_at(u32 id,u32 i){return tag_value(GLOBAL,id,0,i);}
static int geometry(void){
    return F.zoom && F.zoom==ZOOM && F.dial==DIAL && (CONTACT&0x02000300u)==0x02000300u;
}
static int eligible(void){
    return geometry() && ACTIVE==1 && !STOPPING && !M.open && !STATE[1] &&
        (CONTACT&0x3000u)==0x3000u && U32(0xc00c73e8u)==1 && !F.hold &&
        !tag_at(0x8601,0) && !tag_at(0x8641,0) && !tag_at(0x8091,0) &&
        !tag_at(0x84e1,0) && tag_at(0x8372,0)==100;
}
static void retire(void){
    F.active=F.pending=F.down=F.notice=0;
}
static int in_range(u32 v){return v>=F.low && v<=F.high;}
static void move_to(u32 value){
    if(F.busy || F.fault || !eligible())return;
    if(!in_range(value)){F.notice=LIMIT;return;}
    if(value==POS){F.position=value;F.notice=NORMAL;return;}
    F.target=value;
    F.started=CLOCK;
    F.envelope[0]=TICKET;
    F.envelope[1]=++F.serial;
    F.envelope[2]=TICKET;
    F.envelope[3]=value;
    F.request[0]=(u32)F.envelope;
    F.request[1]=16;
    F.request[2]=0; /* nonblocking enqueue */
    F.waits=0;
    F.notice=MOVING;
    F.busy=1;
    int result=mf_post(GLOBAL,0x22d28e45u,F.request);
    F.send_result=result;
    if(result<0 && F.busy){F.fault=1;F.notice=ERROR;F.active=0;}
}
/* Called after the real 16-byte receive. An EXSpark message contains no
 * pointer to a caller frame and cannot consume an Olympus reply. */
void mf_worker(u32 token,u32 value){
    if(!F.busy || token!=F.serial || value!=F.target)return;
    if(F.enabled && F.active && !F.fault && CLOCK-F.started<TIMER_HZ &&
        eligible() && in_range(value) && POS==F.position){
        F.payload=6|(value<<16);
        F.moving=1;
        int rc=mf_position(GLOBAL,&F.payload);
        F.moving=0;
        if(rc || F.waits!=3 || POS!=value || !geometry())F.fault=1;
        if(!F.fault)F.position=value;
    }else F.fault=1;
    if(F.fault){F.active=0;F.notice=ERROR;}
    else F.notice=NORMAL;
    F.busy=0;
}
void mf_waited(int result){
    if(F.moving){
        F.wait_result=result;
        F.waits++;
        if(result<0)F.fault=1;
    }
}
/* Substitute the native PRESET selector only for this matched release.
 * Always use the same selector on up, even after UI teardown. */
#include "af.h"
int mf_release(u32 base,u32 mode,u32 on){
    u32 preset=on ? F.enabled && F.active && !F.fault && !F.busy &&
        geometry() && F.position==POS && in_range(POS) && U32(0xc00c73e8u)==1 &&
        !tag_at(0x8601,0) && !tag_at(0x8641,0) : F.hold;
    if(M.tune){if(on)af_down(!preset && mode==3);else af_up();}
    M.activity=on?(preset?4:mode==3?1:0):0;
    if(on && M.indicator)M.ticks[2]=CLOCK;
    int rc=mf_select(base,preset?5:mode,on);
    if(rc)M.activity=0;
    if(rc)forget_af();
    if(!rc){
        F.hold=preset && on;
        if(F.hold)F.holds++;
    }
    return rc;
}
static void toggle_focus(void){
    F.singles++;
    if(F.active || F.notice){retire();return;}
    if(F.busy || F.fault){F.notice=ERROR;return;}
    u32 z=ZOOM;
    F.zoom=z;
    if(!z || z>46 || !eligible()){F.notice=UNSUPPORTED;return;}
    /* Inner AF references only. Never extrapolate to the scan margins. */
    F.low=tag_at(0x1a,z-1);
    F.high=tag_at(0x4a,z-1);
    if(!F.low || F.low>=F.high || F.high>32767 || !in_range(POS) ||
        U16(0xc011e5a0u+2*(z-1))!=POS){F.notice=FIRST;return;}
    F.position=POS;
    F.active=1;
    if(F.saved_zoom==z && in_range(F.saved))move_to(F.saved);
}
static void clear_marks(void);
void mf_exit(void){
    forget_af();
    if(!F.enabled)return;
    F.pending=F.down=0;
    if((CONTACT&0x3000u)==0x3000u)retire();
    clear_marks();
}
/* The app exit path still calls mf_exit unconditionally. Only the
 * preview task can observe a matched release pause. */
void preview_stop(void){
    if(M.indicator){
        u32 stage=STAGE;
        if(stage==2 || stage==4)M.ticks[stage==2?1:5]=CLOCK;
    }
    if(!shutter_pause())mf_exit();
}
/* Return 1 consumes the event. Return 0 leaves W and the dispatcher intact. */
u32 mf_key(u32 e){
    if(!F.enabled || M.open)return 0;
    F.last_event=e;
    if(F.busy && CLOCK-F.started>=2*TIMER_HZ){F.fault=1;F.active=0;F.notice=ERROR;}
    if((F.active && !geometry()) || ((F.pending || F.down) && DIAL!=F.dial) ||
       e==0x02000103 || e==0x0202010f || e==0x0200000a || e==0x0200000b){
        retire();clear_marks();return 0;
    }
    if(!idle_safe()){
        F.pending=F.down=0;
        if((CONTACT&0x3000u)==0x3000u)retire();
        clear_marks();return 0;
    }
    if(F.pending && CLOCK-F.stamp>=TAPS){F.pending=0;toggle_focus();clear_marks();}
    if(e==DRIVE){
        if(F.down)return 1;
        if(F.pending){
            retire();clear_marks();F.doubles++;
            return 0; /* second real press enters Olympus 0x40047234 */
        }
        F.down=1;F.dial=DIAL;return 1;
    }
    if(e==DRIVE+0x10000u && F.down){
        F.down=0;F.pending=1;F.stamp=CLOCK;return 1;
    }
    if(e>>16==0x200)F.pending=F.down=0;
    if(!F.active)return 0;
    if(!F.busy && POS!=F.position){retire();clear_marks();return e==0x02000007 || e==0x02000008 || e==0x02000004;}
    if(e==0x02000007 || e==0x02000008 || e==0x02000004){
        if(!F.busy && !F.fault && eligible() && in_range(POS) && POS==U16(0xc011e5a0u+2*(F.zoom-1))){
            if(e==0x02000004){
                F.saved=F.position;F.saved_zoom=F.zoom;F.notice_time=CLOCK;F.notice=STORED;
            }else{
                u32 step=F.coarse?5:1;
                u32 dest=e==0x02000007?F.position-step:F.position+step;
                if(dest<F.low)dest=F.low;
                if(dest>F.high)dest=F.high;
                if(dest==F.position)F.notice=LIMIT;
                else move_to(dest);
            }
        }
        return 1;
    }
    return 0;
}
u32 mf_scale(u32 scale){
    if(scale!=100 || !F.active || !geometry() || F.fault || M.open ||
        !ACTIVE || STOPPING || (CONTACT&0x3000u)!=0x3000u)return scale;
    return F.mag==1?150:F.mag==2?200:F.mag==3?300:scale;
}

/* G[1408] is readiness, G[1409] is exit state. Olympus expects a
 * bit from AF even though PRESET posts no AF result. Accept only the
 * matched, settled MF hold. Never invent an AF result or alter readiness. */
u32 mf_can_capture(volatile u32 *g){
    u32 ready=g[1408];
    if(g[1411] || g[1414])return 0;
    if(ready!=13 && ready!=15){
        /* An early full press was withdrawn before the completion event.
         * Do not leave the UI waiting for the end of a nonexistent job. */
        if(ready==8 && !g[1412] && !(g[1409]&1)){g[1409]|=1;F.cancelled++;}
        return 0;
    }
    if(F.enabled && F.active && !F.busy && !F.fault && !F.moving &&
       F.hold && geometry() && F.zoom<=46 && g[1412]==1 &&
       !(CONTACT&0x3000u) && U32(0xc00c73e8u)==33 && U16(0xc00c73ecu)==5 &&
       POS==F.position && in_range(POS) && U16(0xc011e5a0u+2*(F.zoom-1))==POS &&
       !tag_at(0x8601,0) && !tag_at(0x8641,0)){
        F.accepted++;
        return 1;
    }
    /* Full was released before readiness, or focus became invalid.
     * With no shot outstanding allow the stock half-up handler to exit. */
    if(!(g[1409]&1)){g[1409]|=1;F.cancelled++;}
    return 0;
}
