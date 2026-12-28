/* V1.4.1 scanline GUI and metering. Four-slot RAW. */
#include "raw.h"
#include "exposure.h"
#include "osd_memory.h"
#include "internal.h"
#include "menu.h"
static const uint8_t selectors[]={0,0,5,1,2,3,4,8,9,10,11,12,13};
enum { AUTO, APERTURE, SHUTTER, MANUAL };
/* Negative entries are tenths of a second. Positive entries are
 * reciprocal seconds. The four outside the C-2 range require opt-in. */
static const int16_t speeds[]={
    -40,-32,-25,-20,-16,-13,-10,-8,-6,-5,-4,3,4,5,6,8,10,13,15,20,25,30,40,
    50,60,80,100,125,160,200,250,320,400,500,650,800,1000};
enum {SLOW=3, FAST=35, LAST=sizeof(speeds)/sizeof(speeds[0])-1};
_Static_assert(ISO_ROWS*20+9*24<=sizeof(transfer.pixels),"ISO underlay");
_Static_assert(9*(24+30+30+42+65)<=sizeof(transfer.pixels),"Live controls and script");
extern void apply(void);

static void cancel(void){UI.cursor=UI.shot.edit=UI.shot.click=0;}
/* Field 2 is the normal range and 3 the Macro range. Never reuse an
 * uncommitted draft across Olympus focus modes. */
static unsigned focus_field(void){
    if(!RT.mf_on || !UI.shot.mode || BYTE(0x17dd8a8))return 0;
    unsigned range=WORD(0x17dd7f0);
    return range==1?3:range==2?2:0;
}
static void reset_field(unsigned mf){
    if(UI.shot.field>=2 && UI.shot.field!=mf){
        UI.shot.field=UI.shot.mode==SHUTTER;
        UI.shot.edit=UI.shot.click=0;
    }
}
static void commit(void){apply();publish_mf();}
static int input(unsigned key){
    unsigned mf=focus_field();
    reset_field(mf);
    unsigned mode=UI.shot.mode,field=UI.shot.field;
    unsigned *value=field<2?&UI.shot.value[field]:&RT.mf[field-2];
    if(key==EXS_ISO_DOWN||UI.cursor){
        if(UI.iso_disabled)return 0;
        unsigned last=HIGH_ISO?12:6;
        if(!UI.cursor){
            cancel();UI.cursor=1;
            while(UI.cursor<last && selectors[UI.cursor]!=UI.binding[ISO_REQUEST])UI.cursor++;
        }else if(key==EXS_ISO_OK){
            UI.binding[ISO_REQUEST]=selectors[UI.cursor];UI.cursor=0;
        }else if(key==EXS_ISO_UP){
            if(UI.cursor>1)UI.cursor--;
        }else if(key==EXS_ISO_DOWN){
            if(UI.cursor<last)UI.cursor++;
        }else return mode!=AUTO;
        return 1;
    }
    if(key==EXS_ISO_UP){
        cancel();
        UI.shot.mode=(mode+1)&3;
        UI.shot.field=UI.shot.mode==SHUTTER;
    }else if(key==EXS_ISO_OK){
        if(mode!=MANUAL&&!mf)return 0;
        /* First press is responsive. Only a second consecutive OK within
         * the window reaches Olympus. Undo a tentative double-tap commit. */
        unsigned now=UI.snapshot.ticks+1;
        if(UI.shot.click && ((now-UI.shot.click)&0xffffff)<=24){
            *value=UI.shot.previous;cancel();commit();return 0;
        }
        UI.shot.click=now;UI.shot.previous=*value;
        if(UI.shot.edit)*value=UI.shot.draft;
        else UI.shot.draft=*value;
        UI.shot.edit^=1;
    }else{
        if(!mode)return 0;
        unsigned right=key==EXS_SHOT_RIGHT;
        UI.shot.click=0;
        if((mode==MANUAL||mf)&&!UI.shot.edit){
            if(right){
                if(mode==MANUAL && !field)UI.shot.field=1;
                else if(mf)UI.shot.field=mf;
            }else UI.shot.field=field>=2 ? mode!=APERTURE : mode==SHUTTER;
        }
        else {
            if(UI.shot.edit)value=&UI.shot.draft;
            unsigned lo=field==1&&!UI.experimental?SLOW:0;
            unsigned hi=field>=2?(field==2?16:32):field?(UI.experimental?LAST:FAST):2;
            if(right){if(*value<hi)(*value)++;}
            else if(*value>lo)(*value)--;
        }
    }
    commit();return 1;
}
/* A stock takeover invalidates underlays without painting on the new scene. */
static __attribute__((noinline)) void discard(void){
    exposure_forget();script_reset();cancel();
    if(RT.paper>=PAPER_READING){RT.paper=PAPER_OFF;SERVICE.paper=0;}
    RT.box=RT.editing=0;UI.visible=UI.render_wait=UI.confirm=ram.installed=0;
}
extern void meter_display(const struct exs_snapshot *,int);
extern void preview(const struct exs_api *);
extern void paint_layers(unsigned op);
/* Reuse the EV rectangle only while the meter is absent. A compact RAW
 * badge leaves a fifth panel for the running script even in M. */
