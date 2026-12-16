#include "bridge.h"
static const uint8_t stock_hash[32] __attribute__((section(".writer_const")))={
 0x9f,0x31,0x65,0x4d,0x28,0xd7,0x9d,0xa8,0xb9,0x26,0x18,0x1a,0x54,0xb1,0xbe,0x99,
 0xb0,0x0b,0xca,0x59,0x45,0x30,0xe1,0x2d,0x8e,0x2a,0x42,0x36,0x4b,0xc5,0xbe,0xd8};
static const struct exs_api api={EXS_ABI,sizeof(struct exs_api),
    (volatile uint16_t *)(uintptr_t)0x1000000,184,240,460};
static int service_io(int kind,uint32_t lba,void *buffer,uint32_t count,uint32_t operation) {
    if (!(FLAGS&READY) || !STATE || kind!=1 || count!=1 || lba>=262144u) return 0;
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    struct sector_job *j=sector_job(s);
    uint32_t p=(uint32_t)(uintptr_t)buffer,lo=(uint32_t)(uintptr_t)s->file+HEADER_BYTES;
    if ((p<lo || p>lo+s->memory_bytes-512u) && !(operation==1 && buffer==s->sector)) return 0;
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
    {EXS_ABI,sizeof(struct exs_services),(volatile uint16_t *)(uintptr_t)0x1000000,184,240,460},
    service_read,service_restore};
static __attribute__((section(".extra"))) int service_snapshot(struct exs_snapshot *p,uint32_t bytes) {
    if (!(FLAGS&READY) || !STATE || bytes!=sizeof(*p)) return 0;
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    uint32_t at=(uint32_t)(uintptr_t)p,lo=(uint32_t)(uintptr_t)s->file+HEADER_BYTES;
    if (at<lo || at>lo+s->memory_bytes-sizeof(*p)) return 0;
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
    p->framebuffer=WORD(0x17dd904)==184u?0x1000000u:0;
    p->origin_x_slots=BYTE(0x17f078a);
    p->origin_y=HALF(0x17f06e8);
    return 1;
}
static const struct exs_volume *memory_snapshot(void) {
    /* A zero STATE already produces the required null volume pointer. */
    return (const struct exs_volume *)(uintptr_t)((FLAGS&READY)?STATE:0);
}
_Static_assert(sizeof(struct exs_volume)==sizeof(struct volume),"Volume binding layout differs");
static const struct exs_services_ext services_ext={
    {EXS_ABI,sizeof(struct exs_services_ext),(volatile uint16_t *)(uintptr_t)0x1000000,184,240,460},
    EXS_SERVICES_REVISION,EXS_CAP_STATE|EXS_CAP_CONFIG_WRITE|EXS_CAP_VOLUME|EXS_CAP_SCRATCH|EXS_CAP_RAW,service_snapshot,service_write,memory_snapshot};
