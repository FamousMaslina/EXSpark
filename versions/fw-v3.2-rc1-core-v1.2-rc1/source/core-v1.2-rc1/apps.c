/* Foreground callbacks only. Losing scratch must leave shooting usable. */
#include "internal.h"
#include "exposure.h"
enum { DISPLAY_BYTES=100*1024, PROBE=32*1024 };
static unsigned request(unsigned op,unsigned bytes){
    return ((const struct partition_api *)UI.extension)->request(op,bytes,POOL_VERSION);
}
static unsigned base(void){
    return POOL_BASE+((header_word(16)+1023u)&~1023u);
}
static int prepare(void){
    if(RT.initialized==2)return 0;
    unsigned b=base();
    if(!RT.initialized){
        if(request(POOL_ALLOC,DISPLAY_BYTES)!=b ||
           request(POOL_ALLOC,PROBE)!=b+DISPLAY_BYTES)goto fail;
        ram.cache_base=b;ram.owner=b+DISPLAY_BYTES;
        RT.initialized=1;
        ram.phase=ram.pending=1;
    }
    if(ram.cache_base!=b || ram.owner!=b+DISPLAY_BYTES ||
       request(POOL_SIZEOF,b)!=DISPLAY_BYTES || request(POOL_SIZEOF,ram.owner)!=PROBE ||
       ram.offset>=PROBE || (ram.offset&1023))goto fail;
    return 1;
fail:
    RT.initialized=2;ram.installed=0;ram.phase=3;
    request(POOL_FAULT,0);return 0;
}
static void check(void){
    const struct loader *s=(const void *)UI.volume;
    unsigned photos=s->pool.photos,images=s->pool.images;
    unsigned index=WORD(0x17e1ff0),mode=UI.snapshot.mode;
    if(ram.photos!=photos || ram.images!=images || mode!=ram.mode ||
       (mode==1 && index!=ram.index))ram.pending=1;
    ram.photos=photos;ram.images=images;ram.mode=mode;ram.index=index;
    if(!ram.pending || HALF(0x17f0718))return;
    if(ram.phase==2)FN(0x11e08,void (*)(void))();
    for(unsigned i=0;i<1024;i+=4){
        unsigned off=i+ram.offset;
        volatile unsigned *p=(volatile unsigned *)(ram.owner+off);
        unsigned want=off^0x5aa5c33cu;
        if(ram.phase==1)*p=want;
        else if(*p!=want){
            if(!ram.first)ram.first=(uintptr_t)p;
            ram.count++;
        }
    }
    ram.offset+=1024;
    if(ram.offset==PROBE){
        ram.offset=0;
        if(ram.phase==1)ram.phase=2;
        else {ram.pending=0;ram.checks++;ram.errors=ram.count;ram.count=0;}
    }
}
static char *append(char *p,const char *s){while(*s)*p++=*s++;return p;}
static void paint_monitor(unsigned retire){
    enum {x=5,y=1,w=220};
    uint8_t *saved=(void *)(ram.cache_base+96*1024);
    uint8_t row[220];
    for(unsigned j=0;j<9;j++){
        for(unsigned k=0;k<w;k++)row[k]=1;
        if(j && j<8)osd_scanline(row,1,j-1,ram.line[0],2,5);
        UI.extension->display.row(x,y+j,w,row,saved+w*j,retire?2:0);
    }
}
static void status_line(void){
    char *p=append(ram.line[0],"32K ");
    p=append(p,ram.first?"FAULT ":ram.phase==1?"FILL ":ram.pending?"CHECK ":"INTACT ");
    p=decimal(p,ram.checks);
    if(ram.first){
        p=append(p," AT ");
        for(int i=28;i>=0;i-=4)*p++="0123456789ABCDEF"[(ram.first>>i)&15];
    }
    *p=0;
}
extern int ex_control(uint32_t,void *,uint32_t);
extern void lifecycle(unsigned);
static int query(uint32_t op,void *data,uint32_t bytes){
    if(op!=EX_GET)return ex_control(op,data,bytes);
    if(!data || bytes!=sizeof(ex_info))return EX_INVALID;
    ex_info *out=data;
    *out=(ex_info){.model=2,.firmware=af_available()?0x30002:0x30001,.core=DIR((struct loader *)UI.volume)->version,.api=EXSAPI_VERSION,
        .tick=UI.snapshot.ticks,.publications=((struct loader *)UI.volume)->pool.photos,
        .mode=UI.snapshot.mode,.playback_index=UI.snapshot.mode==1?WORD(0x17e1ff0):0,
        .battery_percent=-1,.battery_mv=-1,.meter_num=UI.snapshot.shutter_numerator,
        .meter_den=UI.snapshot.shutter_denominator,.meter_f10=UI.snapshot.aperture_x10,
        .meter_iso=UI.snapshot.iso,.flags=UI.snapshot.flags,.raw_slot=UI.armed};

    static const unsigned iso[]={0,141,200,283,400,100};
    unsigned id=UI.binding[ISO_REQUEST];
    out->requested=(ex_request){UI.shot.mode,*(volatile unsigned *)(UI.binding+SHOT_US),
        id<6?iso[id]:0,UI.binding[SHOT_IRIS]?UI.binding[SHOT_IRIS]:28};
    static const uint8_t levels[]={100,80,65,50,25,5,2,0};
    unsigned code=BYTE(0x17dd88e),n=WORD(0x17dd814);
    if(n && !WORD(0x17dd818) && n==levels[code&7] && code==BYTE(0x17dd88e))out->battery_percent=n;
    return EX_OK;
}
extern int ex_allocator(uint32_t,ex_alloc *);
const ex_api api __attribute__((used,section(".api")))={.bytes=sizeof(ex_api),.version=EXSAPI_VERSION,.call=query,.memory=ex_allocator,
    .capabilities=EX_BIT(EX_INFO)|EX_BIT(EX_METER)|EX_BIT(EX_BATTERY_PERCENT)|EX_BIT(EX_CAPTURE_COUNT)|EX_BIT(EX_PLAYBACK)|EX_BIT(EX_MEMORY)|EX_BIT(EX_REQUEST)|EX_BIT(EX_EVENTS)|EX_BIT(EX_TICKS)|EX_BIT(EX_CONFIG)|EX_BIT(EX_LOG)|EX_BIT(EX_RAW_SLOT)|EX_BIT(EX_RAW_CANCEL)};
unsigned exspark_main(const struct exs_api *a,unsigned event){
    (void)a;
    if(!prepare())return 0;
    if(!ram.first && (!RT.job[0] || (RT.job[1] && (RT.apps&APP_MASK) && UI.tab==2 && UI.visible==2 && UI.dirty_row==220)))
        next_bank(PROCESSING);
    unsigned flags=UI.snapshot.flags;
    lifecycle(event);
    if(UI.monitor && !ram.first)check();
    if(ram.first){
        ram.render_cache=0;
        RT.last_error=EX_CORRUPT;
    }
    if(UI.snapshot.mode!=RT.mode)ram.installed=0;
    RT.mode=UI.snapshot.mode;
    if(!UI.snapshot.framebuffer || UI.snapshot.origin_x_slots>100 || UI.snapshot.origin_y>40 ||
       !(flags&(EXS_STATE_PLAYBACK|EXS_STATE_PHOTO)) || UI.binding[RAW_BUSY])return 0;
    if(ram.installed)paint_monitor(1);
    ram.installed=0;
    if(UI.monitor){status_line();paint_monitor(0);ram.installed=1;}
    return 1;
}
