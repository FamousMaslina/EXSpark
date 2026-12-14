/* V0.8 scanline GUI and metering. One-shot RAW. */
#include "raw.h"
#include "exposure.h"
#include "osd_memory.h"
#define FIRST_ROW 72u
#define PANEL_ROWS 64u
#define FIRST_WORD 4u
#define PANEL_WORDS 84u
#define WORDS 92u
#define MENU_TOP 20u
#define MENU_END 220u
#define RENDER_ROWS 16u
#define BLACK 2u
#define WHITE 1u
#define GRAY 6u

static uint32_t visible,selection,dirty_row,render_wait,exposure;
static const struct exs_services *services;
static const struct exs_services_ext *extension;
static struct exs_snapshot snapshot;
/* A single scanline keeps the complete GUI within the existing core heap.
 * Logical glyph columns are doubled into the stock packed OSD slots. */
static __attribute__((noinline)) void text(uint16_t *row,uint32_t y,uint32_t x,uint32_t top,const char *s,uint32_t shade) {
    if (y<top || y>=top+7) return;
    osd_scanline(row,x*2,y-top,s,shade,12);
}
struct label {const char *value;uint8_t x,top,shade;};
static __attribute__((noinline)) void labels(uint16_t *row,uint32_t y,const struct label *v,uint32_t n) {
    for(uint32_t i=0;i<n;i++)text(row,y,v[i].x,v[i].top,v[i].value,v[i].shade);
}
static void message_row(uint16_t *row,uint32_t y) {
    static const struct label v[]={
        {"EXSPARK",18,80,WHITE},{"CORE V0.8",18,91,WHITE},
        {"UP - HIDE/SHOW",18,113,WHITE},
        {"OK/MENU - OPEN MENU",18,124,WHITE}};
    for (uint32_t x=0;x<WORDS;x++) row[x]=BLACK*0x1249u;
    labels(row,y,v,extension?4:2);
    text(row,y,18,102,extension?"CORE READY":"NEED FW V2.2 BUILD 1",WHITE);
}
static __attribute__((noinline)) void clear_area(const struct exs_api *a,uint32_t top,uint32_t end) {
    for (uint32_t y=top;y<end;y++)
        for (uint32_t x=FIRST_WORD;x<FIRST_WORD+PANEL_WORDS;x++) {
            volatile uint16_t *p=a->framebuffer+y*WORDS+x;
            *p=(uint16_t)(*p&0x8000u);
        }
}
static void message(const struct exs_api *a) {
    uint16_t row[WORDS];
    for (uint32_t y=FIRST_ROW;y<FIRST_ROW+PANEL_ROWS;y++) {
        message_row(row,y);
        volatile uint16_t *p=a->framebuffer+y*WORDS+FIRST_WORD;
        for (uint32_t x=FIRST_WORD;x<FIRST_WORD+PANEL_WORDS;x++,p++) {
            uint16_t current=*p;
            uint16_t value=(uint16_t)(row[x]|(current&0x8000u));
            if (value!=current) *p=value;
        }
    }
    visible=1;
}
static __attribute__((noinline)) void close(const struct exs_api *a,int repaint) {
    exposure_hide(a);
    if(visible) {
        clear_area(a,visible==1?FIRST_ROW:MENU_TOP,visible==1?FIRST_ROW+PANEL_ROWS:MENU_END);
        if(repaint&&services){services->restore_osd();render_wait=1;}
    }
    visible=0;
}

