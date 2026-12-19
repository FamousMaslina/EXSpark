#include "bridge.h"

/* The 64-sector bootstrap map is retired and zeroed before READY. Keep
 * allocator metadata there so a single allocation can span all 512 KiB.
 * Slots are sorted, non-overlapping half-open pairs in 32-byte units.
 * A zero slot ends the list. Free space is implicit, so holes coalesce. */
__attribute__((section(".request")))
uint32_t pool_service(uint32_t op,uint32_t arg,uint32_t version){
    unsigned flags=FLAGS, address=flags&~31u;
    if((flags&28)!=READY || address-0x017f34a0u>0x7800u-1016u-13600u ||
       version!=POOL_VERSION)return 0;
    struct loader *s=(struct loader *)(uintptr_t)address;
    volatile struct pool *p=&s->pool;
    if(s->crc!=PAIRED_CRC || p->version!=version || p->fault || p->busy ||
       p->frame!=1)return 0;
    p->busy=1;
    unsigned count=0, end=0, largest=0, first=POOL_SLOTS, at=0;
    unsigned match=POOL_SLOTS, result=0;
    unsigned units=arg && arg<=POOL_SIZE ? (arg+31u)>>5 : 0;
    for(unsigned i=0;i<=POOL_SLOTS;i++){
        unsigned lo=POOL_SIZE/32,hi=lo,w=0;
        if(i<POOL_SLOTS){
            w=p->slots[i].span;
            if(p->slots[i].check!=(w?~w:0))goto fault;
            if(w){
                lo=w&65535;hi=w>>16;
                if(count!=i || lo<end || hi<=lo || hi>POOL_SIZE/32)goto fault;
                ++count;
                if(arg==POOL_BASE+lo*32){match=i;result=(hi-lo)*32;}
            }
        }
        unsigned gap=lo-end;
        if(gap>largest)largest=gap;
        if(first==POOL_SLOTS && gap>=units){first=i;at=end;}
        end=hi;
    }
    if(op==POOL_SIZEOF)goto done;
    result=0;
    if(op==POOL_LARGEST && !arg && count<POOL_SLOTS)result=largest*32;
    if(op==POOL_FAULT)goto fault;
    if(op==POOL_ALLOC && units && count<POOL_SLOTS && first<=count){
        for(unsigned j=count;j>first;--j)p->slots[j]=p->slots[j-1];
        unsigned w=((at+units)<<16)|at;
        p->slots[first].span=w;
        p->slots[first].check=~w;
        result=POOL_BASE+at*32;
    }else if(op==POOL_FREE && match<count){
        for(unsigned j=match+1;j<count;++j)p->slots[j-1]=p->slots[j];
        p->slots[count-1].span=0;
        p->slots[count-1].check=0;
        result=1;
    }
done:
    p->busy=0;
    return result;
fault:
    p->fault=1;
    return 0;
}
