/* White paper, WB editing and metered focus marks share one overlay.
 * Never retain pointers to strings or code across bank switches. */
#include "internal.h"
#include "menu.h"
#include "exposure.h"

static void commit_balance(void){
    publish_wb();
    library_change();
}
/* Only OK in the live photo context starts the reference gain override.
 * The arm flag lives in Core so the stock mode and input handlers can run.
 * Never request a transition from the firmware. */
static void begin_paper(void){
    if(WORD(0x17dd7dc)==2 || BYTE(0x17e1dda)){
        RT.paper=PAPER_FAILED;RT.last_cycle=0;
        return;
    }
    RT.last_cycle=RT.good=0;
    for(unsigned i=0;i<3;i++)RT.sums[i]=0;
    SERVICE.frames=SERVICE.cycles=0;
    SERVICE.paper=1;
    RT.paper=PAPER_READING;
}
/* Stock 4f844 transfers one grid at a time. 4f94c runs after the
 * blue grid. Read once per completed cycle, skipping the initial grids
 * while the known gain pair takes effect. No acquisition or DMA here. */
static void sample(void){
    unsigned cycle=SERVICE.cycles;
    if(cycle!=RT.last_cycle && cycle>2){
        RT.last_cycle=cycle;
        unsigned sums[3]={0};
        unsigned valid=0;
        for(unsigned y=4;y<12;y++)for(unsigned x=4;x<12;x++){
            const volatile int16_t *cell=(const volatile int16_t *)0x17eecac+16*y+x;
            int r=cell[0],g=cell[256],b=cell[512];
            if(r<131 || g<131 || b<131 || r>=32700 || g>=32700 || b>=32700)continue;
            sums[0]+=r;sums[1]+=g;sums[2]+=b;
            valid++;
        }
        if(valid>=56 && RT.good<3){
            for(unsigned i=0;i<3;i++)RT.sums[i]+=sums[i];
            RT.good++;
        }
    }
    if(cycle<5 && SERVICE.frames<90)return;
    SERVICE.paper=0;
    RT.paper=PAPER_FAILED;
    RT.last_cycle=0;
    if(RT.good>=2 && RT.sums[0] && RT.sums[2]){
        /* Undo the 256/128 monitor gain. Three 64-cell grids fit in
         * 32 bits even at the accepted maximum and after the shift. */
        unsigned green=RT.sums[1]<<8;
        unsigned r=quotient(green,RT.sums[0]),b=quotient(green,RT.sums[2]);
        if(r-128<=383 && b-128<=383){
            WB.red=r;WB.blue=b;WB.amber=WB.magenta=0;WB.manual=1;
            publish_wb();
            RT.save_wb=1;
            RT.paper=PAPER_SET;
        }
    }
}

extern void paint_layers(unsigned op);
/* The temporary label and cross replace the preview panels. Their
 * underlays use the existing bounded renderer. Leave Lua's claim intact. */
static void prompt(const struct exs_api *api){
    unsigned before=RT.paper;
    if(before==PAPER_READING){
        if(!SERVICE.paper){RT.paper=PAPER_FAILED;RT.last_cycle=0;}
        else sample();
    }else if(before>=PAPER_SET && ++RT.last_cycle>=24)RT.paper=PAPER_OFF;
    if(before!=RT.paper)exposure_hide(api);
    if(!RT.paper)return;
    if(layers){paint_layers(1);return;}
    struct rect prior=claims[SCRIPT];
    claims[SCRIPT]=(struct rect){0,0,230,240};
    if(RT.paper<=PAPER_READING)osd_add(SCRIPT,113,116,"+",0);
    const char *label=RT.paper==PAPER_ARMED?"[SET WB]":RT.paper==PAPER_READING?
                       "READING":RT.paper==PAPER_SET?"WB SET":"WB FAILED";
    unsigned len=0;
    while(label[len])len++;
    osd_add(SCRIPT,115-3*len,136,label,0);
    claims[SCRIPT]=prior;
    paint_layers(0);
}
/* Initialize editable gains without changing the Olympus selector or the
 * calibration copy. Index zero is the unscaled base, not Auto. */
