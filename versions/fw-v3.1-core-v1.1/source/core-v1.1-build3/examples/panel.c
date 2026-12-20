/* Optional Core-only build. Replace the console view with a registered
 * one-row menu. Use the existing MISC toggle to enable or remove it. */
#include "internal.h"
#include "sdk/ui.h"
static const ex_api drawing={.bytes=sizeof(ex_api),.version=EXSAPI_VERSION,
    .capabilities=EX_BIT(EX_GRAPHICS),.draw=ex_draw_to};
static const ex_field fields[]={{"RAW SLOT",0,EX_NUMBER,0,4,1,0,0,0}};
static const ex_menu menu={"Capture",fields,1};
static int panel(const ex_api *api,ex_surface *surface,void *arg){
    ex_cursor cursor={0};
    return ex_menu_draw(&menu,&cursor,arg,1,api,surface);
}
unsigned exspark_main(const struct exs_api *a,unsigned event){
    (void)a;
    if(event!=EXS_IDLE || !(RT.apps&APP_CONSOLE) || UI.visible!=2 || UI.tab!=2 ||
       UI.dirty_row!=220 || !(UI.snapshot.flags&EXS_STATE_PLAYBACK) ||
       !UI.snapshot.framebuffer || UI.snapshot.origin_x_slots>100 ||
       UI.snapshot.origin_y>40 || UI.flushing || UI.binding[RAW_BUSY])return 0;
    const struct partition_api *svc=(const void *)UI.extension;
    if(RT.initialized!=1 || ram.cache_base!=POOL_BASE+((header_word(16)+1023u)&~1023u) ||
       svc->request(POOL_SIZEOF,ram.cache_base,POOL_VERSION)!=100*1024)return 0;
    int32_t slot=UI.armed;
    ex_ui panels={0};
    uint8_t *pixels=(void *)(ram.cache_base+4096+384*240);
    ex_surface surface={pixels,160,9,160,{0,0,160,9},{0}};
    for(unsigned i=0;i<1440;i++)pixels[i]=2;
    if(ex_register(&panels,(ex_panel){&menu,panel,&slot,0}))return 0;
    if(ex_panels(&panels,&drawing,&surface))return 0;
    for(unsigned i=0;i<9;i++)UI.extension->display.row(19,164+i,160,pixels+i*160,0,0);
    return 1;
}