static uint32_t be32(const uint8_t *p) {
    /* All header bases and relocation records are word aligned. */
    typedef uint32_t alias32 __attribute__((may_alias));
    return *(const alias32 *)(const void *)p;
}
uint32_t c2_crc(uint32_t c,const uint8_t *p,uint32_t n) {
    while (n--) {
        c^=*p++;
        for (unsigned j=0;j<8;j++) c=(c>>1)^(0xedb88320u&(0u-(c&1u)));
    }
    return c;
}
__attribute__((section(".extra"))) int c2_context(void) {
    return WORD(0x17dd84c)==1 && WORD(0x17dd82c) && WORD(0x17dd7cc) &&
           WORD(0x17dd97c)==1 && !(WORD(0x17ef8b0) | BYTE(0x17f07c8) |
           BYTE(0x17f078b) | BYTE(0x17f078d) | BYTE(0x17f0821)) && WORD(0x17ee180)==0xffffffffu &&
           WORD(0x17e1cec)==0xffffffffu;
}
static __attribute__((section(".extra"))) int header(struct loader *s,const uint8_t *p) {
    static const uint8_t magic[8] __attribute__((section(".writer_const"))) ={'E','X','S','P','K','1',0,0};
    for (unsigned i=0;i<8;i++) if (p[i]!=magic[i]) return 0;
    for (unsigned i=0;i<32;i++) if (p[8+i]!=stock_hash[i]) return 0;
    if (be32(p+40)!=EXS_ABI || be32(p+44)!=HEADER_BYTES || be32(p+76)>1 ||
        be32(p+64)!=s->file_bytes || be32(p+72)!=~c2_crc(~0u,p,72)) return 0;
    s->image_bytes=be32(p+48);s->memory_bytes=be32(p+52);
    s->entry=be32(p+56);s->relocs=be32(p+60);s->crc=be32(p+68);
    if (!s->image_bytes || s->image_bytes>MAX_IMAGE || (s->image_bytes&7u) ||
        s->memory_bytes<s->image_bytes || s->memory_bytes>MAX_MEMORY || (s->memory_bytes&7u) ||
        s->entry>=s->image_bytes || (s->entry&3u) || s->relocs>MAX_RELOCS ||
        HEADER_BYTES+s->image_bytes+s->relocs*(p[79]?4u:8u)!=s->file_bytes) return 0;
    return 1;
}
static void fail(void) {
    if (STATE) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        FN(0xd8ad8,void (*)(void *))((void *)(uintptr_t)s->raw_allocation);
    }
    state_set(0);FLAGS=(FLAGS&~(PENDING|READY))|FAILED;
}
uint32_t c2_core(uint32_t event) {
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    if (!(FLAGS&READY) || !s) return 0;
    return FN((uintptr_t)s->file+HEADER_BYTES+s->entry,exs_entry)(
        event==EXS_BIND?&services.display:event==EXS_BIND_EXT?&services_ext.display:&api,event);
}
static int relocate(struct loader *s) {
    uint8_t *code=s->file+HEADER_BYTES;
    uint32_t base=(uint32_t)(uintptr_t)code, previous=0;
    if (~c2_crc(~0u,code,s->file_bytes-HEADER_BYTES)!=s->crc) return 0;
    /* Validate every record before changing any instruction. Strict ascending
     * offsets reject duplicates and overlapping fixups. All targets are internal. */
    for(uint32_t pass=0;pass<2;pass++)for(uint32_t i=0;i<s->relocs;i++) {
        uint32_t compact=s->header[79];
        const uint8_t *r=code+s->image_bytes+i*(compact?4u:8u);
        uint32_t value=be32(r),off,type,target;
        if(compact) {
            off=((value>>15)&0x7fffu)*4u;
            type=value>>30;type=type==0?3u:type==1?9u:type==2?12u:0u;
            target=value&0x7fffu;
        } else {off=value&0xffffffu;type=value>>24;target=be32(r+4);}
        uint32_t *p=(uint32_t *)(void *)(code+off),w;
        if(!pass) {
            if((i&&off<=previous)||(off&3u)||off>s->image_bytes-4||target>=s->memory_bytes)return 0;
            previous=off;w=be32(code+off);
            if(type==3){if(w!=target)return 0;}
            else if(type==9){if(w>>30||((w>>22)&7)!=4||(w&0x3fffffu)!=(target>>10))return 0;}
            else if(type==12){if(w>>30<2||!(w&8192u)||(w&0x3ffu)!=(target&0x3ffu)||(w&0x1c00u))return 0;}
            else return 0;
        } else {
            target+=base;
            if(type==3)*p=target;
            else if(type==9)*p=(*p&0xffc00000u)|(target>>10);
            else *p=(*p&0xfffffc00u)|(target&0x3ffu);
        }
    }
    for (uint32_t i=s->image_bytes;i<s->memory_bytes;i++) code[i]=0;
    /* Publish through the exact two unchanged stock cache-invalidation helpers
     * used immediately before the updater's RAM-code call at 0x2fb68. */
    FN(0x11e30,void (*)(void))();
    FN(0x11e08,void (*)(void))();
    return 1;
}
static __attribute__((noinline)) void load(int live);
void c2_load_tick(void) {
    struct loader *s;
    int live=c2_live();
    if (FLAGS&READY) {
        if (!STATE) return;
        s=(struct loader *)(uintptr_t)STATE;s->up_down+=256u;
        c2_core(EXS_SCAN);
        if (!live && s->header[0]) c2_core(EXS_ISO_CANCEL);
        /* A metadata repaint requested in playback must not survive capture,
         * a mode change or any other unsupported/busy context. Stock owns the
         * next screen and its selected-image metadata on the way back. */
        if (!c2_context()) {
            s->up_down&=~4u;
            if (!live || !c2_photo_io() || !(s->up_down&32u)) {
                if(live && !(FLAGS&ATTEMPTED)) c2_core(EXS_BACKGROUND);
                return;
            }
            if (FLAGS&ATTEMPTED) {
                if(c2_core(EXS_STARTUP)==2u)return;
                FLAGS&=~(PENDING|ATTEMPTED);
                c2_core(EXS_LIVE_READY);
            }
            c2_core(EXS_LIVE_FRAME);
            return;
        }
        /* ATTEMPTED doubles as startup-pending after READY, until the shared
         * core barrier completes. Navigation clears PENDING, not this bit. */
        if ((s->up_down&32u) && (FLAGS&ATTEMPTED) && !(FLAGS&PENDING)) return;
        if (FLAGS&(PENDING|ATTEMPTED)) {
            if(c2_core(EXS_STARTUP)==2u)return;
            FLAGS&=~(PENDING|ATTEMPTED);c2_core(EXS_OPEN);
        } else c2_core(EXS_IDLE);
        return;
    }
    if (!(FLAGS&FAILED)) load(live);
}
static void load(int live) {
    struct loader *s;
    if (live) {
        if (!c2_photo_io() || (STATE ? !( ((struct loader *)(uintptr_t)STATE)->up_down&32u )
                                      : (FLAGS&(PENDING|ATTEMPTED)))) return;
    } else if (!c2_context() || !(FLAGS&PENDING)) return;
    if (!STATE) {
        struct loader temp;
        uint32_t bytes,allocation,address,raw;
        FLAGS|=ATTEMPTED;
        if (!c2_locate(&temp,live)) {
            /* No valid boot opt-in: one probe, manual JPEG still available. */
            if(!live)fail();
            return;
        }
        if(!header(&temp,temp.sector)) {fail();return;}
        for (uint32_t i=0;i<HEADER_BYTES;i++) temp.header[i]=temp.sector[i];
        bytes=HEADER_BYTES+temp.memory_bytes;
        if (bytes<temp.file_bytes) bytes=temp.file_bytes;
        allocation=sizeof(struct loader)+bytes;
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
        s=(struct loader *)(uintptr_t)address;
        for (uint32_t i=0;i<sizeof(temp);i++) ((uint8_t *)s)[i]=((uint8_t *)&temp)[i];
        s->loaded=0;s->raw_allocation=raw;s->up_down=live?32u:0u;state_set(address);
    }
    s=(struct loader *)(uintptr_t)STATE;
    if (s->loaded<s->sectors) {
        uint32_t offset=s->loaded*512u,n=s->file_bytes-offset;
        if (n>512) n=512;
        if (!c2_read(s->file_lba[s->loaded],s->sector)) {fail();return;}
        for (uint32_t i=0;i<n;i++) s->file[offset+i]=s->sector[i];
        s->loaded++;return; /* At most one payload sector per idle callback. */
    }
    /* Recheck the actual loaded header, not just the discovery read. */
    for (uint32_t i=0;i<HEADER_BYTES;i++) if (s->header[i]!=s->file[i]) {fail();return;}
    if (!header(s,s->file) || !relocate(s)) {fail();return;}
    /* Retire the map only after CRC, relocation and the final read. */
    for (unsigned i=0;i<64;i++)s->file_lba[i]=0;
    /* Retired after the two header checks and relocation. */
    s->header[0]=(s->crc==PAIRED_CRC && s->memory_bytes==15272 &&
                  s->entry==PAIRED_ENTRY && s->image_bytes==PAIRED_IMAGE);
    for (unsigned i=1;i<16;i++)s->header[i]=0;
    FLAGS|=READY;
    c2_core(EXS_INIT);c2_core(EXS_BIND);c2_core(EXS_BIND_EXT);
}


/* Only the paired, armed capture callback has this synchronous path.
 * Prevent a stale request from using the scanner as a read destination.
 * The paired Core additionally checks the file and each exact extent. */
int raw_valid(const struct loader *s,uint32_t at,uint32_t p,uint32_t n,uint32_t target) {
    uint32_t lo=(uintptr_t)s->file+HEADER_BYTES;
    if (STATE!=(uintptr_t)s || (FLAGS&28)!=READY || s->crc!=PAIRED_CRC ||
        s->memory_bytes!=15272 || s->entry!=PAIRED_ENTRY || s->image_bytes!=PAIRED_IMAGE ||
        !n || n>32 || (p&3) || at<s->v.base || at>262144u-n ||
        at+n>s->v.base+s->v.total)return 0;
    int resident=p>=lo+PAIRED_IMAGE && p<=lo+15272-512*n && 512*n<=15272-PAIRED_IMAGE;
    if(target==0x20098)return n<=2 && resident;
    if(target!=0x20174 || at<s->v.data)return 0;
    return (n==1 && resident) ||
        (p>=0x10ae800 && p<=0x11db800-512*n) ||
        (p>=0x11dd800 && p<=0x130a000-512*n);
}
