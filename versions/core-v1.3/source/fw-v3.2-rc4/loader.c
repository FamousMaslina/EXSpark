#include "bridge.h"
#include "paired.h"
#define HAL_PROVIDER
#include "../core-v1.3-rc1/hal/hal.h"
static const struct exs_api paired={EXS_ABI,sizeof(struct exs_api),{0},184,240,460};
static int service_io(int kind,uint32_t lba,void *buffer,uint32_t count,uint32_t operation) {
    if (!(FLAGS&READY) || !STATE || kind!=1 || count!=1 || lba>=262144u) return 0;
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    struct sector_job *j=sector_job(s);
    uint32_t p=(uint32_t)(uintptr_t)buffer,lo=(uint32_t)(uintptr_t)s->file+HEADER_BYTES;
    if ((p<lo || p>lo+(((uint32_t *)s->file)[19]==4?DIR_OFFSET:WORK_BYTES)-512u) && !(operation==1 && buffer==s->sector)) return 0;
    if (!j->status) {j->lba=lba;j->buffer=p;j->status=operation;return 2;}
    if (j->lba!=lba || j->buffer!=p) return 0;
    if (j->status<operation || j->status>operation+2) return 0;
    if (j->status==operation) return 2;
    int result=j->status==operation+1;
    j->status=0;return result;
}
static int service_read(int kind,uint32_t lba,void *buffer,uint32_t count) {
    return service_io(kind,lba,buffer,count,1);
}
static int service_write(int kind,uint32_t lba,const void *buffer,uint32_t count) {
    if(!kind && !buffer && !count && (FLAGS&READY) && STATE) {
        sector_job((struct loader *)(uintptr_t)STATE)->status=0;return 1;
    }
    return service_io(kind,lba,(void *)buffer,count,4);
}
static void service_restore(void) {
    /* Request a one-shot repaint after the core/input call stack unwinds. */
    if ((FLAGS&READY) && STATE) ((struct loader *)(uintptr_t)STATE)->up_down|=4u;
}
static const struct exs_services services={
    {EXS_ABI,sizeof(struct exs_services),{0},184,240,460},
    service_read,service_restore};
static __attribute__((section(".activate"))) int service_snapshot(struct exs_snapshot *p,uint32_t bytes) {
    if (!(FLAGS&READY) || !STATE || bytes!=sizeof(*p)) return 0;
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    uint32_t at=(uint32_t)(uintptr_t)p,lo=(uint32_t)(uintptr_t)s->file+HEADER_BYTES;
    if (at<lo || at>lo+(((uint32_t *)s->file)[19]==4?DIR_OFFSET:WORK_BYTES)-sizeof(*p)) return 0;
    p->bytes=sizeof(*p);p->mode=WORD(0x17dd84c);p->ticks=s->up_down>>8;
    uint32_t shooting=BYTE(0x17f078b)==1;
    p->flags=(c2_context()?EXS_STATE_PLAYBACK:0)|(shooting<<5);
    /* The two patched photo/motion callers establish the metering interval.
     * Menu/busy flags may still be set at first entry from Quick View. Keep
     * those gates for background painting; photo and movie identity always
     * remain mandatory, including inside the known wait. */
    if (shooting && !BYTE(0x17e1dda) &&
        ((s->up_down&8u) || (!HALF(0x17f073e) &&
         !BYTE(0x17f0821) && WORD(0x17e1cec)==0xffffffffu)))
        p->flags|=EXS_STATE_PHOTO;
    if (s->up_down&8u) p->flags|=EXS_STATE_METERED|EXS_STATE_HALF;
    if (s->up_down&16u) p->flags|=EXS_STATE_FULL;
    uint32_t value=WORD(0x17ef2fc);
    p->shutter_numerator=value&0x80000000u?value&0x7fffffffu:10u;
    p->shutter_denominator=value&0x80000000u?10u:value;
    p->aperture_x10=WORD(0x17ef300);
    /* The EXIF halfword is updated after this shot's metering wait. */
    p->iso=WORD(0x17eea94);
    /* Stock 0x12254 stores the BYTE STRIDE here, not a buffer pointer. */
    p->framebuffer=WORD(0x17dd904)==184u;
    p->origin_x_slots=BYTE(0x17f078a);
    p->origin_y=HALF(0x17f06e8);
    return 1;
}
static const struct exs_volume *memory_snapshot(void) {
    /* A zero STATE already produces the required null volume pointer. */
    return (const struct exs_volume *)(uintptr_t)((FLAGS&READY)?STATE:0);
}
_Static_assert(sizeof(struct exs_volume)==sizeof(struct volume),"Volume binding layout differs");

