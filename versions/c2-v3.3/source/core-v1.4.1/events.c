#include "internal.h"
extern const ex_api api;
extern void ex_cleanup(unsigned);
static int set_exposure(const ex_request *r){
    static const unsigned iso[]=ISO_VALUES;
    static const int16_t stops[]={-40,-32,-25,-20,-16,-13,-10,-8,-6,-5,-4,3,4,5,6,8,10,13,15,20,25,30,40,
        50,60,80,100,125,160,200,250,320,400,500,650,800,1000};
    extern uint32_t quotient(uint32_t,uint32_t);
    if(!(UI.snapshot.flags&EXS_STATE_PHOTO) || UI.snapshot.flags&EXS_STATE_METERED ||
       UI.binding[RAW_BUSY] || UI.cursor || UI.shot.edit || UI.snapshot.mode!=15)return EX_BUSY;
    if(r->mode>3 || (r->iso && UI.iso_disabled))return EX_INVALID;
    unsigned sel=0,i=UI.experimental?0:3;
    unsigned count=HIGH_ISO?14:6;
    while(sel<count && iso[sel]!=r->iso)sel++;
    unsigned end=UI.experimental?37:36;
    for(;i<end;i++){
        int n=stops[i];
        if((n<0?(unsigned)-n*100000:quotient(1000000+n/2,n))==r->shutter_us)break;
    }
    unsigned f=r->aperture_x10;
    if(sel==count || i==end || (f!=28 && f!=56 && f!=90))return EX_INVALID;
    UI.shot.mode=r->mode;UI.shot.field=r->mode==EX_S;
    UI.shot.value[0]=f==28?0:f==56?1:2;UI.shot.value[1]=i;
    UI.binding[ISO_REQUEST]=sel;UI.binding[SHOT_IRIS]=f==28?0:f;
    *(volatile uint32_t *)(UI.binding+SHOT_US)=r->shutter_us;UI.binding[SHOT_MODE]=r->mode;
    RT.events|=EX_BIT(EX_SETTINGS);
    return EX_OK;
}
static int config(unsigned op,ex_value *v){
    if(!v->key || v->key>65535)return EX_INVALID;
    unsigned key=v->key|(RT.app_id<<16);
    ex_value *entry=0;
    for(unsigned i=0;i<4;i++){
        if(RT.prefs[i].key==key){entry=RT.prefs+i;break;}
        if(!RT.prefs[i].key)entry=RT.prefs+i;
    }
    if(op==EX_READ_CONFIG){
        if(!entry || !entry->key)return EX_STALE;
        *v=*entry;v->key&=65535;return EX_OK;
    }
    if(!entry)return EX_SPACE;
    if(work()->catalog.valid!=3 || work()->catalog.phase!=4 || UI.snapshot.mode!=1 ||
       UI.flushing || UI.scan)return EX_BUSY;
    if(op==EX_RESET_CONFIG)*entry=(ex_value){0};
    else{
        if(v->type>EX_STRING || v->length>24 || (v->type!=EX_STRING && v->length!=4))return EX_INVALID;
        if(v->type==EX_BOOL && (v->bytes[0]|v->bytes[1]|v->bytes[2]|(v->bytes[3]>>1)))return EX_INVALID;
        *entry=*v;entry->key=key;
    }
    library_change();
    return EX_PENDING;
}
int ex_control(uint32_t op,void *arg,uint32_t bytes){
    unsigned owner=RT.app_id;
    if(owner>=8)return EX_INVALID;
    if(op==EX_CANCEL_TIMER){RT.due[owner]=0;return EX_OK;}
    if(op==EX_UNSUBSCRIBE){RT.mask[owner]=0;return EX_OK;}
    if(op==EX_LAST_ERROR)return RT.last_error;
    if(op==EX_TRIGGER || op==EX_GET_MV || op==EX_TIME_MS)return EX_UNSUPPORTED;
    if(!arg)return EX_INVALID;
    if(op==EX_SET_EXPOSURE)return bytes==sizeof(ex_request)?set_exposure(arg):EX_INVALID;
    if(op>=EX_READ_CONFIG && op<=EX_RESET_CONFIG)return bytes==sizeof(ex_value)?config(op,arg):EX_INVALID;
    if(op==EX_DELAY){
        ex_timer *t=arg;
        if(bytes!=sizeof(*t) || t->delay>=0x800000 || t->period>=0x800000)return EX_INVALID;
        RT.due[owner]=RT.ticks+(t->delay?t->delay:1);
        if(!RT.due[owner])RT.due[owner]=1;
        RT.interval[owner]=t->period;
        return EX_PENDING;
    }
    if(op==EX_DEBUG){
        if(!bytes || bytes>19)return EX_INVALID;
        char *d=RT.trace[RT.cursor++&7];
        for(unsigned j=0;j<bytes;j++)d[j]=((char *)arg)[j];
        d[bytes]=0;return EX_OK;
    }
    if(bytes!=4)return EX_UNSUPPORTED;
    unsigned *v=arg;
    if(op==EX_SUBSCRIBE){RT.mask[owner]=*v;return EX_OK;}
    if(op==EX_GET_TICK){*v=RT.ticks;return EX_OK;}
    if(op==EX_SET_SLOT){
        unsigned n=*v;
        if(!UI.armed || UI.scan || UI.flushing || UI.binding[RAW_BUSY])return EX_BUSY;
        struct slot_state *s=&work()->slot_state;
        if(!n || n>4)return EX_INVALID;
        if(n==UI.armed)return EX_OK;
        if(!(s->available&(1u<<(n-1))))return EX_SPACE;
        s->available^=(1u<<(UI.armed-1))|(1u<<(n-1));
        UI.armed=n;raw_badge[4]='0'+n;
        *(volatile uint32_t *)(UI.binding+380)=s->slots[n-1];
        return EX_OK;
    }
    if(op==EX_SET_SAVE){
        if(*v!=(unsigned)EX_CANCEL || UI.binding[RAW_BUSY])return EX_INVALID;
        RT.flags|=1;return EX_PENDING;
    }
    if(op==EX_SET_RAW){
        if(*v>1)return EX_INVALID;
        if(UI.flushing || UI.scan || work()->catalog.phase!=4 || UI.binding[RAW_BUSY])return EX_BUSY;
        if(*v!=!!UI.armed)raw_toggle(0);
        return UI.scan?EX_PENDING:EX_OK;
    }
    return EX_UNSUPPORTED;
}
/* Timers use the foreground counter. A tick does not imply one ms.
 * Keep registration state in Tier 1. Code addresses belong to this call only. */
