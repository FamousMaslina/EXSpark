#include "internal.h"
#include "sdk/screen.h"
#include "sdk/image.h"
#include "font.h"
const ex_api imaging_api __attribute__((used,section(".api")))={
    .bytes=sizeof(ex_api),.version=EXSAPI_VERSION,.capabilities=EX_BIT(EX_IMAGE)|EX_BIT(EX_GRAPHICS),
    .process=ex_process,.draw=ex_draw_to};
static void glyphs(void){
    volatile uint8_t *p=(void *)ram.cache_base;
    for(unsigned i=0;i<4096;i++)p[i]=0;
    for(unsigned i=0;font_keys[i];i++){
        unsigned ch=font_keys[i];
        if(ch<96)for(unsigned y=0;y<7;y++)for(unsigned x=0;x<5;x++)
            p[40*ch+5*y+x]=(font[i][x]>>y)&1;
    }
    for(unsigned i=0;i<384;i++)*(volatile unsigned *)(p+4096+240*i)=0;
    RT.job[0]=1;
}
static void histogram(void){
    unsigned peak=0;
    for(unsigned i=0;i<4;i++)for(unsigned j=0;j<16;j++)
        if(RT.results[i][j]>peak)peak=RT.results[i][j];
    if(!peak)return;
    /* A single scanline and a bounded draw on menu completion. */
    uint8_t row[160];
    for(unsigned y=0;y<12;y++){
        for(unsigned x=0;x<160;x++)row[x]=2;
        for(unsigned i=0;i<4;i++)for(unsigned j=0;j<16;j++){
            if(RT.results[i][j]*12 >= peak*(12-y)){
                unsigned x=40*i+2*j;
                row[x]=row[x+1]=i&1?6:1;
            }
        }
        UI.extension->display.row(19,163+y,160,row,0,0);
    }
}
unsigned exspark_main(const struct exs_api *a,unsigned event){
    (void)a;
    const struct partition_api *svc=(const void *)UI.extension;
    if(RT.initialized!=1 || ram.cache_base!=POOL_BASE+((header_word(16)+1023u)&~1023u) ||
       svc->request(POOL_SIZEOF,ram.cache_base,POOL_VERSION)!=100*1024)return 0;
    if(!RT.job[0]){glyphs();next_bank(RESOURCES);}
    if(event==EXS_IDLE && UI.visible==2 && UI.tab==2 && UI.dirty_row==220 &&
       UI.snapshot.framebuffer && UI.snapshot.origin_x_slots<=100 && UI.snapshot.origin_y<=40 &&
       !UI.binding[RAW_BUSY] && (UI.snapshot.flags&EXS_STATE_PLAYBACK)){
        RT.job[1]=0;
        if(RT.apps&APP_CONSOLE)next_bank(RESOURCES);
        else if((RT.apps&APP_HISTOGRAM) && RT.job[2])histogram();
    }
    return 1;
}