static const struct partition_api services_ext={
    {{EXS_ABI,sizeof(struct partition_api),{.row=(exs_row)PAIRED_PAINT},184,240,460},
    EXS_SERVICES_REVISION,EXS_CAP_STATE|EXS_CAP_CONFIG_WRITE|EXS_CAP_VOLUME|EXS_CAP_SCRATCH|EXS_CAP_RAW|EXS_CAP_ROWS|POOL_CAP|(HAL_C2_SERVICES<<16),service_snapshot,service_write,memory_snapshot},
    POOL_VERSION,pool_service};
uint32_t c2_crc(uint32_t c,const uint8_t *p,uint32_t n) {
    static const uint32_t table[]={0x0,0x1db71064,0x3b6e20c8,0x26d930ac,0x76dc4190,0x6b6b51f4,0x4db26158,0x5005713c,0xedb88320,0xf00f9344,0xd6d6a3e8,0xcb61b38c,0x9b64c2b0,0x86d3d2d4,0xa00ae278,0xbdbdf21c};
    while(n--){
        c^=*p++;
        c=(c>>4)^table[c&15];
        c=(c>>4)^table[c&15];
    }
    return c;
}
__attribute__((section(".extra"))) int c2_context(void) {
    return WORD(0x17dd84c)==1 && WORD(0x17dd82c) && WORD(0x17dd7cc) &&
           WORD(0x17dd97c)==1 && !(WORD(0x17ef8b0) | BYTE(0x17f07c8) |
           BYTE(0x17f078b) | BYTE(0x17f078d) | BYTE(0x17f0821) | BYTE(0x17f088f)) && BYTE(0x17f078c) && WORD(0x17ee180)==0xffffffffu &&
           WORD(0x17e1cec)==0xffffffffu;
}
static int equal(const uint8_t *a,const uint8_t *b,unsigned n){
    while(n--)if(*a++!=*b++)return 0;
    return 1;
}
/* EXC5. Sector zero is a table of independently checksummed targets.
 * C2SP is the final section so the original FAT end check still applies.
 * Use retired map words during loading only. */
static SEG(extra) int select_target(struct loader *s){
    const uint32_t *p=(const void *)s->sector;
    unsigned count=p[2],end=512;
    if(p[0]!=0x45584335 || p[1]!=s->file_bytes || count-1>=24 ||
       p[127]!=~c2_crc(~0u,s->sector,508))return 0;
    s->cursor.index_crc=p[127];
    p+=3;
    for(unsigned i=0;i<count;i++,p+=5){
        if(!p[1] || p[2]!=((end+511)&~511u) || !p[3] ||
           p[2]>s->file_bytes || p[3]>s->file_bytes-p[2])return 0;
        end=p[2]+p[3];
        if(p[0]==0x43325350){
            if(i+1!=count || p[1]!=4 || end!=s->file_bytes || p[3]<=512)return 0;
            s->cursor.start=p[2];
            s->cursor.producer=p[4];
            return 1;
        }
    }
    return 0;
}
static SEG(legacy) int header(struct loader *s){
    const uint32_t *p=(const void *)s->sector;
    if(!equal(s->sector,abi_prefix,48) || p[13]!=13600 || p[19]!=4 ||
       p[14] || p[12]<4 || p[12]>ACTIVE_BYTES || (p[12]&3) ||
       p[15]<2 || p[15]>BANK_COUNT || p[16]!=s->file_bytes ||
       p[17]!=s->cursor.producer || ~c2_crc(~0u,s->sector,72)!=p[18])return 0;
    return 1;
}
/* The immutable loaded header stays below WORK_OFFSET. Check the
 * published metadata against it at dispatch, pool and RAW boundaries. */
