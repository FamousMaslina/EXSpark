#include "internal.h"
#include "sdk/files.h"
static int same(const char *a,const char *b){
    for(unsigned i=0;i<13;i++){
        if(a[i]!=b[i])return 0;
        if(!a[i])return 1;
    }
    return 0;
}
static void name(ex_file *f,unsigned index){
    const struct item *e=&UI.items[index/2];
    unsigned i=0;
    while(i<8 && e->name[i] && e->name[i]!=' '){f->name[i]=e->name[i];i++;}
    const char *suffix=index&1?".LBC":".LUA";
    for(unsigned j=0;j<5;j++)f->name[i+j]=suffix[j];
    f->size=index&1?e->size:e->bytes;
}
static int filesystem(uint32_t op,void *arg,uint32_t bytes){
    if(!arg)return EX_INVALID;
    const struct exs_volume *v=UI.volume;
    if(op==EX_FS_VOLUME){
        if(!v || bytes!=sizeof(ex_volume))return EX_INVALID;
        *(ex_volume *)arg=(ex_volume){v->total,512,v->spc,v->bits};return EX_OK;
    }
    if(bytes!=sizeof(ex_file))return EX_INVALID;
    ex_file *f=arg;
    if(op==EX_FS_CLOSE){
        if(((const struct loader *)v)->job.status)return EX_BUSY;
        f->tag=0;return EX_OK;
    }
    if(op>EX_FS_LOG_COMMIT)return EX_UNSUPPORTED;
    const struct loader *s=(const void *)UI.volume;
    if(!s->pool.frame || !(UI.snapshot.flags&EXS_STATE_PLAYBACK) || UI.binding[RAW_BUSY] ||
       UI.flushing || UI.scan || work()->catalog.phase!=4)return EX_BUSY;
    if(op==EX_FS_LOG_COMMIT){
        if(work()->catalog.valid!=3)return EX_IO;
        library_change();return EX_PENDING;
    }
    if(op==EX_FS_LOG_APPEND || op==EX_FS_LOG_READ){
        if(!f->buffer || !f->requested || f->requested>19)return EX_INVALID;
        unsigned n=op==EX_FS_LOG_APPEND?RT.cursor++:f->index;
        char *line=RT.trace[n&7];
        unsigned j=0;
        for(;j<f->requested;j++){
            if(op==EX_FS_LOG_APPEND)line[j]=f->buffer[j];
            else if(line[j])f->buffer[j]=line[j];else break;
        }
        if(op==EX_FS_LOG_APPEND)line[j]=0;
        f->actual=j;return EX_OK;
    }
    if(op==EX_FS_LIST){
        if(f->index>=2*UI.count)return EX_STALE;
        name(f,f->index);return EX_OK;
    }
    if(op==EX_FS_OPEN || op==EX_FS_STAT){
        for(unsigned i=0;i<2*UI.count;i++){
            ex_file candidate;
            name(&candidate,i);
            if(!same(f->name,candidate.name))continue;
            f->index=i;f->position=f->actual=0;f->size=candidate.size;
            f->tag=op==EX_FS_OPEN?0x45530100u+i:0;
            return EX_OK;
        }
        return EX_STALE;
    }
    if(f->index>=2*UI.count || f->tag!=0x45530100u+f->index)return EX_STALE;
    const struct item *item=&UI.items[f->index/2];
    unsigned cluster=f->index&1?item->cache:item->source;
    unsigned length=f->index&1?item->size:item->bytes;
    if(f->size!=length || length>384 || f->position>length)return EX_INVALID;
    if(op==EX_FS_SEEK){
        if(f->requested>length)return EX_INVALID;
        f->position=f->requested;return EX_OK;
    }
    if(op==EX_FS_TELL){f->actual=f->position;return EX_OK;}
    if(op!=EX_FS_READ)return EX_UNSUPPORTED;
    if(!f->buffer || cluster<2 || cluster-2>=v->clusters || work()->catalog.changed)return EX_BUSY;
    unsigned lba=v->data+(cluster-2)*v->spc;
    if(lba>=v->base+v->total)return EX_IO;
    uint8_t *buf=(uint8_t *)UI.binding+EXS_STAGE_OFFSET;
    unsigned result=UI.services->read_sector(1,lba,buf,1);
    if(result==2)return EX_PENDING;
    if(result!=1)return EX_IO;
    unsigned n=length-f->position;
    if(n>f->requested)n=f->requested;
    for(unsigned i=0;i<n;i++)f->buffer[i]=buf[f->position+i];
    f->actual=n;f->position+=n;
    return EX_OK;
}
const ex_api storage_api __attribute__((used,section(".api")))={
    .bytes=sizeof(ex_api),.version=EXSAPI_VERSION,.capabilities=EX_BIT(EX_FILES)|EX_BIT(EX_LOG),.call=filesystem};
