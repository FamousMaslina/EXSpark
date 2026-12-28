/* The menu paints only at foreground playback callbacks. */
#include "internal.h"
#include "menu.h"
#include "exposure.h"
extern void apply(void);
enum { SLOW=3, FAST=35 };
static int choose(void){
        unsigned choice=row_id(UI.selection);
        if(UI.tab==FILM_TAB){
            if(UI.selection<rows()){
                select_film(UI.selection);
                RT.paper=PAPER_OFF;
                SERVICE.paper=0;
                library_change();
                UI.dirty_row=MENU_TOP;
            }
            return 1;
        }
        if(UI.confirm==2){
            UI.confirm=0;
            if(UI.tab==WB_TAB && choice==RESET_WB_ROW && rc2()){
                /* AF visualization shares the WB preference record. */
                WB=(struct wb_settings){.red=256,.blue=256,.visual=WB.visual};
                RT.paper=PAPER_OFF;
                RT.save_wb=RT.editing=RT.draft=0;
                SERVICE.paper=0;
                publish_wb();
                library_change();
            }else if(UI.tab==FEATURES && choice==FLUSH_ROW){
                UI.extension->write_sector(0,0,0,0);
                library_cancel();raw_toggle(1);UI.preferred_raw=0;library_change();
            }
            UI.dirty_row=MENU_TOP;
            return 1;
        }
        if(UI.tab==WB_TAB && !rc2())return 1;
        if(choice>=WB_ROW && choice<=PRESET_ROW){
            next_bank(COLOR_BANK);return 1;
        }
        if(choice==LUA_ROW){
            if(!scripts_available())return 1;
            UI.lua^=1;
            if(!UI.lua){library_cancel();UI.active=0;script_reset();}
        }
        else if(choice==MONITOR_ROW){
            UI.monitor^=1;
            UI.dirty_row=MENU_TOP;return 1;
        }else if(choice==HISTOGRAM_ROW)RT.apps^=APP_HISTOGRAM;
        else if(choice==CONSOLE_ROW)RT.apps^=APP_CONSOLE;
        else if(choice==RAW_ROW){
            hal_toggle_raw();
        }
        else if(choice==FLUSH_ROW || choice==RESET_WB_ROW)UI.confirm=1;
        else if(choice==SPEED_ROW){
            UI.experimental^=1;
            if(!UI.experimental){
                if(UI.shot.value[1]<SLOW)UI.shot.value[1]=SLOW;
                if(UI.shot.value[1]>FAST)UI.shot.value[1]=FAST;
                apply();
            }
        }
        else if(choice==HIGH_ROW){
            HIGH_ISO=!HIGH_ISO;
            if(HIGH_ISO)UI.iso_disabled=0;
            if(UI.binding[ISO_REQUEST]>5)UI.binding[ISO_REQUEST]=0;
            UI.cursor=0;
        }
        else if(choice==EXP_ROW)UI.exposure^=1;
        else {
            /* No hidden manual request when DOWN is unavailable. */
            UI.iso_disabled^=1;
            HIGH_ISO=0;
            UI.cursor=0;
            UI.binding[ISO_REQUEST]=0;
        }
        if(!UI.confirm){arrange();library_change();}
        UI.dirty_row=MENU_TOP;return 1;
}

/* A single scanline keeps the complete GUI within the existing core heap.
 * Only firmware converts logical columns to packed Olympus OSD slots. */
static __attribute__((noinline)) void text(uint8_t *row,uint32_t y,uint32_t x,uint32_t top,const char *s,uint32_t shade) {
    if (y<top || y>=top+7) return;
    osd_scanline(row,x,y-top,s,shade,6);
}
#define legacy ((const char *)0xc9c28u)
/* Only the Scripts tab still uses a rebuildable panel cache.
 * Tags describe the visible choices. Status text and file names are never
 * used as addresses. Misses always take the normal resident renderer. */
