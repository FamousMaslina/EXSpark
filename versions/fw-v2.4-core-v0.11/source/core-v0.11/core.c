/* V0.11 scanline GUI and metering. Four-slot RAW. */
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

struct ui_state ui;
static const uint8_t selectors[]={0,0,5,1,2,3,4};
enum { AUTO, APERTURE, SHUTTER, MANUAL };
/* Negative entries are tenths of a second. Positive entries are
 * reciprocal seconds. The four outside the C-2 range require opt-in. */
static const int16_t speeds[]={
    -40,-32,-25,-20,-16,-13,-10,-8,-6,-5,-4,3,4,5,6,8,10,13,15,20,25,30,40,
    50,60,80,100,125,160,200,250,320,400,500,650,800,1000};
enum {SLOW=3, FAST=35, LAST=sizeof(speeds)/sizeof(speeds[0])-1};
_Static_assert(ISO_ROWS*8+9*10<=544,"ISO underlay exceeds transfer store");
_Static_assert(9*(12+12+17+17)<=544,"Shooting panels exceed transfer store");
static void apply(void){
    static const uint8_t iris[]={0,56,90};
    int t=speeds[UI.shot.value[1]];
    UI.binding[SHOT_IRIS]=iris[UI.shot.value[0]];
    *(volatile uint32_t *)(UI.binding+SHOT_US)=t<0?-t*100000u:quotient(1000000u+t/2,t);
    UI.binding[SHOT_MODE]=UI.shot.mode;
}
static void cancel(void){UI.cursor=UI.shot.edit=UI.shot.click=0;}
static int input(unsigned key){
    unsigned mode=UI.shot.mode,field=UI.shot.field;
    unsigned *value=&UI.shot.value[field];
    if(key==EXS_ISO_DOWN||UI.cursor){
        if(UI.iso_disabled)return 0;
        if(!UI.cursor){
            cancel();UI.cursor=1;
            while(UI.cursor<6 && selectors[UI.cursor]!=UI.binding[ISO_REQUEST])UI.cursor++;
        }else if(key==EXS_ISO_OK){
            UI.binding[ISO_REQUEST]=selectors[UI.cursor];UI.cursor=0;
        }else if(key==EXS_ISO_UP){
            if(UI.cursor>1)UI.cursor--;
        }else if(key==EXS_ISO_DOWN){
            if(UI.cursor<6)UI.cursor++;
        }else return mode!=AUTO;
        return 1;
    }
    if(key==EXS_ISO_UP){
        cancel();
        UI.shot.mode=(mode+1)&3;
        UI.shot.field=UI.shot.mode==SHUTTER;
    }else if(key==EXS_ISO_OK){
        if(mode!=MANUAL)return 0;
        /* First press is responsive. Only a second consecutive OK within
         * the window reaches Olympus. Undo a tentative double-tap commit. */
        unsigned now=UI.snapshot.ticks+1;
        if(UI.shot.click && ((now-UI.shot.click)&0xffffff)<=24){
            *value=UI.shot.previous;cancel();apply();return 0;
        }
        UI.shot.click=now;UI.shot.previous=*value;
        if(UI.shot.edit)*value=UI.shot.draft;
        else UI.shot.draft=*value;
        UI.shot.edit^=1;
    }else{
        if(!mode)return 0;
        unsigned right=key==EXS_SHOT_RIGHT;
        UI.shot.click=0;
        if(mode==MANUAL&&!UI.shot.edit)UI.shot.field=right;
        else {
            if(UI.shot.edit)value=&UI.shot.draft;
            unsigned lo=field&&!UI.experimental?SLOW:0;
            unsigned hi=field?(UI.experimental?LAST:FAST):2;
            if(right){if(*value<hi)(*value)++;}
            else if(*value>lo)(*value)--;
        }
    }
    apply();return 1;
}
static void preview(const struct exs_api *a){
    static const char modes[][5]={"AUTO","A","S","M"};
    static const char stops[][6]={"F/2.8","F/5.6","F/9.1"};
    if(layers){osd_render(a,1);return;}
    osd_add(72,26,10,modes[UI.shot.mode],0);
    if(UI.cursor){
        char highlight[2]={(char)UI.cursor,0};
        osd_add(10,78,8,highlight,3);
    }else{
        if(UI.armed)osd_add(10,172,12,raw_badge,0);
        for(unsigned i=0;i<2;i++)if(UI.shot.mode&(1u<<i)){
            unsigned focus=UI.shot.mode==MANUAL&&UI.shot.field==i;
            unsigned n=focus&&UI.shot.edit?UI.shot.draft:UI.shot.value[i];
            unsigned style=focus?1+UI.shot.edit:0;
            if(!i)osd_add(44,168,17,stops[n],style);
            else{
                char label[10],*p=label;
                int t=speeds[n];
                if(n<SLOW||n>FAST)*p++='!';
                if(t<0){
                    unsigned whole=quotient(-t,10);
                    *p++='0'+whole;*p++='.';*p++='0'-t-10*whole;*p++='S';
                }else{*p++='1';*p++='/';p=decimal(p,t);}
                *p=0;
                osd_add(65,168,17,label,style);
            }
        }
    }
    osd_render(a,0);
}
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
        {"EXSPARK",18,80,WHITE},{"CORE V0.11",18,91,WHITE},
        {"UP - HIDE/SHOW",18,113,WHITE},
        {"OK/MENU - OPEN MENU",18,124,WHITE}};
    for (uint32_t x=0;x<WORDS;x++) row[x]=BLACK*0x1249u;
    labels(row,y,v,UI.extension?4:2);
    text(row,y,18,102,UI.extension?"CORE READY":"NEED FW V2.4",WHITE);
}
static __attribute__((noinline)) void clear_area(const struct exs_api *a,uint32_t top,uint32_t end) {
    for (uint32_t y=top;y<end;y++)
        for (uint32_t x=FIRST_WORD;x<FIRST_WORD+PANEL_WORDS;x++) {
            volatile uint16_t *p=a->framebuffer+y*WORDS+x;
            *p=(uint16_t)(*p&0x8000u);
        }
}
static __attribute__((noinline)) void close(const struct exs_api *a,int repaint) {
    UI.confirm=0;
    if(UI.flushing){UI.extension->write_sector(0,0,0,0);raw_stop();}
    exposure_hide(a);
    if(UI.visible) {
        clear_area(a,UI.visible==1?FIRST_ROW:MENU_TOP,UI.visible==1?FIRST_ROW+PANEL_ROWS:MENU_END);
        if(repaint&&UI.services){UI.services->restore_osd();UI.render_wait=1;}
    }
    UI.visible=0;
}

