#include "internal.h"
#include "sdk/application.h"
#include "osd_memory.h"
/* The linker drops this build-time layout probe from the shipped image. */
__attribute__((used,section(".metrics"))) const unsigned layout_report[]={
    sizeof(struct runtime),offsetof(struct runtime,flags),offsetof(struct runtime,availability),
    offsetof(struct runtime,ticks),offsetof(struct runtime,trace),offsetof(struct runtime,prefs),
    offsetof(struct runtime,active),sizeof(ex_info),sizeof(ex_tile),sizeof(ex_api)
};
extern int sequence_event(const ex_api *,unsigned,ex_session *,void *,const ex_event *);
static int telemetry(uint32_t op,void *v,uint32_t n){
    if(op!=EX_GET_TICK)return EX_UNSUPPORTED;
    if(!v || n!=4)return EX_INVALID;
    *(uint32_t *)v=RT.ticks;
    return EX_OK;
}
const ex_api native_api __attribute__((used,section(".api")))={.version=EXSAPI_VERSION,.bytes=sizeof(ex_api),
    .capabilities=EX_BIT(EX_TICKS),.call=telemetry};
static int console(const ex_api *api,const ex_event *event,void *ctx){
    (void)api;(void)ctx;
    if(event->event!=EX_IDLE)return EX_OK;
    if(!(UI.snapshot.flags&EXS_STATE_PLAYBACK) || !UI.snapshot.framebuffer ||
       UI.snapshot.origin_x_slots>100 || UI.snapshot.origin_y>40 ||
       UI.visible!=2 || UI.tab!=2 || UI.dirty_row!=220 || UI.flushing || UI.confirm)return EX_BUSY;
    char line[20];
    const char *src=RT.cursor?RT.trace[(RT.cursor-1)&7]:ex_error_string(RT.last_error);
    unsigned i=0;
    while(i<19 && src[i]){line[i]=src[i];i++;}
    line[i]=0;
    for(unsigned y=0;y<9;y++){
        uint8_t row[160];
        for(unsigned x=0;x<160;x++)row[x]=2;
        if(y && y<8){
            osd_scanline(row,0,y-1,"LOG",6,6);
            osd_scanline(row,27,y-1,line,1,6);
        }
        UI.extension->display.row(19,164+y,160,row,0,0);
    }
    return EX_OK;
}
unsigned exspark_main(const struct exs_api *a,unsigned event){
    (void)a;
    for(unsigned i=0;i<2;i++){
        ex_session probe={0};
        RT.availability[i]=sequence_event(&native_api,i,&probe,0,0);
    }
    ex_session session={.subscribed=EX_BIT(EX_IDLE),.limit=1};
    if(!(RT.apps&APP_CONSOLE) || event!=EXS_IDLE)return 0;
    const ex_app app={sizeof(ex_app),EXSAPI_VERSION,1,EX_BIT(EX_TICKS),0,0,
        "Console","EXSpark",console,0};
    ex_event data={.event=EX_IDLE,.tick=RT.ticks};
    if(ex_start(&session,&app,&native_api))return 0;
    int status=ex_send(&session,&app,&native_api,&data);
    ex_stop(&session,&app,&native_api);
    return status==EX_OK;
}