extern int cache_row(unsigned,uint8_t *,unsigned);
static void menu_row(uint8_t *row,uint32_t y) {
    unsigned step=12;
    unsigned highlight=55+UI.selection*step;
    for(unsigned i=0;i<WORDS;i++)row[i]=y>=highlight&&y<highlight+step-1?GRAY:BLACK;
    text(row,y,17,28,"EXSPARK   V1.4.1",WHITE);
    if(y>=43 && y<50){
        static const char *const names[]={"FEATURES","SCRIPTS","MISC","AF","WB","FILM"};
        static const unsigned char order[]={FEATURES,AF,WB_TAB,FILM_TAB,SCRIPTS,MISC};
        char line[35], *out=line;
        for(unsigned j=0;j<sizeof(order);j++){
            unsigned tab=order[j];
            if(!tab_enabled(tab))continue;
            *out++=tab==UI.tab?'[':' ';
            for(const char *p=names[tab];*p;) *out++=*p++;
            if(tab==UI.tab)*out++=']';
        }
        *out=0;
        text(row,y,10,43,line,WHITE);
    }
    if(y==52)for(unsigned x=17;x<213;x++)row[x]=WHITE;

    static const char *const titles[]={legacy,legacy+8,legacy+24,legacy+40,
        legacy+120,"WHITE BALANCE","RED GAIN","BLUE GAIN","AMBER / BLUE","GREEN / MAGENTA","WHITE PAPER","LOAD WB PRESET","RESET WB",legacy+56,legacy+136,"RAW HISTOGRAM","DEBUG CONSOLE","HIGH ISO"};
    const unsigned enabled[]={hal_raw(),UI.exposure,!UI.iso_disabled,0,UI.lua,0,0,0,0,0,0,0,0,
                              UI.experimental,UI.monitor,RT.apps&APP_HISTOGRAM,RT.apps&APP_CONSOLE,HIGH_ISO};
    for(unsigned i=0;i<rows();i++){
        char number[9];
        unsigned top=57+step*i,j=row_id(i);
        const char *title,*value;
        if(UI.tab==FILM_TAB){
            title=i?FILMS.items[i-1].label:"FILM OFF";
            value=FILMS.active==i?"[ON]":0;
        }else if(UI.tab==AF){
            static const char names[][19]={"STOCK","COMBINED","PRIMARY","MANUAL FOCUS","AF VISUALIZATION"};
            title=names[i];
            value=(i==4?WB.visual:i==3?RT.mf_on:AF_MODE==i)?"[ON]":"[OFF]";
        }else if(UI.tab==SCRIPTS){
            title=UI.items[i].name;
            value=UI.active==i+1?"[ON]":"[OFF]";
        }else{
            title=titles[j];
            value=enabled[j]?"[ON]":"[OFF]";
            if(j==WB_ROW)value=WB.manual?"MANUAL":"STOCK";
            if(j==PAPER_ROW)value=RT.paper==PAPER_ARMED?"[ON]":"[OFF]";
            if(j==PRESET_ROW){
                static const char labels[][7]={"BASE","WB 1","WB 2","WB 3","WB 4","WB 5"};
                value=RT.editing && UI.selection==i?labels[RT.draft]:"[LOAD]";
            }
            if(j>=RED_ROW && j<=GM_ROW && y>=top && y<top+7){
                int edit=RT.editing && UI.selection==i;
                int n=edit?RT.draft:j==RED_ROW?WB.red:j==BLUE_ROW?WB.blue:
                                      j==AB_ROW?WB.amber:WB.magenta;
                char *q=number;
                if(edit)*q++='[';
                if(j>=AB_ROW && n)*q++=j==AB_ROW?(n<0?'B':'A'):(n<0?'G':'M');
                q=decimal(q,n<0?-n:n);
                if(edit)*q++=']';
                *q=0;value=number;
            }
            if(j==FLUSH_ROW || j==RESET_WB_ROW){
                if(UI.confirm){
                    title=j==RESET_WB_ROW?"RESET WB TO STOCK?":"ERASE RAW 1-4?";
                    value=UI.confirm==2?"[YES]":"[NO]";
                }else value=0;
            }
        }
        text(row,y,17,top,title,WHITE);
        if(value)text(row,y,182,top,value,WHITE);
    }
    if(UI.tab==AF){
        if(!rows())text(row,y,17,61,af_available()?"INFINITY - FIXED FOCUS":"REQUIRES FW V3.2-RC2",WHITE);
        else{
            text(row,y,17,119,"AF SCORES ARE EXPERIMENTAL",WHITE);
            text(row,y,17,131,"AUTO - AF ONLY",WHITE);
            text(row,y,17,143,"A/S/M - MF IF ENABLED",WHITE);
            text(row,y,17,155,"MF APPLIES AT HALF PRESS",WHITE);
            if(rc2())text(row,y,17,167,"GREEN BOX - ESTIMATED AREA",WHITE);
        }
    }
    if(UI.tab==FILM_TAB){
        if(!film_available())text(row,y,17,61,"REQUIRES FW V3.2-RC4",WHITE);
        else{
            unsigned n=UI.selection;
            if(n && n<=FILMS.count){
                const struct recipe *r=&FILMS.items[n-1];
                char file[13];
                for(unsigned j=0;j<8;j++)file[j]=r->file[j];
                file[8]=0;
                text(row,y,17,148,file,WHITE);
                text(row,y,90,148,(r->control&0xff0000)?"FIXED WB":"RELATIVE WB",WHITE);
            }
            text(row,y,17,161,FILMS.errors?"CHECK FILES - MAX 7":
                 !FILMS.count?"NO FLM FILES IN EXSPARK/FILM":"JPEG ONLY - OVERRIDES WB",WHITE);
            text(row,y,17,177,UI.status,WHITE);
        }
        text(row,y,17,202,"OK APPLY   L/R TABS   DISP EXIT",WHITE);
        return;
    }
    if(UI.tab==SCRIPTS&&!rows())text(row,y,17,59,UI.lua?"NO SCRIPTS":"ENABLE LUA IN FEATURES",WHITE);
    if(UI.tab==WB_TAB && !rows())text(row,y,17,61,"REQUIRES FW V3.2-RC2",WHITE);
    if(UI.tab==FEATURES || UI.tab==WB_TAB){
        unsigned choice=row_id(UI.selection);
        text(row,y,17,181,UI.confirm?"DOWN - YES / OK - SET":
             RT.editing && choice==PRESET_ROW?"LEFT/RIGHT  BASE OR WB 1-5":
             RT.editing?"LEFT/RIGHT 1    UP/DOWN 10":
             choice==HIGH_ROW?"EXPERIMENTAL ISO 500-1600":
             choice==PAPER_ROW?"LIVE VIEW - AIM WHITE - OK":
             choice==RESET_WB_ROW?"RESTORE STOCK WHITE BALANCE":
             UI.tab==WB_TAB?(film_available() && FILMS.active?"FILM OVERRIDES WB IN STILLS":"OK SELECT OR EDIT"):UI.raw_status,WHITE);
        text(row,y,17,192,UI.status,WHITE);
        text(row,y,17,204,RT.editing?"OK APPLY       DISPLAY CANCEL":"L/R TABS   OK SET   DISP CLOSE",WHITE);
        return;
    }
    text(row,y,17,175,UI.status,WHITE);
    text(row,y,17,190,"LEFT/RIGHT TABS   UP/DOWN ROW",GRAY);
    text(row,y,17,203,"OK CHANGE       DISPLAY CLOSE",WHITE);
}
static __attribute__((noinline)) void render(void) {
    uint8_t row[WORDS];
    uint32_t stop=UI.dirty_row+RENDER_ROWS;
    if (stop>MENU_END) stop=MENU_END;
    for (uint32_t y=UI.dirty_row;y<stop;y++) {
        if(UI.tab!=SCRIPTS)menu_row(row,y); /* Two caches only. */
        else if(!cache_row(y,row,0)){menu_row(row,y);cache_row(y,row,1);}
        UI.extension->display.row(10,y,210,row+10,0,0);
    }
    UI.dirty_row=stop;
}


unsigned exspark_main(const struct exs_api *a,unsigned event){
    if(event==EXS_MENU)return choose();
    if(UI.tab==SCRIPTS && event==EXS_IDLE && RT.job[0] && RT.initialized==1 && !ram.first){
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