static void menu_row(uint16_t *row,uint32_t y) {
    unsigned highlight=57+UI.selection*18;
    for(unsigned i=0;i<WORDS;i++)row[i]=(y>=highlight&&y<highlight+17?GRAY:BLACK)*0x1249u;
    static const struct label header[]={
        {"EXSPARK",18,32,WHITE},{"CORE V0.11",144,32,GRAY},
        {"STILL PHOTO",18,45,GRAY},{"RAW STATUS",18,151,GRAY},
        {"UP/DOWN - SELECT",18,177,GRAY},{"OK - CHANGE",18,189,WHITE},
        {"DISPLAY - CLOSE",18,201,GRAY}};
    labels(row,y,header,7);
    static const char *const titles[]={"RAW","EXPOSURE","ISO MAPPING","FLUSH RAW SLOTS","EXPERIMENTAL SHUTTER SPEEDS"};
    const unsigned enabled[]={UI.armed&&!UI.flushing,UI.exposure,!UI.iso_disabled,0,UI.experimental};
    for(unsigned i=0;i<5;i++){
        unsigned top=62+18*i;
        text(row,y,18,top,i==3&&UI.confirm?"ERASE RAW 1-4?":titles[i],WHITE);
        if(i!=3||UI.confirm)text(row,y,182,top,i==3?(UI.confirm==2?"[YES]":"[NO]"):
                                 (enabled[i]?"[ON]":"[OFF]"),WHITE);
    }
    text(row,y,18,162,UI.confirm?"DOWN - YES / OK - SET":UI.raw_status,WHITE);

}
static void invalidate_menu(void) {UI.dirty_row=MENU_TOP;}
static void render(const struct exs_api *a,unsigned menu) {
    uint16_t row[WORDS];
    uint32_t stop=UI.dirty_row+RENDER_ROWS;
    if (stop>MENU_END) stop=MENU_END;
    if(!menu){UI.dirty_row=FIRST_ROW;stop=FIRST_ROW+PANEL_ROWS;UI.visible=1;}
    for (uint32_t y=UI.dirty_row;y<stop;y++) {
        if(menu)menu_row(row,y);else message_row(row,y);
        for (uint32_t x=FIRST_WORD;x<FIRST_WORD+PANEL_WORDS;x++) {
            volatile uint16_t *p=a->framebuffer+y*WORDS+x;
            uint16_t value=(uint16_t)(row[x]|(*p&0x8000u));
            if (*p!=value) *p=value;
        }
    }
    UI.dirty_row=stop;
}

