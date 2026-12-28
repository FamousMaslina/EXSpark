/* V1.0.1 scanline GUI and metering. Four-slot RAW. */
#include "raw.h"
#include "exposure.h"
#include "osd_memory.h"
__attribute__((used, externally_visible)) const unsigned layout_offsets[]={
    offsetof(struct working,user),offsetof(struct working,count_layers),
    offsetof(struct working,boxes),offsetof(struct working,cache),
    offsetof(struct working,monitor_state),offsetof(struct working,interpreter),
    offsetof(struct working,media),offsetof(struct working,slot_state),
    offsetof(struct ui_state,monitor),offsetof(struct ui_state,repair),sizeof(struct working)
};
#define FIRST_ROW 72u
#define PANEL_ROWS 64u
#define WORDS 230u
#define MENU_TOP 20u
#define MENU_END 220u
#define RENDER_ROWS 16u
#define BLACK 2u
#define WHITE 1u
#define GRAY 6u


static const uint8_t selectors[]={0,0,5,1,2,3,4};
enum { AUTO, APERTURE, SHUTTER, MANUAL };
/* Negative entries are tenths of a second. Positive entries are
 * reciprocal seconds. The four outside the C-2 range require opt-in. */
static const int16_t speeds[]={
    -40,-32,-25,-20,-16,-13,-10,-8,-6,-5,-4,3,4,5,6,8,10,13,15,20,25,30,40,
    50,60,80,100,125,160,200,250,320,400,500,650,800,1000};
enum {SLOW=3, FAST=35, LAST=sizeof(speeds)/sizeof(speeds[0])-1};
_Static_assert(ISO_ROWS*20+9*24<=sizeof(transfer.pixels),"ISO underlay");
_Static_assert(9*(24+30+30+42+65)<=sizeof(transfer.pixels),"Live controls and script");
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
/* A stock takeover invalidates underlays without painting on the new scene. */
static __attribute__((noinline)) void discard(void){
    exposure_forget();script_reset();cancel();
    UI.visible=UI.render_wait=UI.confirm=ram.installed=0;
}
static __attribute__((noinline)) void preview(const struct exs_api *a){
    static const char modes[][5]={"AUTO","A","S","M"};
    static const char stops[][6]={"F/2.8","F/5.6","F/9.1"};
    if(layers){osd_render(a,1);return;}
    osd_add(MODE,40,5,modes[UI.shot.mode],0);
    if(UI.cursor){
        char highlight[2]={(char)UI.cursor,0};
        osd_add(ISO,0,0,highlight,3);
    }else{
        if(UI.armed)osd_add(RAW,0,0,raw_badge,0);
        for(unsigned i=0;i<2;i++)if(UI.shot.mode&(1u<<i)){
            unsigned focus=UI.shot.mode==MANUAL&&UI.shot.field==i;
            unsigned n=focus&&UI.shot.edit?UI.shot.draft:UI.shot.value[i];
            unsigned style=focus?1+UI.shot.edit:0;
            if(!i)osd_add(IRIS,0,0,stops[n],style);
            else{
                char label[10],*p=label;
                int t=speeds[n];
                if(n<SLOW||n>FAST)*p++='!';
                if(t<0){
                    unsigned whole=quotient(-t,10);
                    *p++='0'+whole;*p++='.';*p++='0'-t-10*whole;*p++='S';
                }else{*p++='1';*p++='/';p=decimal(p,t);}
                *p=0;
                osd_add(TIME,0,0,label,style);
            }
        }
    }
    if(!UI.cursor)script_draw();
    osd_render(a,0);
}
/* A single scanline keeps the complete GUI within the existing core heap.
 * Only firmware converts logical columns to packed Olympus OSD slots. */
static __attribute__((noinline)) void text(uint8_t *row,uint32_t y,uint32_t x,uint32_t top,const char *s,uint32_t shade) {
    if (y<top || y>=top+7) return;
    osd_scanline(row,x,y-top,s,shade,6);
}
struct label {const char *value;uint8_t x,top,shade;};
static __attribute__((noinline)) void labels(uint8_t *row,uint32_t y,const struct label *v,uint32_t n) {
    for(uint32_t i=0;i<n;i++)text(row,y,v[i].x,v[i].top,v[i].value,v[i].shade);
}
/* Original V1.0 has absolute references to these individual strings.
 * Keep their offsets stable, even for the old welcome line. */