_Static_assert(9*(24+30+42+30+65)<=sizeof(transfer.pixels),"MF underlay");
static void manual_preview(unsigned mf){
    static const char stops[][6]={"F/2.8","F/5.6","F/9.1"};
    unsigned mode=UI.shot.mode;
    char name[]="M R1";
    name[0]=" ASM"[mode];
    name[3]=raw_badge[4];
    if(!UI.armed)name[1]=0;
    osd_add(MODE,40,5,name,0);
    for(unsigned i=0;i<2;i++)if(mode&(1u<<i)){
        unsigned selected=UI.shot.field==i;
        unsigned n=selected&&UI.shot.edit?UI.shot.draft:UI.shot.value[i];
        unsigned style=selected?1+UI.shot.edit:0;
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
    unsigned cal=WORD(0x17e2008);
    if(cal-56>64)cal=99;
    unsigned selected=UI.shot.field==mf;
    unsigned offset=selected&&UI.shot.edit?UI.shot.draft:RT.mf[mf-2];
    unsigned target=((cal+(mf==3?8:0)-6)&~1u)+offset;
    char label[6]="MF";
    *decimal(label+2,target)=0;
    osd_add(EV,0,0,label,selected?1+UI.shot.edit:0);
    struct interpreter *vm=&work()->interpreter;
    if(vm->label[0])osd_add(SCRIPT,vm->x,vm->y,vm->label,5);
    paint_layers(0);
}
static __attribute__((noinline)) void clear_area(const struct exs_api *a,uint32_t top,uint32_t end) {
    (void)a;
    for (uint32_t y=top;y<end;y++)UI.extension->display.row(10,y,210,0,0,0);
}
static __attribute__((noinline)) void end_flush(void){
    if(UI.flushing){UI.extension->write_sector(0,0,0,0);raw_stop();}
}
static __attribute__((noinline)) void close(const struct exs_api *a) {
    RT.editing=UI.confirm=0;
    end_flush();
    exposure_hide(a);
    if(UI.visible) {
        clear_area(a,UI.visible==1?FIRST_ROW:MENU_TOP,UI.visible==1?FIRST_ROW+PANEL_ROWS:MENU_END);
        UI.services->restore_osd();UI.render_wait=1;
    }
    UI.visible=0;
}

/* Keep the first render in the main bank so the normal startup chain
 * still has its three remaining slots for apps, processing and resources. */
static __attribute__((noinline)) void welcome(void){
    const char *legacy=(const char *)0xc9c28u;
    const char *lines[]={legacy+0x98,"CORE V1.4.1",
        "FW V3.3",legacy+0xb0,legacy+0xc0};
    uint8_t row[WORDS];
    UI.visible=1;
    for(unsigned y=FIRST_ROW;y<FIRST_ROW+PANEL_ROWS;y++){
        for(unsigned x=0;x<WORDS;x++)row[x]=BLACK;
        for(unsigned i=0;i<5;i++){
            unsigned yy=y-80-11*i;
            if(yy<7)osd_scanline(row,18,yy,lines[i],WHITE,6);
        }
        UI.extension->display.row(10,y,210,row+10,0,0);
    }
    UI.dirty_row=FIRST_ROW+PANEL_ROWS;
}
static void invalidate_menu(void) {UI.dirty_row=MENU_TOP;}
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
           (fb[179*92+40]&0x7fff)!=0x2492 ||
           (fb[215*92+40]&0x7fff)!=0x2492;
}
static void idle_work(void){
        {
            const char *before=UI.raw_status;
            if(UI.flushing&&!UI.scan)next_bank(RAW_BANK);
            else if(UI.scan)raw_scan(UI.services);
            else if(work()->catalog.phase!=4 || work()->catalog.changed)next_bank(CATALOG);
            if(before!=UI.raw_status)invalidate_menu();
        }
        if(UI.render_wait){UI.render_wait=0;return;}
        if(UI.visible==2){
            if(UI.dirty_row<MENU_END){
                if(!UI.binding[361])next_bank(MENU_BANK);
            }
            else if(!UI.repair && overwritten()){UI.repair=1;invalidate_menu();}
        }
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
        unsigned need=EXS_CAP_STATE|EXS_CAP_VOLUME|EXS_CAP_CONFIG_WRITE|EXS_CAP_RAW|EXS_CAP_SCRATCH|EXS_CAP_ROWS|POOL_CAP|(HAL_C2_BASE<<16);
        const struct partition_api *api=(const void *)a;
        if(UI.services&&a->bytes==sizeof(*api)&&e->revision==EXS_SERVICES_REVISION&&
           (e->capabilities&need)==need&&api->version==POOL_VERSION&&api->request&&e->display.row&&
           e->snapshot&&e->volume&&e->write_sector&&UI.services->read_sector&&UI.services->restore_osd) {
            const uint8_t *base=(const uint8_t *)e->volume();
            if(base &&
               *((volatile const uint8_t *)base+344)==1){UI.extension=e;raw_bind((const struct exs_volume *)base);
                UI.exposure=1;UI.status=RT.message;arrange();}
        }
        return 0;
    }
    if(a->bytes!=sizeof(*a)||a->stride!=184||a->rows!=240||a->slots!=460)return 0;
    if(!UI.extension || event==EXS_BACKGROUND)return 0;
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
    if(UI.visible==2 && RT.editing && (event==EXS_UP || (event>=EXS_MENU && event<=EXS_RIGHT))){
        next_bank(COLOR_BANK);return 1;
    }
    if(UI.visible==2 && (event==EXS_UP||event==EXS_DOWN||event==EXS_MENU)){
        if(UI.flushing)return 1;
        if(UI.confirm){
            if(event==EXS_MENU){
                if(UI.confirm==2)next_bank(MENU_BANK);
                else UI.confirm=0;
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
        if(RT.paper==PAPER_ARMED && event==EXS_ISO_OK && !UI.scan && !UI.cursor && !UI.shot.edit){
            cancel();next_bank(COLOR_BANK);return 1;
        }
        if(RT.paper>=PAPER_READING){
            unsigned reading=RT.paper==PAPER_READING;
            SERVICE.paper=0;RT.paper=PAPER_OFF;
            if(reading && event==EXS_ISO_OK)return 1;
        }
        return input(event);
    case EXS_LIVE_FRAME:
        if(RT.paper && !UI.cursor && !UI.shot.edit && !UI.scan){
            next_bank(COLOR_BANK);break;
        }
        {
            unsigned before=UI.armed;
            raw_scan(UI.services);
            if(before!=UI.armed)exposure_hide(a);
            if(!UI.cursor&&!UI.scan)script_tick();
            unsigned mf=focus_field();
            if(mf!=RT.focus_range){
                exposure_hide(a);
                RT.focus_range=mf;
            }
            reset_field(mf);
            if(mf&&!UI.cursor&&!layers)manual_preview(mf);
            else preview(a);
        }
        break;
    case EXS_STARTUP:next_bank(CATALOG);return 2;
    case EXS_METER:
        if(RT.paper>=PAPER_READING){RT.paper=PAPER_OFF;SERVICE.paper=0;}
        cancel();
        meter_display(&UI.snapshot,UI.exposure);
        if(WB.visual)next_bank(COLOR_BANK);
        break;
    case EXS_METER_END:
        if(RT.box)next_bank(COLOR_BANK);
        exposure_hide(a);break;
    case EXS_OPEN:close(a);welcome();break;
    case EXS_IDLE:
        /* Only the playback sector service may persist a live reading. */
        if(RT.save_wb && (UI.snapshot.flags&EXS_STATE_PLAYBACK) &&
           !UI.scan && work()->catalog.phase==4){
            RT.save_wb=0;
            library_change();
        }
        idle_work();
        break;
    case EXS_UP:
        if(UI.visible==2){if(UI.selection)UI.selection--;invalidate_menu();}
        else if(UI.visible)close(a);else welcome();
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
            static const uint8_t tabs[2][6]={
                {AF,MISC,FEATURES,WB_TAB,FILM_TAB,SCRIPTS},
                {MISC,FILM_TAB,SCRIPTS,FEATURES,AF,WB_TAB}
            };
            do { UI.tab=tabs[event==EXS_RIGHT][UI.tab]; }
            while(!tab_enabled(UI.tab));
            invalidate_menu();
        }
        return 1;
    case EXS_MENU:
        if(UI.visible==1){
            if(!same_scene(1)){discard();return 0;}
            close(a);UI.tab=UI.selection=0;UI.visible=2;UI.repair=0;invalidate_menu();return 1;
        }
        if(UI.visible!=2)break;
        if(UI.tab==AF){
            if(UI.selection<rows()){
                if(UI.selection==4)WB.visual^=1;
                else if(UI.selection==3){
                    RT.mf_on^=1;cancel();UI.shot.field=UI.shot.mode==SHUTTER;
                    publish_mf();
                }else AF_MODE=UI.selection;
                library_change();
            }
            invalidate_menu();return 1;
        }
        if(UI.tab==SCRIPTS){
            if(!UI.scan)next_bank(CATALOG);
            invalidate_menu();return 1;
        }
        next_bank(MENU_BANK);
        return 1;
    case EXS_DISPLAY:
        if(UI.visible){close(a);return 1;}break;

    case EXS_PREPARE:
        if(UI.snapshot.mode==15)break;
        /* fall through */
    case EXS_ISO_PAUSE:
        if(!(UI.snapshot.flags&EXS_STATE_METERED))exposure_hide(a);
        break;
    }
    return 0;
}


