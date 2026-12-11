#include "bridge.h"
static const uint8_t stock_hash[32]={
 0x9f,0x31,0x65,0x4d,0x28,0xd7,0x9d,0xa8,0xb9,0x26,0x18,0x1a,0x54,0xb1,0xbe,0x99,
 0xb0,0x0b,0xca,0x59,0x45,0x30,0xe1,0x2d,0x8e,0x2a,0x42,0x36,0x4b,0xc5,0xbe,0xd8};
static const struct exs_api api={EXS_ABI,sizeof(struct exs_api),
    (volatile uint16_t *)(uintptr_t)0x1000000,184,240,460};
static int service_read(int kind,uint32_t lba,void *buffer,uint32_t count) {
    if (!(FLAGS&READY) || !STATE || kind!=1 || count!=1 || lba>=262144u) return 0;
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    struct sector_job *j=sector_job(s);
    uint32_t p=(uint32_t)(uintptr_t)buffer,lo=(uint32_t)(uintptr_t)s->file+HEADER_BYTES;
    if (p<lo || p>lo+s->memory_bytes-512u) return 0;
    if (!j->status) {j->lba=lba;j->buffer=p;j->status=1;return 2;}
    if (j->lba!=lba || j->buffer!=p) return 0;
    if (j->status==1) return 2;
    int result=j->status==2;
    j->status=0;return result;
}
static void service_restore(void) {
    /* Request a one-shot repaint after the core/input call stack unwinds. */
    if ((FLAGS&READY) && STATE) ((struct loader *)(uintptr_t)STATE)->up_down|=4u;
}
static const struct exs_services services={
    {EXS_ABI,sizeof(struct exs_services),(volatile uint16_t *)(uintptr_t)0x1000000,184,240,460},
    service_read,service_restore};