__attribute__((noinline,section(".extra"))) int c2_bound(const struct loader *s){
    const uint32_t *p=(const void *)s->file;
    return p[19]==4 && s->shoot.paired==1 && s->crc==p[17] && s->entry==p[14] &&
        s->relocs==p[15] && s->image_bytes==p[12] && s->entry<s->image_bytes &&
        !(s->entry&3) && s->image_bytes<=ACTIVE_BYTES && s->memory_bytes==13600;
}
static __attribute__((noinline)) int callable(uint32_t address){
    for(unsigned i=0;i<sizeof(call_targets)/sizeof(*call_targets);i++)
        if(address==call_targets[i])return 1;
    return 0;
}
static int check_banks(struct loader *);
static uint32_t bank_dispatch(struct loader *,const struct exs_api *,unsigned);
static SEG(compat) int compatible(struct loader *s){
    const uint32_t *p=(const void *)s->file;
    if(s->file_bytes!=p[16] || ~c2_crc(~0u,s->file,72)!=p[18])return 0;
    s->image_bytes=p[12];s->memory_bytes=p[13];s->entry=p[14];s->relocs=p[15];s->crc=p[17];
    return check_banks(s);
}
static void fail(void) {
    if (STATE) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        FN(0xd8ad8,void (*)(void *))((void *)(uintptr_t)s->raw_allocation);
    }
    state_set(0);FLAGS=(FLAGS&~(PENDING|READY))|FAILED;
}
extern uint32_t c2_dispatch(exs_entry,const struct exs_api *,uint32_t);
uint32_t c2_core(uint32_t event) {
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    if (!(FLAGS&READY) || (uintptr_t)s-0x017f34a0u>30720u-14616u ||
        !c2_bound(s))return 0;
    const struct exs_api *api=event==EXS_BIND?&services.display:event==EXS_BIND_EXT?&services_ext.base.display:&paired;
    return bank_dispatch(s,api,event);
}
static __attribute__((noinline)) void load(int live);
void c2_load_tick(void) {
    struct loader *s;
    /* Pending foreground work has priority over scripts and card I/O. */
    if(HALF(0x17f0718)||WORD(0x17e1cb8)||WORD(0x17efc3c)||BYTE(0x17f0820))return;
    int live=c2_live();
    if (FLAGS&READY) {
        if (!STATE) return;
        s=(struct loader *)(uintptr_t)STATE;s->up_down+=256u;
        c2_core(EXS_SCAN);
        if(!live)c2_core(EXS_ISO_CANCEL);
        /* A metadata repaint requested in playback must not survive capture,
         * a mode change or any other unsupported/busy context. Stock owns the
         * next screen and its selected-image metadata on the way back. */
        unsigned frame=EXS_IDLE;
        if (!c2_context()) {
            s->up_down&=~4u;
            if (!live || !c2_photo_io())return;
            /* A playback launch joins only here, after the foreground,
             * still-live and sector-idle checks. Finish startup first. */
            if (FLAGS&ATTEMPTED) {
                if(c2_core(EXS_STARTUP)==2u)return;
                FLAGS&=~(PENDING|ATTEMPTED);
                c2_core(EXS_LIVE_READY);
            }
            frame=EXS_LIVE_FRAME;
        } else if (FLAGS&(PENDING|ATTEMPTED)) {
            if ((s->up_down&32u) && (FLAGS&ATTEMPTED) && !(FLAGS&PENDING)) return;
            if((FLAGS&ATTEMPTED)&&c2_core(EXS_STARTUP)==2u)return;
            FLAGS&=~(PENDING|ATTEMPTED);
            frame=EXS_OPEN;
        }
        /* Only foreground-safe monitor/idle frames may use the pool. */
        s->pool.frame=1;
        c2_core(frame);
        s->pool.frame=0;
        return;
    }
    if (!(FLAGS&FAILED)) load(live);
}
/* SPBE. Absolute references within card data use compact HI22,
 * LO10 and word fixups. A fourth kind adjusts CALLs to paired NOR.
 * The helper ABI is checked first. Validate every fixup before modifying any. */
