/* Optional disposable storage. Ports implement an atomic copy under a
 * valid lease or return false without touching the old backing store.
 * A failed transfer revokes both regions for the remainder of this run. */
struct xl_lease { unsigned epoch,cache,workspace; };
/* The provider returns a new generation for freshly cleared storage.
 * Generation zero is an unavailable grant. Caches are direct mapped. */
static unsigned xl_grant(unsigned cache,unsigned workspace);
static void xl_begin(struct xl_lease *l,unsigned cache,unsigned workspace){
    l->epoch=l->cache=l->workspace=0;
    if((cache&511) || (workspace&3) || cache>1048576 || workspace>1048576-cache ||
       !(cache+workspace))return;
    l->epoch=xl_grant(cache,workspace);
    if(l->epoch){l->cache=cache;l->workspace=workspace;}
}
static int xl_transfer(unsigned epoch,unsigned offset,unsigned char *data,unsigned bytes,int write);
static int xl_copy(struct xl_lease *l,unsigned offset,unsigned char *data,unsigned bytes,int write){
    if(!l->epoch)return 0;
    if(xl_transfer(l->epoch,offset,data,bytes,write))return 1;
    l->epoch=l->cache=l->workspace=0;
    return 0;
}
static unsigned xl_scratch(struct xl_lease *l,unsigned index,unsigned value,int write){
    if(index>=l->workspace/4 || !xl_copy(l,l->cache+index*4,(unsigned char *)&value,4,write))
        return write?XFALSE:XNIL;
    return write?XTRUE:value;
}
static int xl_cached(struct xl_lease *l,unsigned page,unsigned char *data,int write){
    if(!l->cache)return 0;
    return xl_copy(l,(page%(l->cache/512))*512,data,512,write);
}