static uint32_t be32(const uint8_t *p) {
    return (uint32_t)p[0]<<24|(uint32_t)p[1]<<16|(uint32_t)p[2]<<8|p[3];
}
uint32_t c2_crc(uint32_t c,const uint8_t *p,uint32_t n) {
    while (n--) {
        c^=*p++;
        for (unsigned j=0;j<8;j++) c=(c>>1)^(0xedb88320u&(0u-(c&1u)));
    }
    return c;
}
int c2_context(void) {
    return WORD(0x17dd84c)==1 && WORD(0x17dd82c) && WORD(0x17dd7cc) &&
           WORD(0x17dd97c)==1 && !WORD(0x17ef8b0) && !BYTE(0x17f07c8) &&
           !BYTE(0x17f078b) && !BYTE(0x17f078d) &&
           !BYTE(0x17f0821) && WORD(0x17ee180)==0xffffffffu &&
           WORD(0x17e1cec)==0xffffffffu;
}
static int header(struct loader *s,const uint8_t *p) {
    static const uint8_t magic[8]={'E','X','S','P','K','1',0,0};
    for (unsigned i=0;i<8;i++) if (p[i]!=magic[i]) return 0;
    for (unsigned i=0;i<32;i++) if (p[8+i]!=stock_hash[i]) return 0;
    if (be32(p+40)!=EXS_ABI || be32(p+44)!=HEADER_BYTES || be32(p+76) ||
        be32(p+64)!=s->file_bytes || be32(p+72)!=~c2_crc(~0u,p,72)) return 0;
    s->image_bytes=be32(p+48);s->memory_bytes=be32(p+52);
    s->entry=be32(p+56);s->relocs=be32(p+60);s->crc=be32(p+68);
    if (!s->image_bytes || s->image_bytes>MAX_IMAGE || (s->image_bytes&7u) ||
        s->memory_bytes<s->image_bytes || s->memory_bytes>MAX_MEMORY || (s->memory_bytes&7u) ||
        s->entry>=s->image_bytes || (s->entry&3u) || s->relocs>MAX_RELOCS ||
        HEADER_BYTES+s->image_bytes+s->relocs*8u!=s->file_bytes) return 0;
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
        event==EXS_BIND?&services.display:&api,event);
}
static int relocate(struct loader *s) {
    uint8_t *code=s->file+HEADER_BYTES;
    uint32_t base=(uint32_t)(uintptr_t)code, previous=0;
    if (~c2_crc(~0u,code,s->file_bytes-HEADER_BYTES)!=s->crc) return 0;
    /* Validate every record before changing any instruction. Strict ascending
     * offsets reject duplicates and overlapping fixups. All targets are internal. */
    for (uint32_t i=0;i<s->relocs;i++) {
        const uint8_t *r=code+s->image_bytes+i*8u;
        uint32_t typeoff=be32(r),off=typeoff&0xffffffu,type=typeoff>>24,target=be32(r+4);
        uint32_t w;
        if ((i && off<=previous) || (off&3u) || off>s->image_bytes-4 || target>=s->memory_bytes) return 0;
        previous=off;w=be32(code+off);
        if (type==3) {if (w!=target) return 0;}
        else if (type==9) {
            if (w>>30 || ((w>>22)&7)!=4 || (w&0x3fffffu)!=(target>>10)) return 0;
        } else if (type==12) {
            if (w>>30<2 || !(w&8192u) || (w&0x3ffu)!=(target&0x3ffu) || (w&0x1c00u)) return 0;
        } else return 0;
    }
    for (uint32_t i=0;i<s->relocs;i++) {
        const uint8_t *r=code+s->image_bytes+i*8u;
        uint32_t t=be32(r),off=t&0xffffffu,type=t>>24,target=be32(r+4)+base;
        uint32_t *p=(uint32_t *)(void *)(code+off);
        if (type==3) *p=target;
        else if (type==9) *p=(*p&0xffc00000u)|(target>>10);
        else *p=(*p&0xfffffc00u)|(target&0x3ffu);
    }
    for (uint32_t i=s->image_bytes;i<s->memory_bytes;i++) code[i]=0;
    /* Publish through the exact two unchanged stock cache-invalidation helpers
     * used immediately before the updater's RAM-code call at 0x2fb68. */
    FN(0x11e30,void (*)(void))();
    FN(0x11e08,void (*)(void))();
    return 1;
}
void c2_load_tick(void) {
    struct loader *s;
    if (!c2_context()) return;
    if (FLAGS&READY) {
        if (FLAGS&PENDING) {FLAGS&=~PENDING;c2_core(EXS_OPEN);}
        c2_core(EXS_IDLE);return;
    }
    if (!(FLAGS&PENDING) || (FLAGS&FAILED)) return;
    if (!STATE) {
        struct loader temp;
        uint32_t bytes,allocation,address,raw;
        FLAGS|=ATTEMPTED;
        if (!c2_locate(&temp) || !header(&temp,temp.sector)) {fail();return;}
        for (uint32_t i=0;i<HEADER_BYTES;i++) temp.header[i]=temp.sector[i];
        bytes=HEADER_BYTES+temp.memory_bytes;
        if (bytes<temp.file_bytes) bytes=temp.file_bytes;
        allocation=sizeof(struct loader)+bytes;
        raw=FN(0xd8ab4,uint32_t (*)(uint32_t))(allocation+31u);
        if (!raw) {fail();return;}
        address=(raw+31u)&~31u;
        /* Verify that the allocator returned a fully contained heap block. */
        if ((raw&7u) || raw<0x17f34a0u || address>0x17faca0u-allocation) {
            FLAGS=(FLAGS&~PENDING)|FAILED;return;
        }
        s=(struct loader *)(uintptr_t)address;
        for (uint32_t i=0;i<sizeof(temp);i++) ((uint8_t *)s)[i]=((uint8_t *)&temp)[i];
        s->loaded=0;s->raw_allocation=raw;s->up_down=0;state_set(address);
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
    FLAGS=(FLAGS&~PENDING)|READY;
    sector_job(s)->status=0;
    c2_core(EXS_INIT);c2_core(EXS_BIND);c2_core(EXS_OPEN);
}
