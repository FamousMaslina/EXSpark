/* The menu paints only at foreground playback callbacks. */
#include "internal.h"
#include "menu.h"
/* A single scanline keeps the complete GUI within the existing core heap.
 * Only firmware converts logical columns to packed Olympus OSD slots. */
static __attribute__((noinline)) void text(uint8_t *row,uint32_t y,uint32_t x,uint32_t top,const char *s,uint32_t shade) {
    if (y<top || y>=top+7) return;
    osd_scanline(row,x,y-top,s,shade,6);
}
#define legacy ((const char *)0xc9c28u)
/* Two rebuildable panel caches, including the cursor and feature flags.
 * Tags describe the visible choices. Status text and file names are never
 * used as addresses. Misses always take the normal resident renderer. */
extern int cache_row(unsigned,uint8_t *,unsigned);
static void menu_row(uint8_t *row,uint32_t y) {
    unsigned highlight=55+UI.selection*12;
    for(unsigned i=0;i<WORDS;i++)row[i]=y>=highlight&&y<highlight+11?GRAY:BLACK;
    text(row,y,17,28,"EXSPARK   V1.2-RC1",WHITE);
    static const char tabs[][30]={"[FEATURES] AF  SCRIPTS  MISC",
        " FEATURES  AF [SCRIPTS] MISC"," FEATURES  AF  SCRIPTS [MISC]",
        " FEATURES [AF] SCRIPTS  MISC"};
    text(row,y,17,43,tabs[UI.tab],WHITE);
    static const char *const titles[]={legacy,legacy+8,legacy+24,legacy+40,
        legacy+120,legacy+56,legacy+136,"RAW HISTOGRAM","DEBUG CONSOLE"};
    const unsigned enabled[]={UI.armed&&!UI.flushing,UI.exposure,!UI.iso_disabled,0,UI.lua,
                              UI.experimental,UI.monitor,RT.apps&APP_HISTOGRAM,RT.apps&APP_CONSOLE};
    for(unsigned i=0;i<rows();i++){
        unsigned top=57+12*i,j=i+(UI.tab==MISC?SPEED_ROW:0);
        const char *title,*value;
        if(UI.tab==AF){
            static const char names[][14]={"STOCK","COMBINED","PRIMARY","MANUAL FOCUS"};
            title=names[i];
            value=(i==3?RT.mf_on:AF_MODE==i)?"[ON]":"[OFF]";
        }else if(UI.tab==SCRIPTS){
            title=UI.items[i].name;
            value=UI.active==i+1?"[ON]":"[OFF]";
        }else{
            title=titles[j];
            value=enabled[j]?"[ON]":"[OFF]";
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
    if(UI.tab==AF){
        if(!rows())text(row,y,17,61,af_available()?"INFINITY - FIXED FOCUS":"REQUIRES FW V3.2-RC1",WHITE);
        else{
            text(row,y,17,113,"AF SCORES ARE EXPERIMENTAL",WHITE);
            text(row,y,17,127,"AUTO - AF ONLY",WHITE);
            text(row,y,17,139,"A/S/M - MF IF ENABLED",WHITE);
            text(row,y,17,151,"MF APPLIES AT HALF PRESS",WHITE);
        }
    }
    if(UI.tab==SCRIPTS&&!rows())text(row,y,17,59,UI.lua?"NO SCRIPTS":"ENABLE LUA IN FEATURES",WHITE);
    if(UI.tab==FEATURES)text(row,y,17,163,UI.confirm?"DOWN - YES / OK - SET":UI.raw_status,WHITE);
    text(row,y,17,175,UI.status,WHITE);
    text(row,y,17,190,"LEFT/RIGHT TABS   UP/DOWN ROW",GRAY);
    text(row,y,17,203,"OK CHANGE       DISPLAY CLOSE",WHITE);
}
static __attribute__((noinline)) void render(void) {
    uint8_t row[WORDS];
    uint32_t stop=UI.dirty_row+RENDER_ROWS;
    if (stop>MENU_END) stop=MENU_END;
    for (uint32_t y=UI.dirty_row;y<stop;y++) {
        if(UI.tab>=MISC)menu_row(row,y); /* Two caches only. */
        else if(!cache_row(y,row,0)){menu_row(row,y);cache_row(y,row,1);}
        UI.extension->display.row(10,y,210,row+10,0,0);
    }
    UI.dirty_row=stop;
}


unsigned exspark_main(const struct exs_api *a,unsigned event){
    if(event==EXS_IDLE && RT.job[0] && RT.initialized==1 && !ram.first){
        const struct partition_api *svc=(const void *)UI.extension;
        ram.render_cache=svc && svc->request(POOL_SIZEOF,ram.cache_base,POOL_VERSION)==100*1024;
    }
    (void)a;
    render();
    ram.render_cache=0;
    /* Leave the full main > apps > processing > resources chain for
     * the idle after the last row. Earlier strips can service the monitor
     * immediately, without delaying its 1 KiB checks for a whole redraw. */
    if(UI.dirty_row<MENU_END && RT.job[0] &&
       (UI.monitor||ram.installed||RT.running||(RT.apps&APP_CONSOLE)))next_bank(APPS);
    if(UI.visible==2 && UI.dirty_row==MENU_END && UI.tab==MISC)RT.job[1]=1;
    return 1;
}