static void menu_row(uint16_t *row,uint32_t y) {
    unsigned highlight=69+selection*22;
    for(unsigned i=0;i<WORDS;i++)row[i]=(y>=highlight&&y<highlight+17?GRAY:BLACK)*0x1249u;
    static const struct label header[]={
        {"EXSPARK",18,32,WHITE},{"CORE V0.8",144,32,GRAY},
        {"STILL PHOTO",18,54,GRAY},{"RAW STATUS",18,127,GRAY},
        {"UP/DOWN - SELECT",18,177,GRAY},{"OK - CHANGE",18,189,WHITE},
        {"DISPLAY - CLOSE",18,201,GRAY}};
    labels(row,y,header,7);
    text(row,y,18,74,"RAW",WHITE);
    text(row,y,132,74,armed?"[ONE SHOT]":"[OFF]",WHITE);
    text(row,y,18,96,"EXPOSURE",WHITE);
    text(row,y,132,96,exposure?"[ON]":"[OFF]",WHITE);
    text(row,y,18,141,raw_status,WHITE);
    text(row,y,18,154,armed?"USE EMPTY RAW0001.BIN":"",GRAY);
}
static void invalidate_menu(void) {dirty_row=MENU_TOP;}
static void menu_slice(const struct exs_api *a) {
    uint16_t row[WORDS];
    uint32_t stop=dirty_row+RENDER_ROWS;
    if (stop>MENU_END) stop=MENU_END;
    for (uint32_t y=dirty_row;y<stop;y++) {
        menu_row(row,y);
        for (uint32_t x=FIRST_WORD;x<FIRST_WORD+PANEL_WORDS;x++) {
            volatile uint16_t *p=a->framebuffer+y*WORDS+x;
            uint16_t value=(uint16_t)(row[x]|(*p&0x8000u));
            if (*p!=value) *p=value;
        }
    }
    dirty_row=stop;
}

uint32_t exspark_main(const struct exs_api *a,uint32_t event) {
    if(a->version!=EXS_ABI)return 0;
    if(event==EXS_BIND){
        extension=0;services=0;
        if(a->bytes==sizeof(*services))services=(const void *)a;
        return 0;
    }
    if(event==EXS_BIND_EXT){
        extension=0;
        const struct exs_services_ext *e=(const void *)a;
        unsigned need=EXS_CAP_STATE|EXS_CAP_VOLUME|EXS_CAP_CONFIG_WRITE|EXS_CAP_RAW|EXS_CAP_SCRATCH;
        if(services&&a->bytes==sizeof(*e)&&e->revision==1&&(e->capabilities&need)==need&&
           e->snapshot&&e->volume&&e->write_sector&&services->read_sector&&services->restore_osd) {
            const uint8_t *base=(const uint8_t *)e->volume();
            if(base &&
               *((volatile const uint8_t *)base+344)==1){extension=e;raw_bind((const struct exs_volume *)base);}
        }
        return 0;
    }
    if(a->bytes!=sizeof(*a)||a->stride!=184||a->rows!=240||a->slots!=460)return 0;
    if(!extension){
        if(event==EXS_OPEN)message(a);
        else if(visible && event==EXS_LEAVE){clear_area(a,FIRST_ROW,FIRST_ROW+PANEL_ROWS);visible=0;}
        return 0;
    }
    if(event==EXS_RAW)return raw_step();
    if(event==EXS_SCAN){raw_sync();return 0;}
    uint32_t mode=snapshot.mode,flags=snapshot.flags;
    if(!extension->snapshot(&snapshot,sizeof(snapshot)))return 0;
    if(mode!=snapshot.mode||((flags^snapshot.flags)&EXS_STATE_SHOOTING_CONTEXT)){
        exposure_forget();visible=render_wait=0;
    }
    switch(event){
    case EXS_STARTUP:return 1;
    case EXS_METER:
        exposure_show(a,&snapshot,exposure);break;
    case EXS_METER_END:exposure_hide(a);break;
    case EXS_OPEN:close(a,1);message(a);break;
    case EXS_UP:
        if(visible==2){if(selection)selection--;invalidate_menu();}
        else if(visible)close(a,1);else message(a);
        return 1;
    case EXS_DOWN:
        if(visible!=2)break;
        if(selection<1)selection++;
        invalidate_menu();return 1;
    case EXS_LEFT: case EXS_RIGHT:
        return visible==2;
    case EXS_MENU:
        if(visible==1){
            close(a,1);selection=0;visible=2;invalidate_menu();return 1;
        }
        if(visible!=2)break;
        if(!selection)raw_toggle();else exposure^=1;
        invalidate_menu();return 1;
    case EXS_DISPLAY:
        if(visible){close(a,1);return 1;}break;
    case EXS_LEAVE:close(a,0);render_wait=0;break;
    case EXS_PREPARE:if(!(snapshot.flags&EXS_STATE_METERED))exposure_hide(a);break;
    case EXS_IDLE:
        if(render_wait){render_wait=0;break;}
        if(visible==2){
            if(dirty_row<MENU_END)menu_slice(a);
        }else if(visible==1)message(a);
        break;
    }
    return 0;
}
