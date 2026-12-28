#include "sdk/image.h"
/* Standard capture only. Keep the SDK frame query and generic packed-pixel
 * primitives. No recipe, mutable sensor buffer or second save is offered. */
static int raw_acquire(uint32_t token,ex_tile *tile){
    if(!tile || !token || token!=RT.token || RT.active.token!=token)return EX_STALE;
    *tile=RT.active;return EX_OK;
}
static int raw_release(ex_tile *tile){
    if(!tile || !tile->token || tile->token!=RT.token)return EX_STALE;
    RT.token=tile->token=0;tile->packed=0;return EX_OK;
}
static int raw_control(uint32_t op,void *arg,uint32_t size){
    if(!arg)return EX_INVALID;
    if(op==EX_GET_FRAME && size==sizeof(ex_frame)){
        *(ex_frame *)arg=RT.frame;return EX_OK;
    }
    if(op==EX_SET_SAVE && size==4){
        if(RT.token)return EX_BUSY;
        unsigned choice=*(unsigned *)arg;
        return choice==EX_SAVE_ORIGINAL?EX_OK:EX_UNSUPPORTED;
    }
    return EX_UNSUPPORTED;
}
const ex_api capture_api __attribute__((used,section(".api")))={.version=EXSAPI_VERSION,.bytes=sizeof(ex_api),
    .capabilities=EX_BIT(EX_PACKED)|EX_BIT(EX_RAW_CANCEL)|EX_BIT(EX_CFA_STATS),
    .call=raw_control,.acquire=raw_acquire,.release=raw_release,.pixels=ex_pixels,.statistics=ex_statistics};
static int capture_begin(void){
    if(RT.flags&1){RT.flags&=~1u;return EX_CANCEL;}
    RT.events|=EX_BIT(EX_RAW_READY)|EX_BIT(EX_BEFORE_SAVE);
    RT.frame=(ex_frame){1616,1203,2048,COUNT*512,10,EX_MSB10,
        {EX_YELLOW,EX_CYAN,EX_GREEN,EX_MAGENTA},{0,0,1616,1203},-1,-1,
        ++RT.sequence,UI.armed,W(0x17ef2fc),W(0x17ef300),W(0x17dd84c)};
    RT.job[2]=0;
    for(unsigned i=0;i<4;i++)for(unsigned j=0;j<16;j++)RT.results[i][j]=0;
    return EX_OK;
}
