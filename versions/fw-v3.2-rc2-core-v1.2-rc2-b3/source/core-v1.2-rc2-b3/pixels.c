#include "sdk/image.h"
#include "internal.h"
static int valid(const ex_tile *t,ex_rect r){
    if(!t || !t->token || t->token!=RT.token || !t->packed)return EX_STALE;
    if(!r.w || r.h!=1 || r.y!=t->region.y || r.x<t->region.x ||
       r.x+r.w>t->region.x+t->region.w || t->bytes*4u<t->region.w*5u)return EX_INVALID;
    return EX_OK;
}
int ex_pixels(ex_tile *t,ex_rect r,uint16_t *data,uint32_t pitch,uint32_t write){
    int e=valid(t,r);
    if(e)return e;
    if(!data || pitch<r.w || write>1)return EX_INVALID;
    if(write && !(t->flags&1))return EX_UNSUPPORTED;
    for(unsigned i=0;i<r.w;i++){
        unsigned x=i+r.x-t->region.x,shift=6-2*(x&3);
        uint8_t *p=t->packed+x+x/4;
        unsigned bits=p[0]*256u+p[1],v=(bits>>shift)&1023;
        if(write){
            if(data[i]>1023)return EX_INVALID;
            bits^=(v^data[i])<<shift;
            p[0]=bits>>8;p[1]=bits;
        }else data[i]=v;
    }
    return EX_OK;
}
int ex_statistics(ex_tile *t,ex_rect r,ex_stats *s){
    int e=valid(t,r);
    if(e)return e;
    if(!s || s->samples>UINT32_MAX-r.w || s->sum>UINT32_MAX-r.w*1023u)return EX_INVALID;
    if(!s->samples)s->minimum=1023;
    for(unsigned i=0;i<r.w;i++){
        unsigned x=i+r.x-t->region.x;
        const uint8_t *p=t->packed+x+x/4;
        unsigned v=((p[0]*256u+p[1])>>(6-2*(x&3)))&1023;
        if(s->hist)s->hist[1024*((r.y&1)*2+((r.x+i)&1))+v]++;
        if(v<s->minimum)s->minimum=v;
        if(v>s->maximum)s->maximum=v;
        s->low+=v==0;s->high+=v==1023;s->sum+=v;s->samples++;
    }
    return EX_OK;
}