static SEG(resident) int relocate(uint8_t *image,uintptr_t base,unsigned size,unsigned count,unsigned limit){
    const uint32_t *list=(const void *)(image+size);
    for(unsigned pass=0;pass<2;pass++){
        unsigned last=0;
        for(unsigned i=0;i<count;i++){
            unsigned item=list[i], kind=item>>30, off=(item>>15&32767)*4, target=item&32767;
            if((i && off<=last)||off>size-4 || target>=limit)return 0;
            last=off;
            uint32_t *p=(void *)(image+off);
            unsigned w=*p;
            if(kind==3){
                if(w>>30!=1 || target || !callable(off+(w<<2)))return 0;
                w=0x40000000u|((w-(base>>2))&0x3fffffffu);
            }else if(!kind){
                if(w!=target)return 0;
                w+=base;
            }else if(kind==1){
                if((w&0xc1ffffff)!=(0x01000000u|(target>>10)))return 0;
                w=(w&0xffc00000u)|((target+base)>>10);
            }else{
                if(w>>30<2 || (w&16383)!=(8192|target%1024))return 0;
                w=(w&~1023u)|((target+base)&1023);
            }
            if(pass)*p=w;
        }
    }
    return 1;
}
static int stage(struct loader *,unsigned,unsigned);
static void load(int live) {
    struct loader *s;
    if (live) {
        if (!c2_photo_io() || (STATE ? !( ((struct loader *)(uintptr_t)STATE)->up_down&32u )
                                      : (FLAGS&(PENDING|ATTEMPTED)))) return;
    } else if (!c2_context() || !(FLAGS&PENDING)) return;
    if (!STATE) {
        struct loader temp;
        uint32_t allocation,address,raw;
        FLAGS|=ATTEMPTED;
        if (!c2_locate(&temp,live)) {
            /* No valid boot opt-in: one probe, manual JPEG still available. */
            if(!live)fail();
            return;
        }
        if(!select_target(&temp)){fail();return;}
        allocation=WORK_OFFSET+WORK_BYTES+CORE_LIMIT;
        /* Stock malloc grows its verified 30KiB arena in 2KiB units. Prime
         * the remaining arena through malloc/free so its existing free list
         * can coalesce the tail with alignment slack. No private heap writes
         * or memory outside that arena: the temporary block is freed first. */
        raw=WORD(0x17dd780);
        raw=raw?0x17faca0u-raw:30720u;
        if(raw>=2048u && raw<=30720u) {
            raw=FN(0xd8ab4,uint32_t (*)(uint32_t))(raw-16u);
            if(raw)FN(0xd8ad8,void (*)(void *))((void *)(uintptr_t)raw);
        }
        raw=FN(0xd8ab4,uint32_t (*)(uint32_t))(allocation+31u);
        if (!raw) {fail();return;}
        address=(raw+31u)&~31u;
        /* Verify that the allocator returned a fully contained heap block. */
        if ((raw&7u) || raw<0x17f34a0u || address>0x17faca0u-allocation) {
            FLAGS=(FLAGS&~PENDING)|FAILED;return;
        }
        /* Leave a whole contiguous Olympus encoder request available.
         * Stop before READY and give the allocation back on pressure. */
        uint32_t test=FN(0xd8ab4,uint32_t (*)(uint32_t))(4096u);
        if (!test) {
            FN(0xd8ad8,void (*)(void *))((void *)(uintptr_t)raw);
            fail();return;
        }
        FN(0xd8ad8,void (*)(void *))((void *)(uintptr_t)test);
        s=(struct loader *)(uintptr_t)address;
        for (uint32_t i=0;i<sizeof(temp);i++) ((uint8_t *)s)[i]=((uint8_t *)&temp)[i];
        s->read_budget=0;s->loaded=0;s->raw_allocation=raw;s->up_down|=live?32u:0u;state_set(address);
    }
    s=(struct loader *)(uintptr_t)STATE;
    if(s->file_bytes<HEADER_BYTES || s->file_bytes>MAX_FILE ||
       s->sectors!=(s->file_bytes+511u)/512u || s->loaded>s->sectors){fail();return;}
    if (s->loaded<s->sectors) {
        uint32_t offset=s->loaded*512u,n=s->file_bytes-offset;
        if (n>512) n=512;
        if(!next_sector(s)){fail();return;}
        if(s->cursor.start){
            if(offset<s->cursor.start){
                if(!offset && ~c2_crc(~0u,s->sector,508)!=s->cursor.index_crc){fail();return;}
                s->loaded++;
                return;
            }
            /* Rebase the physical cursor exactly once. The bytes remaining
             * and the EOC test agree on either side of this boundary. */
            s->file_bytes-=offset;
            s->sectors-=s->loaded;
            s->loaded=s->cursor.start=offset=0;
            if(!header(s)){fail();return;}
        }
        if(!stage(s,offset,n)){fail();return;}
        s->loaded++;s->read_budget=0;return; /* At most one payload sector per idle callback. */
    }
    int result=compatible(s);
    if(result==2)return;
    if(!result){fail();return;}
    for(unsigned i=0;i<64;i++)s->file_lba[i]=0;
    for(unsigned i=0;i<HEADER_BYTES;i++)s->header[i]=0;
    s->shoot.paired=1;s->pool.version=POOL_VERSION;
    if(((uint32_t *)s->file)[19]==4){
        /* Derive mailbox availability from the same service advertisement
         * that the card receives via EXS_BIND_EXT. */
        unsigned caps=(*(const volatile uint32_t *)&services_ext.base.capabilities)>>16;
        if(caps&H_AF)s->shoot.af=AF_V1;
        if(caps&H_WB)s->shoot.wb_tag=WB_V2;
        if(s->relocs==9 && (caps&(H_WB|H_FILM))==(H_WB|H_FILM)){
            for(unsigned i=192;i<DIR_BYTES;i++)s->file[HEADER_BYTES+DIR_OFFSET+i]=0;
            s->shoot.spare=FILM_V1;
        }
        s->shoot.mf=0x0810; /* switch off, midpoint in each native range */
        uint32_t span=((s->file_bytes+1023u)&~1023u)<<11;
        s->pool.slots[0].span=span;
        s->pool.slots[0].check=~span;
    }
    FN(0x11e30,void (*)(void))();
    FN(0x11e08,void (*)(void))();
    FLAGS|=READY;
    c2_core(EXS_INIT);c2_core(EXS_BIND);c2_core(EXS_BIND_EXT);
}