uint32_t exspark_main(const struct exs_api *a,uint32_t event) {
    if(a->version!=EXS_ABI)return 0;
    if(event==EXS_BIND){
        UI.extension=0;UI.services=0;
        if(a->bytes==sizeof(*UI.services))UI.services=(const void *)a;
        return 0;
    }
    if(event==EXS_BIND_EXT){
        UI.extension=0;
        const struct exs_services_ext *e=(const void *)a;
        unsigned need=EXS_CAP_STATE|EXS_CAP_VOLUME|EXS_CAP_CONFIG_WRITE|EXS_CAP_RAW|EXS_CAP_SCRATCH;
        if(UI.services&&a->bytes==sizeof(*e)&&e->revision==1&&(e->capabilities&need)==need&&
           e->snapshot&&e->volume&&e->write_sector&&UI.services->read_sector&&UI.services->restore_osd) {
            const uint8_t *base=(const uint8_t *)e->volume();
            if(base &&
               *((volatile const uint8_t *)base+344)==1){UI.extension=e;raw_bind((const struct exs_volume *)base);}
        }
        return 0;
    }
    if(a->bytes!=sizeof(*a)||a->stride!=184||a->rows!=240||a->slots!=460)return 0;
    if(!UI.extension){
        if(event==EXS_OPEN)render(a,0);
        else if(UI.visible && event==EXS_LEAVE){clear_area(a,FIRST_ROW,FIRST_ROW+PANEL_ROWS);UI.visible=0;}
        return 0;
    }
    if(event==EXS_RAW){
        cancel();exposure_forget();
        return raw_step();
    }
    if(event==EXS_ISO_CANCEL){
        cancel();exposure_forget();
        return 0;
    }
    if(event==EXS_SCAN&&!UI.flushing){raw_sync();return 0;}
    uint32_t mode=UI.snapshot.mode,flags=UI.snapshot.flags;
    if(!UI.extension->snapshot(&UI.snapshot,sizeof(UI.snapshot)))return 0;
    if(!(UI.snapshot.flags&EXS_STATE_PLAYBACK))UI.confirm=0;
    if(UI.flushing&&!(UI.snapshot.flags&EXS_STATE_PLAYBACK)){
        UI.extension->write_sector(0,0,0,0);raw_stop();
    }
    if(mode!=UI.snapshot.mode||((flags^UI.snapshot.flags)&EXS_STATE_SHOOTING_CONTEXT)){
        exposure_forget();cancel();UI.visible=UI.render_wait=UI.confirm=0;
    }
    if(UI.visible==2 && (event==EXS_UP||event==EXS_DOWN||event==EXS_MENU)){
        if(UI.flushing)return 1;
        if(UI.confirm){
            if(event==EXS_MENU){
                if(UI.confirm==2){
                    UI.extension->write_sector(0,0,0,0);
                    raw_toggle(1);
                }
                UI.confirm=0;
            }else UI.confirm=event==EXS_DOWN?2:1;
            invalidate_menu();return 1;
        }
    }
    switch(event){
    case EXS_ISO_DOWN: case EXS_ISO_UP: case EXS_ISO_OK:
    case EXS_SHOT_LEFT: case EXS_SHOT_RIGHT:
        if(UI.snapshot.mode!=15 || !(UI.snapshot.flags&EXS_STATE_PHOTO) ||
           (UI.snapshot.flags&EXS_STATE_METERED) || UI.binding[RAW_BUSY])break;
        exposure_hide(a);
        return input(event);
    case EXS_LIVE_FRAME: case EXS_BACKGROUND:
        {
            unsigned before=UI.armed;
            raw_scan(UI.services);
            if(before!=UI.armed)exposure_hide(a);
            preview(a);
        }
        break;
    case EXS_STARTUP:return 1;
    case EXS_METER:
        cancel();
        exposure_show(a,&UI.snapshot,UI.exposure);break;
    case EXS_METER_END:exposure_hide(a);break;
    case EXS_OPEN:close(a,1);render(a,0);break;
    case EXS_UP:
        if(UI.visible==2){if(UI.selection)UI.selection--;invalidate_menu();}
        else if(UI.visible)close(a,1);else render(a,0);
        return 1;
    case EXS_DOWN:
        if(UI.visible!=2)break;
        if(UI.selection<4)UI.selection++;
        invalidate_menu();return 1;
    case EXS_LEFT: case EXS_RIGHT:
        return UI.visible==2;
    case EXS_MENU:
        if(UI.visible==1){
            close(a,1);UI.selection=0;UI.visible=2;invalidate_menu();return 1;
        }
        if(UI.visible!=2)break;
        if(!UI.selection){
            UI.extension->write_sector(0,0,0,0); /* Cancel any queued slot probe. */
            raw_toggle(0);
        }
        else if(UI.selection==3)UI.confirm=1;
        else if(UI.selection==4){
            UI.experimental^=1;
            if(!UI.experimental){
                if(UI.shot.value[1]<SLOW)UI.shot.value[1]=SLOW;
                if(UI.shot.value[1]>FAST)UI.shot.value[1]=FAST;
                apply();
            }
        }
        else if(UI.selection==1)UI.exposure^=1;
        else {
            /* No hidden manual request when DOWN is unavailable. */
            UI.iso_disabled^=1;
            UI.cursor=0;
            UI.binding[ISO_REQUEST]=0;
        }
        invalidate_menu();return 1;
    case EXS_DISPLAY:
        if(UI.visible){close(a,1);return 1;}break;
    case EXS_LEAVE:cancel();close(a,0);UI.render_wait=0;break;
    case EXS_PREPARE:
        if(UI.snapshot.mode==15)break;
        /* fall through */
    case EXS_ISO_PAUSE:
        if(!(UI.snapshot.flags&EXS_STATE_METERED))exposure_hide(a);
        break;
    case EXS_IDLE:
        {
            const char *before=UI.raw_status;
            if(UI.flushing&&!UI.scan)flush_tick(UI.services,UI.extension);
            else raw_scan(UI.services);
            if(before!=UI.raw_status)invalidate_menu();
        }
        if(UI.render_wait){UI.render_wait=0;break;}
        if(UI.visible==2){
            if(UI.dirty_row<MENU_END)render(a,1);
        }else if(UI.visible==1)render(a,0);
        break;
    }
    return 0;
}