static const char legacy[0xd4] __attribute__((section(".legacy"),aligned(4))) =
    "RAW\0\0\0\0\0EXPOSURE\0\0\0\0\0\0\0\0"
    "ISO MAPPING\0\0\0\0\0FLUSH RAW SLOTS\0"
    "EXPERIMENTAL SHUTTER SPEEDS\0\0\0\0\0"
    "PANORAMA / 2 IN 1\0\0\0\0\0\0\0MOVIE\0\0\0"
    "LUA SCRIPTING\0\0\0MEMORY MONITOR\0\0"
    "EXSPARK\0CORE RC2-V1.0\0\0\0UP - HIDE/SHOW\0\0OK/MENU - OPEN MENU";
static void message_row(uint8_t *row,uint32_t y) {
    static const char version[] __attribute__((section(".card_data")))="CORE V1.0.1";
    static const struct label v[]={
        {legacy+0x98,18,80,WHITE},{version,18,91,WHITE},
        {legacy+0xb0,18,113,WHITE},{legacy+0xc0,18,124,WHITE}};
    for (uint32_t x=0;x<WORDS;x++) row[x]=BLACK;
    labels(row,y,v,4);
    text(row,y,18,102,"FW V3.0.1",WHITE);
}
static __attribute__((noinline)) void clear_area(const struct exs_api *a,uint32_t top,uint32_t end) {
    (void)a;
    for (uint32_t y=top;y<end;y++)UI.extension->display.row(10,y,210,0,0,0);
}
static __attribute__((noinline)) void end_flush(void){
    if(UI.flushing){UI.extension->write_sector(0,0,0,0);raw_stop();}
}
static __attribute__((noinline)) void close(const struct exs_api *a) {
    UI.confirm=0;
    end_flush();
    exposure_hide(a);
    if(UI.visible) {
        clear_area(a,UI.visible==1?FIRST_ROW:MENU_TOP,UI.visible==1?FIRST_ROW+PANEL_ROWS:MENU_END);
        UI.services->restore_osd();UI.render_wait=1;
    }
    UI.visible=0;
}

/* Two rebuildable panel caches, including the cursor and feature flags.
 * Tags describe the visible choices. Status text and file names are never
 * used as addresses. Misses always take the normal resident renderer. */