/* Only the paired, armed capture callback has this synchronous path.
 * Prevent a stale request from using the scanner as a read destination.
 * The paired Core additionally checks the file and each exact extent. */
int raw_valid(const struct loader *s,uint32_t at,uint32_t p,uint32_t n,uint32_t target) {
    uint32_t lo=(uintptr_t)s->file+HEADER_BYTES;
    if (STATE!=(uintptr_t)s || (FLAGS&28)!=READY || !c2_bound(s) ||
        !n || n>32 || (p&3) || at<s->v.base || at>262144u-n ||
        at+n>s->v.base+s->v.total)return 0;
    unsigned capacity=((const uint32_t *)s->file)[19]==4?DIR_OFFSET:WORK_BYTES;
    int resident=p>=lo && 512*n<=capacity && p<=lo+capacity-512*n;
    if(target==0x20098)return n<=2 && resident;
    uint32_t slot=s->shoot.slot;
    if(target!=0x20174 || slot<s->v.data || at<slot || at-slot>4813u-n)return 0;
    if(resident){
        if(at==slot)return n==1;
        return ((const uint32_t *)s->file)[19]==4 && p==lo+RAW_STAGE && n==2;
    }
    if(at==slot)return 0;
    return
        (p>=0x10ae800 && p<=0x11db800-512*n) ||
        (p>=0x11dd800 && p<=0x130a000-512*n);
}

/* Format 4. Only copies checked inside the resident execution window run.
 * All directory words, return paths and busy state live in Tier 1. */
