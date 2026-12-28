#include "internal.h"
static unsigned pool(unsigned op,unsigned bytes){
    return ((const struct partition_api *)UI.extension)->request(op,bytes,POOL_VERSION);
}
static unsigned *guard(struct allocation *p){
    return (unsigned *)((p->address+4+p->align-1)&~(unsigned)(p->align-1));
}
static uint32_t cookie(struct allocation *p){return 0x43acb103u^p->address^p->owner^p->size;}
static unsigned space(struct allocation *p){return (p->size+p->align+4+31)&~31u;}
static int intact(struct allocation *p){
    if(pool(POOL_SIZEOF,p->address)!=space(p))return 0;
    unsigned *ptr=guard(p);
    return ptr[-1]==cookie(p) && ptr[(p->size+3)/4]==~cookie(p);
}
static void release(struct allocation *p){
    RT.current-=space(p);
    pool(POOL_FREE,p->address);p->address=0;
}
int ex_allocator(uint32_t op,ex_alloc *arg){
    unsigned owner=RT.app_id;
    const struct loader *s=(const void *)UI.volume;
    if(!arg || owner>=8)return EX_INVALID;
    if(RT.initialized!=1 || !s->pool.frame || s->pool.fault || UI.binding[RAW_BUSY])return EX_BUSY;
    struct allocation *slot=0,*prior=0;
    unsigned used=0,holes=0,free=0,end=0,nslots=0;
    unsigned limit=RT.app_limits[owner];
    if(!limit)limit=POOL_SIZE;
    for(unsigned i=0;i<16;i++){
        struct allocation *p=RT.blocks+i;
        if(!p->address){slot=p;continue;}
        if(!intact(p)){
            RT.initialized=2;pool(POOL_FAULT,0);RT.last_error=EX_CORRUPT;
            return EX_CORRUPT;
        }
        if((p->owner&7)==owner){
            used+=space(p);
            if(guard(p)==arg->ptr)prior=p;
        }
    }
    if(op==EX_MEASURE){
        unsigned largest=pool(POOL_LARGEST,0);
        for(unsigned i=0;i<POOL_SLOTS;i++){
            unsigned span=s->pool.slots[i].span;
            if(!span)break;
            unsigned start=span&65535;
            holes+=start>end;free+=start-end;end=span>>16;nslots++;
        }
        free+=POOL_SIZE/32-end;
        arg->stats=(ex_memory){POOL_SIZE,free*32,slot&&nslots<POOL_SLOTS?largest:0,RT.current,
            RT.peak,RT.failures,holes,used,limit};
        return EX_OK;
    }
    if(op==EX_LIMIT){
        if(!arg->size || arg->size>POOL_SIZE || arg->size<used)return EX_INVALID;
        RT.app_limits[owner]=arg->size;return EX_OK;
    }
    if(op==EX_FREE || op==EX_RESIZE){
        if(!prior)return EX_STALE;
        if(op==EX_FREE){release(prior);arg->ptr=0;return EX_OK;}
    }else if(op!=EX_ALLOC && op!=EX_ZERO && op!=EX_SCRATCH)return EX_UNSUPPORTED;
    else prior=0;
    unsigned align=arg->align?arg->align:(prior?prior->align:32);
    if(!arg->size || arg->size>POOL_SIZE || align<4 || align>4096 || (align&(align-1)))return EX_INVALID;
    struct allocation a={0,arg->size,prior?prior->owner:owner|(op==EX_SCRATCH?8u:0),align};
    unsigned bytes=space(&a);
    if(!slot || bytes+used-(prior?space(prior):0)>limit || !(a.address=pool(POOL_ALLOC,bytes))){
        RT.failures++;RT.events|=EX_BIT(EX_PRESSURE);RT.last_error=EX_SPACE;return EX_SPACE;
    }
    unsigned *p=guard(&a);
    p[-1]=cookie(&a);p[(a.size+3)/4]=~cookie(&a);
    uint8_t *d=(void *)p;
    if(op==EX_ZERO)for(unsigned j=0;j<a.size;j++)d[j]=0;
    *slot=a;
    RT.current+=bytes;
    if(RT.current>RT.peak)RT.peak=RT.current;
    if(bytes+used>RT.app_peaks[owner])RT.app_peaks[owner]=bytes+used;
    if(prior){
        const uint8_t *src=arg->ptr;
        for(unsigned j=0;j<a.size && j<prior->size;j++)d[j]=src[j];
        release(prior);
    }
    arg->ptr=p;
    return EX_OK;
}
void ex_cleanup(unsigned all){
    for(unsigned i=0;i<16;i++){
        struct allocation *p=RT.blocks+i;
        if(p->address && (p->owner&7)==RT.app_id && (all || (p->owner&8))){
            ex_alloc a={.ptr=guard(p)};
            if(ex_allocator(EX_FREE,&a))return;
        }
    }
}