struct cached_row {uint32_t key, sum; uint8_t pixels[232];};
_Static_assert(2*192*sizeof(struct cached_row)+4096<=96*1024,"panel workspace");
static volatile struct cached_row *tab_cache(void){
    return (volatile struct cached_row *)(ram.cache_base+4096);
}
void clear_tab_cache(void){
    for(unsigned i=0;i<384;i++)tab_cache()[i].key=0;
}
static unsigned row_sum(const uint8_t *row){
    unsigned hash=1;
    for(unsigned x=0;x<WORDS;x++)hash=hash*31+row[x];
    return hash;
}
static __attribute__((noinline)) int cache_row(unsigned y,uint8_t *row,unsigned store){
    /* Both transient status lines always render from current Tier 1 data. */
    if(!ram.render_cache || y>=212 || (y>=162 && y<185))return 0;
    volatile struct cached_row *p=tab_cache()+192*UI.tab+(y-MENU_TOP);
    unsigned key=0x80000000u|(y<<23)|(UI.tab<<22)|(UI.selection<<18)|(UI.active<<14)|
        (UI.lua<<13)|(UI.confirm<<11)|(UI.monitor<<10)|(UI.experimental<<9)|
        (UI.iso_disabled<<8)|(UI.exposure<<7)|((!!UI.armed&&!UI.flushing)<<6)|UI.count;
    if(store){
        for(unsigned x=0;x<WORDS;x++)p->pixels[x]=row[x];
        p->sum=row_sum(row);p->key=key;
        return 0;
    }
    if(p->key!=key)return 0;
    for(unsigned x=0;x<WORDS;x++)row[x]=p->pixels[x];
    return p->sum==row_sum(row);
}
enum { FEATURES, SCRIPTS, MISC };
enum { RAW_ROW, EXP_ROW, ISO_ROW, FLUSH_ROW, LUA_ROW, SPEED_ROW, PANO_ROW, MOVIE_ROW, MONITOR_ROW };
static inline unsigned rows(void){
    if(UI.tab==SCRIPTS)return UI.lua?UI.count:0;
    return UI.tab==MISC?4:5;
}
static void menu_row(uint8_t *row,uint32_t y) {
    unsigned highlight=55+UI.selection*12;
    for(unsigned i=0;i<WORDS;i++)row[i]=y>=highlight&&y<highlight+11?GRAY:BLACK;
    text(row,y,17,28,"EXSPARK   V1.0.1",WHITE);
    text(row,y,17,43,UI.tab==MISC?" FEATURES   SCRIPTS   [MISC]":
         UI.tab==SCRIPTS?" FEATURES  [SCRIPTS]   MISC":"[FEATURES]  SCRIPTS    MISC",WHITE);
    static const char *const titles[]={legacy,legacy+8,legacy+24,legacy+40,
        legacy+120,legacy+56,legacy+88,legacy+112,legacy+136};
    const unsigned enabled[]={UI.armed&&!UI.flushing,UI.exposure,!UI.iso_disabled,0,UI.lua,
                              UI.experimental,0,0,UI.monitor};
    for(unsigned i=0;i<rows();i++){
        unsigned top=57+12*i,j=i+(UI.tab==MISC?SPEED_ROW:0);
        const char *title,*value;
        if(UI.tab==SCRIPTS){
            title=UI.items[i].name;
            value=UI.active==i+1?"[ON]":"[OFF]";
        }else{
            title=titles[j];
            value=enabled[j]?"[ON]":"[OFF]";
            if(j==PANO_ROW||j==MOVIE_ROW)value="[N/A]";
            if(j==FLUSH_ROW){
                if(UI.confirm){
                    title="ERASE RAW 1-4?";
                    value=UI.confirm==2?"[YES]":"[NO]";
                }else value=0;
            }
        }
        text(row,y,17,top,title,WHITE);
        if(value)text(row,y,182,top,value,WHITE);
    }
    if(UI.tab==SCRIPTS&&!rows())text(row,y,17,59,UI.lua?"NO SCRIPTS":"ENABLE LUA IN FEATURES",WHITE);
    if(UI.tab==FEATURES)text(row,y,17,163,UI.confirm?"DOWN - YES / OK - SET":UI.raw_status,WHITE);
    text(row,y,17,175,UI.status,WHITE);
    text(row,y,17,190,"LEFT/RIGHT TABS   UP/DOWN ROW",GRAY);
    text(row,y,17,203,"OK CHANGE       DISPLAY CLOSE",WHITE);
}
static void invalidate_menu(void) {UI.dirty_row=MENU_TOP;}
static __attribute__((noinline)) void render(const struct exs_api *a,unsigned menu) {
    uint8_t row[WORDS];
    uint32_t stop=UI.dirty_row+RENDER_ROWS;
    if (stop>MENU_END) stop=MENU_END;
    if(!menu){UI.dirty_row=FIRST_ROW;stop=FIRST_ROW+PANEL_ROWS;UI.visible=1;}
    for (uint32_t y=UI.dirty_row;y<stop;y++) {
        if(!menu)message_row(row,y);
        else if(UI.tab==MISC)menu_row(row,y); /* Two caches only. */
        else if(!cache_row(y,row,0)){menu_row(row,y);cache_row(y,row,1);}
        UI.extension->display.row(10,y,210,row+10,0,0);
    }
    (void)a;
    UI.dirty_row=stop;
}

#define scene UI.scene_id
static int same_scene(unsigned remember){
    const volatile uint32_t *name=(const volatile uint32_t *)0x017ee11c;
    unsigned index=*(const volatile uint32_t *)0x017e1ff0;
    unsigned jpeg=*(const volatile uint32_t *)0x017e3694;
    unsigned size=*(const volatile uint32_t *)0x017e3824;
    unsigned marker=*(const volatile uint8_t *)0x017e39b4;
    if(remember){
        scene.index=index;
        scene.jpeg=jpeg;
        scene.size=size;
        scene.marker=marker;
        for(unsigned i=0;i<3;i++)scene.name[i]=name[i];
    }
    /* A metadata reopen clears only the first filename byte during the
     * timer replay. Accept that zero with all remaining fields intact. */
    unsigned first=name[0];
    return index==scene.index && jpeg==scene.jpeg && size==scene.size &&
        marker==scene.marker && (first==scene.name[0] || first==(scene.name[0]&0xffffff)) &&
        name[1]==scene.name[1] && name[2]==scene.name[2];
}