static SEG(staging) int stage(struct loader *s,unsigned offset,unsigned n){
    unsigned skip=offset?0:HEADER_BYTES;
    if(!offset){
        if(n!=512)return 0;
        for(unsigned i=0;i<HEADER_BYTES;i++)s->file[i]=s->sector[i];
    }
    uint8_t *dst=offset?(void *)(POOL_BASE+offset):(void *)DIR(s);
    s->cursor.running=c2_crc(s->cursor.running,s->sector+skip,n-skip);
    for(unsigned i=0;i<n-skip;i++)dst[i]=s->sector[skip+i];
    return 1;
}

static SEG(activate) int activate(struct loader *s,unsigned id){
    if(id>=s->relocs || id>=BANK_COUNT)return 0;
    const struct bank *b=&DIR(s)->banks[id];
    unsigned n=b->size+4*b->fixups;
    unsigned offset=b->offset;
    if(!b->size || b->entry>=b->size || ((offset|b->size|b->entry)&3) ||
       n>ACTIVE_BYTES || b->size+b->bss>ACTIVE_BYTES ||
       offset<512 || offset>MAX_FILE-n || offset+n>s->file_bytes)return 0;
    uint8_t *dst=TEXT_AT(s);
    const volatile uint32_t *p=(const void *)(POOL_BASE+offset);
    for(unsigned i=0;i<n/4;i++)((uint32_t *)dst)[i]=p[i];
    if(~c2_crc(~0u,dst,n)!=b->crc ||
       !relocate(dst,(uintptr_t)dst,b->size,b->fixups,b->size+b->bss))return 0;
    for(unsigned i=0;i<b->bss;i++)dst[b->size+i]=0;
    return 1;
}

static SEG(directory) int check_banks(struct loader *s){
    const struct directory *d=DIR(s);
    if(~s->cursor.running!=s->crc || d->machine!=0x53504245u ||
       d->api!=0x10000 || d->version!=0x10003 || d->flags || !equal(d->helpers,helper_ids,32))return 0;
    unsigned end=512,largest=0;
    for(unsigned i=0;i<s->relocs;i++){
        const struct bank *b=d->banks+i;
        if(b->offset!=end)return 0;
        if(i==s->read_budget && !activate(s,i))return 0;
        end+=b->size+4*b->fixups;
        if(b->size>largest)largest=b->size;
    }
    if(end!=s->file_bytes || largest!=s->image_bytes || s->read_budget>=s->relocs)return 0;
    if(++s->read_budget<s->relocs)return 2;
    for(unsigned i=0;i<V4_WORK;i++)
        if(i<DIR_OFFSET || i>=DIR_OFFSET+DIR_BYTES)s->file[HEADER_BYTES+i]=0;
    return 1;
}

/* A bank can enqueue one successor. All calls unwind before switching.
 * The low byte at +361 is the one-based request, +362 active, +363 busy. */
static SEG(dispatch4) uint32_t bank_dispatch(struct loader *s,const struct exs_api *api,unsigned event){
    uint8_t *state=s->shoot.reserved;
    if(state[2])return 0;
    state[2]=1;
    unsigned result=0;
    if(s->up_down&IMAGE_CHANGED){
        s->up_down&=~IMAGE_CHANGED;
        state[2]=0;
        bank_dispatch(s,&paired,EXS_IMAGE_CHANGE);
        if(!(FLAGS&READY))return 0;
        state[2]=1;
    }
    unsigned id=event==EXS_RAW?1:0;
    for(unsigned j=0;j<4;j++){
        if(state[1]!=id+1){
            if(!activate(s,id))goto fault;
            FN(0x11e30,void (*)(void))();
            FN(0x11e08,void (*)(void))();
            state[1]=id+1;
        }
        state[0]=0;
        unsigned r=FN((uintptr_t)TEXT_AT(s)+DIR(s)->banks[id].entry,exs_entry)(api,event);
        if(!j || event==EXS_STARTUP)result=r;
        if(!state[0]){state[2]=0;return result;}
        id=state[0]-1;
    }
fault:
    s->shoot.arm=s->shoot.paired=s->shoot.latch=0;
    s->shoot.af=s->shoot.mf=s->shoot.wb_tag=s->shoot.transition=0;
    s->job.status=0;
    FLAGS=(FLAGS&~(READY|PENDING|ATTEMPTED))|FAILED;
    return 0;
}