static void preset(unsigned index){
    static const uint16_t scale[][2]={
        {256,256},{236,227},{142,345},{205,258},{241,219},{226,226}
    };
    unsigned red=WORD(0x17e1ffc),blue=WORD(0x17e2004);
    if(WORD(0x17e2000)!=128 || red>1023 || blue>1023 || !red || !blue)red=blue=256;
    WB.red=limited((red*scale[index][0])>>8);
    WB.blue=limited((blue*scale[index][1])>>8);
    WB.magenta=WB.amber=0;
}
static void edit(unsigned key){
    unsigned row=row_id(UI.selection);
    UI.dirty_row=MENU_TOP;
    if(!RT.editing){
        if(row==PAPER_ROW){
            RT.paper=RT.paper==PAPER_ARMED?PAPER_OFF:PAPER_ARMED;
            UI.dirty_row=MENU_TOP;
            return;
        }
        if(row==WB_ROW){WB.manual^=1;commit_balance();return;}
        RT.draft=row==PRESET_ROW?0:row==RED_ROW?WB.red:row==BLUE_ROW?WB.blue:
                 row==AB_ROW?WB.amber:WB.magenta;
        RT.editing=1;
    }else if(key==EXS_MENU){
        if(row==PRESET_ROW)preset(RT.draft);
        if(row==RED_ROW)WB.red=RT.draft;
        if(row==BLUE_ROW)WB.blue=RT.draft;
        if(row==AB_ROW)WB.amber=RT.draft;
        if(row==GM_ROW)WB.magenta=RT.draft;
        WB.manual=1;
        RT.editing=0;
        commit_balance();
    }else{
        /* E3 is physical Right, reported as EXS_LEFT by playback. */
        int n=RT.draft+(key==EXS_LEFT?1:key==EXS_RIGHT?-1:key==EXS_UP?10:-10);
        if(row==PRESET_ROW)RT.draft=n<0?0:n>5?5:n;
        else if(row<AB_ROW)RT.draft=limited(n);
        else RT.draft=n<-9?-9:n>9?9:n;
    }
}

/* The OSD services handle two packed samples per logical column. Only
 * borrow a transparent outline. On retirement preserve changed pixels. */
static int outline(unsigned radius,unsigned shade,unsigned mode){
    uint8_t line[116],save[116]={0};
    for(unsigned i=0;i<116;i++)line[i]=shade;
    unsigned h=radius==29?30:60;
    for(unsigned y=120-h;y<120+h;y++){
        unsigned width=y==120-h || y==119+h?2*radius:1;
        for(unsigned x=115-radius;x<115+radius;x+=2*radius-1){
            if(!mode){
                for(unsigned j=x*2;j<(x+width)*2;j++){
                    unsigned index=(j*205)>>10;
                    unsigned bits=HALF(0x1000000+184*y+2*index);
                    if((bits>>(12-3*(j-5*index)))&7)return 0;
                }
            }else{
                for(unsigned j=0;j<width;j++)save[j]=0;
                UI.extension->display.row(x,y,width,line,save,mode==2?2:0);
            }
            if(width>1)break;
            save[0]=0;
        }
    }
    return 1;
}
static void focus(unsigned event){
    if(event==EXS_METER_END){
        if(RT.box)outline(RT.box&255,RT.box>>8,2);
        RT.box=0;
        return;
    }
    unsigned result=SERVICE.focus;
    SERVICE.focus=0;
    if(WORD(0x17dd7f0)-1>1 || UI.snapshot.mode!=15 || !(UI.snapshot.flags&EXS_STATE_PHOTO) ||
       BYTE(0x17dd8a8) || BYTE(0x17f07fc) || result<=1 ||
       result!=WORD(0x17e30a0) || (result&0xffffff)!=WORD(0x17ef354) ||
       WORD(0x17ef354)!=WORD(0x17ef324) || RT.box)return;
    unsigned code=result>>24;
    if(code!=0 && code!=16 && code!=17)return;
    unsigned palette=BYTE(0x17f1154);
    if(palette>2 && palette!=5)return;
    unsigned green=palette==5?5:3;
    unsigned radius=code?57:29;
    if(outline(radius,green,0)){
        outline(radius,green,1);
        RT.box=radius|(green<<8);
    }
}
unsigned exspark_main(const struct exs_api *api,unsigned event){
    (void)api;
    if(!rc2())return 0;
    if(event==EXS_METER || event==EXS_METER_END)focus(event);
    else if(event==EXS_LIVE_FRAME){
        prompt(api);
        if(RT.job[0] && (UI.monitor||ram.installed||RT.running||(RT.apps&APP_CONSOLE)))
            next_bank(APPS);
    }
    else if(event==EXS_ISO_OK)begin_paper();
    else edit(event);
    return 1;
}