static int diagnostics(const ex_api *a,const ex_event *e,void *state){
    (void)state;
    if(e->event==EX_START){
        unsigned mask=EX_BIT(EX_PUBLICATION);
        return a->call(EX_SUBSCRIBE,&mask,4);
    }
    if(e->event==EX_PUBLICATION)return a->call(EX_DEBUG,"STILL PUBLISHED",15);
    return EX_OK;
}
static const ex_app observer={sizeof(ex_app),EXSAPI_VERSION,1,EX_BIT(EX_EVENTS),4096,1,
    "Diagnostics","EXSpark",diagnostics,0};
static void deliver(unsigned event,unsigned value){
    ex_event data={.event=event,.tick=RT.ticks,.value=value};
    int result=observer.handler(&api,&data,observer.state);
    if(result<0)RT.last_error=result;
}
void lifecycle(unsigned event){
    RT.ticks+=(UI.snapshot.ticks-RT.ticks)&0xffffff;
    RT.app_id=1;
    if(!(RT.apps&APP_CONSOLE)){
        if(RT.running){deliver(EX_STOP,0);ex_cleanup(1);RT.running=RT.mask[1]=RT.due[1]=0;}
        return;
    }
    if(!RT.running){
        if(ex_compatible(&api,&observer)!=EX_OK)return;
        RT.app_limits[1]=observer.budget;RT.running=1;
        RT.photos=((struct loader *)UI.volume)->pool.photos;
        deliver(EX_INIT,0);deliver(EX_START,0);
    }
    unsigned flags=RT.events;
    RT.events=0;
    if(RT.mode!=UI.snapshot.mode)flags|=EX_BIT(UI.snapshot.mode==1?EX_PLAY_ENTER:EX_PLAY_EXIT);
    unsigned photos=((struct loader *)UI.volume)->pool.photos;
    if(RT.photos!=photos)flags|=EX_BIT(EX_PUBLICATION);
    RT.photos=photos;
    if(RT.due[1] && (int32_t)(RT.ticks-RT.due[1])>=0){
        RT.due[1]=RT.interval[1]?RT.ticks+RT.interval[1]:0;
        flags|=EX_BIT(EX_TIMER);
    }
    flags|=EX_BIT(event==EXS_LIVE_FRAME?EX_LIVE:EX_IDLE);
    flags&=RT.mask[1];
    unsigned count=0;
    for(unsigned i=0;i<=EX_END && count<4;i++)if(flags&EX_BIT(i)){
        flags^=EX_BIT(i);deliver(i,i==EX_BUTTON?RT.keys:photos);count++;
    }
    RT.events|=flags;
    ex_cleanup(0);
}