/* Helpers in application NOR retain their ABI. These three short operations
 * were inlined in the older UI. Strings must survive overlay changes. */
void raw_bind(const struct exs_volume *volume){
    for(unsigned i=0;i<6;i++)raw_badge[i]="RAW:1"[i];
    UI.shot.value[1]=24;UI.volume=volume;
    UI.raw_status=RT.raw_message;
    work()->slot_state.staging=WORD(0x17e1cc0);
    UI.binding=(volatile uint8_t *)(uintptr_t)volume;
    RT.mf[0]=8;RT.mf[1]=16;RT.mf_on=0;
    WB.red=WB.blue=256;
    publish_mf();
    UI.job=(volatile struct raw_job *)(UI.binding+364);
}
extern unsigned done(const char *);
void raw_sync(void){
    if(UI.armed&&!UI.flushing&&!UI.binding[RAW_ARM]&&!UI.binding[RAW_BUSY]){
        keep(RT.raw_message,"RAW INTERRUPTED");
        done(RT.raw_message);
    }
}
unsigned exspark_main(const struct exs_api *a,unsigned event){
    unsigned previous=UI.visible;
    unsigned result=process(a,event);
    if((event==EXS_UP || event==EXS_RELEASE || (event>=EXS_MENU && event<=EXS_DOWN_END) ||
        (event>=EXS_ISO_UP && event<=EXS_ISO_OK) || event>=EXS_SHOT_RIGHT)){
        RT.keys=event;RT.events|=EX_BIT(EX_BUTTON);
    }
    if((previous==2)!=(UI.visible==2))RT.events|=EX_BIT(UI.visible==2?EX_MENU_OPEN:EX_MENU_CLOSE);
    if(event==EXS_METER)RT.events|=EX_BIT(EX_METERED);
    if(event==EXS_BIND_EXT && UI.extension) {
        keep(RT.raw_message,"JPEG ONLY");keep(RT.message,"SESSION ONLY");
    }
    if(!UI.extension)return result;
    if(event==EXS_IDLE || event==EXS_LIVE_FRAME || event==EXS_OPEN){
        if(!RT.initialized || UI.monitor || ram.installed || (RT.apps&APP_CONSOLE) || (RT.job[1] && (RT.apps&APP_HISTOGRAM) && UI.visible==2 && UI.tab==MISC) || RT.running){
            if(!UI.binding[361])next_bank(APPS);
        }
    }
    return result;
}

void raw_stop(void){keep(RT.raw_message,"JPEG ONLY");done(RT.raw_message);}