/* Stable black margins on both tabs, outside the cursor and monitor. */
static int overwritten(void){
    const volatile uint16_t *fb=(const volatile uint16_t *)0x01000000;
    return (fb[21*92+72]&0x7fff)!=0x2492 ||
           (fb[25*92+8]&0x7fff)!=0x2492 ||
           (fb[38*92+40]&0x7fff)!=0x2492 ||
           (fb[184*92+40]&0x7fff)!=0x2492 ||
           (fb[215*92+40]&0x7fff)!=0x2492;
}
static __attribute__((noinline)) uint32_t process(const struct exs_api *a,uint32_t event) {
    if(a->version!=EXS_ABI)return 0;
    if(event==EXS_BIND){
        UI.extension=0;UI.services=0;
        if(a->bytes==sizeof(*UI.services))UI.services=(const void *)a;
        return 0;
    }
    if(event==EXS_BIND_EXT){
        UI.extension=0;
        const struct exs_services_ext *e=(const void *)a;
        unsigned need=EXS_CAP_STATE|EXS_CAP_VOLUME|EXS_CAP_CONFIG_WRITE|EXS_CAP_RAW|EXS_CAP_SCRATCH|EXS_CAP_ROWS;
        const struct partition_api *api=(const void *)a;
        if(UI.services&&a->bytes==sizeof(*api)&&e->revision==EXS_SERVICES_REVISION&&
           e->capabilities==(need|POOL_CAP)&&api->version==POOL_VERSION&&api->request&&e->display.row&&
           e->snapshot&&e->volume&&e->write_sector&&UI.services->read_sector&&UI.services->restore_osd) {
            const uint8_t *base=(const uint8_t *)e->volume();
            if(base &&
               *((volatile const uint8_t *)base+344)==1){UI.extension=e;raw_bind((const struct exs_volume *)base);
                UI.exposure=1;UI.status="SESSION ONLY";arrange();}
        }
        return 0;
    }
    if(a->bytes!=sizeof(*a)||a->stride!=184||a->rows!=240||a->slots!=460)return 0;
    if(!UI.extension || event==EXS_BACKGROUND)return 0;
    if(event==EXS_RAW){
        cancel();exposure_forget();
        return raw_step();
    }
    if(event==EXS_IMAGE_CHANGE || event==EXS_LEAVE){
        /* Old underlays belong to the previous image. Do not clear the
         * new screen, enqueue a repaint, or resume a stale media job. */
        library_cancel();
        end_flush();
        discard();
        return 1;
    }
    if(event==EXS_ISO_CANCEL){
        cancel();exposure_forget();
        return 0;
    }
    if(event==EXS_SCAN){
        monitor_mode();
        if(UI.visible==2 && (WORD(0x17dd84c)!=1 || !BYTE(0x17f078c) || !same_scene(0))){
            library_cancel();end_flush();discard();
        }
        if(!UI.flushing)raw_sync();
        return 0;
    }
    uint32_t mode=UI.snapshot.mode,flags=UI.snapshot.flags;
    if(!UI.extension->snapshot(&UI.snapshot,sizeof(UI.snapshot)))return 0;
    if(!(UI.snapshot.flags&EXS_STATE_PLAYBACK))UI.confirm=0;
    if(!(UI.snapshot.flags&EXS_STATE_PLAYBACK))end_flush();
    if(mode!=UI.snapshot.mode||((flags^UI.snapshot.flags)&EXS_STATE_SHOOTING_CONTEXT)){
        if(mode==1)library_cancel();
        discard();
    }
    if(UI.visible==2 && (event==EXS_UP||event==EXS_DOWN||event==EXS_MENU)){
        if(UI.flushing)return 1;
        if(UI.confirm){
            if(event==EXS_MENU){
                if(UI.confirm==2){
                    UI.extension->write_sector(0,0,0,0);
                    library_cancel();raw_toggle(1);UI.preferred_raw=0;library_change();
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
    case EXS_LIVE_FRAME:
        {
            unsigned before=UI.armed;
            raw_scan(UI.services);
            if(before!=UI.armed)exposure_hide(a);
            if(!UI.cursor&&!UI.scan)script_tick();
            preview(a);
        }
        break;
    case EXS_STARTUP:return library_tick();
    case EXS_METER:
        cancel();
        exposure_show(a,&UI.snapshot,UI.exposure);break;
    case EXS_METER_END:exposure_hide(a);break;
    case EXS_OPEN:close(a);render(a,0);break;
    case EXS_UP:
        if(UI.visible==2){if(UI.selection)UI.selection--;invalidate_menu();}
        else if(UI.visible)close(a);else render(a,0);
        return 1;
    case EXS_DOWN:
        if(UI.visible!=2)break;
        if(UI.selection+1<rows())UI.selection++;
        invalidate_menu();return 1;
    case EXS_LEFT: case EXS_RIGHT:
        if(UI.visible!=2)return 0;
        if(!UI.flushing){
            UI.confirm=UI.selection=0;
            /* Physical RIGHT is E3, sent as event 11 by the playback ABI. */
            UI.tab+=event==EXS_LEFT?1:2;
            if(UI.tab>MISC)UI.tab-=3;
            invalidate_menu();
        }
        return 1;
    case EXS_MENU:
        if(UI.visible==1){
            if(!same_scene(1)){discard();return 0;}
            close(a);UI.tab=UI.selection=0;UI.visible=2;UI.repair=0;invalidate_menu();return 1;
        }
        if(UI.visible!=2)break;
        if(UI.tab==SCRIPTS){
            if(!UI.scan)library_select();
            invalidate_menu();return 1;
        }
        unsigned choice=UI.selection+(UI.tab==MISC?SPEED_ROW:0);
        if(choice==LUA_ROW){
            UI.lua^=1;
            if(!UI.lua){library_cancel();UI.active=0;script_reset();}
        }
        else if(choice==MONITOR_ROW){
            UI.monitor^=1;
            invalidate_menu();return 1;
        }else if(choice>=PANO_ROW)return 1;
        else if(choice==RAW_ROW){
            library_cancel();
            UI.extension->write_sector(0,0,0,0); /* Cancel any queued slot probe. */
            raw_toggle(0);UI.preferred_raw=!!UI.scan;
        }
        else if(choice==FLUSH_ROW)UI.confirm=1;
        else if(choice==SPEED_ROW){
            UI.experimental^=1;
            if(!UI.experimental){
                if(UI.shot.value[1]<SLOW)UI.shot.value[1]=SLOW;
                if(UI.shot.value[1]>FAST)UI.shot.value[1]=FAST;
                apply();
            }
        }
        else if(choice==EXP_ROW)UI.exposure^=1;
        else {
            /* No hidden manual request when DOWN is unavailable. */
            UI.iso_disabled^=1;
            UI.cursor=0;
            UI.binding[ISO_REQUEST]=0;
        }
        if(!UI.confirm){arrange();library_change();}
        invalidate_menu();return 1;
    case EXS_DISPLAY:
        if(UI.visible){close(a);return 1;}break;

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
            else if(UI.scan)raw_scan(UI.services);
            else library_tick();
            if(before!=UI.raw_status)invalidate_menu();
        }
        if(UI.render_wait){UI.render_wait=0;break;}
        if(UI.visible==2){
            if(UI.dirty_row<MENU_END)render(a,1);
            else if(!UI.repair && overwritten()){UI.repair=1;invalidate_menu();}
        }
        break;
    }
    return 0;
}

/* Last compositor. Remove the prior band before a lower layer repaints,
 * then redraw after it. Never enter media work or paint from the RAW loop. */
uint32_t exspark_main(const struct exs_api *a,uint32_t event){
    if(event==EXS_INIT || event==EXS_BIND || event==EXS_BIND_EXT || !UI.extension || event==EXS_RAW || event==EXS_SCAN || event==EXS_BACKGROUND ||
       event==EXS_STARTUP || event==EXS_RELEASE || event==EXS_DOWN_END)
        return process(a,event);
    unsigned frame=event==EXS_IDLE || event==EXS_LIVE_FRAME || event==EXS_OPEN;
    unsigned meter=event==EXS_METER || event==EXS_METER_END;
    unsigned key=event==EXS_UP || (event>=EXS_MENU && event<=EXS_DISPLAY) ||
                 (event>=EXS_ISO_UP && event<=EXS_ISO_OK) || event>=EXS_SHOT_RIGHT;
    unsigned mode=WORD(0x17dd84c);
    if(event==EXS_IMAGE_CHANGE || event==EXS_LEAVE || mode!=UI.snapshot.mode ||
       (UI.visible==2 && !same_scene(0)))ram.installed=0;
    if(ram.installed && (frame || meter || key || event==EXS_PREPARE || event==EXS_ISO_PAUSE))
        hud_hide();
    if(frame)frame_begin();
    unsigned result=process(a,event);
    if(frame)monitor_tick();
    unsigned flags=UI.snapshot.flags;
    if(UI.monitor && (frame || meter || key) && UI.snapshot.framebuffer &&
       UI.snapshot.origin_x_slots<=100 && UI.snapshot.origin_y<=40 &&
       (flags&(EXS_STATE_PLAYBACK|EXS_STATE_PHOTO)) && !UI.binding[RAW_BUSY])hud_draw();
    ram.render_cache=0;
    return result;
}
