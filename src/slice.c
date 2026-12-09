/* FAT allocation checks adapted from the independently reviewed Copy-NOR core.
 * Preallocated, exclusive, contiguous root files only. No FAT/directory writes.
 * Two 512-byte stack buffers, streaming live memory; no large RAM reservation.
 */
#include "payload.h"
#define SECTORS (SOURCE_BYTES / 512u)
_Static_assert(SOURCE_BYTES && !(SOURCE_BYTES % 512u), "whole-sector slice required");
_Static_assert(SOURCE_BYTES <= 0x80000u, "first release limits a slice to 512 KiB");
_Static_assert(SOURCE_BASE >= 0x01000000u && SOURCE_BASE < 0x01800000u &&
                SOURCE_BYTES <= 0x01800000u-SOURCE_BASE, "outside candidate SDRAM window");
static uint32_t le16(const uint8_t *p) { return p[0] | (uint32_t)p[1]<<8; }
static uint32_t le32(const uint8_t *p) { return le16(p) | le16(p+2)<<16; }
static uint32_t getbe32(const uint8_t *p) {
    return (uint32_t)p[0]<<24 | (uint32_t)p[1]<<16 | (uint32_t)p[2]<<8 | p[3];
}
static void be32(uint8_t *p, uint32_t value) {
    p[0]=(uint8_t)(value>>24); p[1]=(uint8_t)(value>>16);
    p[2]=(uint8_t)(value>>8); p[3]=(uint8_t)value;
}
static inline __attribute__((always_inline)) int read_sector(struct work *w, uint32_t lba) {
    w->failing_lba=lba;
    return c2_read(lba,w->sector)==1;
}
static uint32_t crc_update(uint32_t c, const uint8_t *p, uint32_t n) {
    while(n--) {
        c^=*p++;
        for(unsigned j=0;j<8;j++) c=(c>>1)^(0xedb88320u & (0u-(c&1u)));
    }
    return c;
}
static int locate(struct work *w, const char *name, uint32_t size, uint32_t *lba, uint32_t *allocated) {
    uint8_t *sector=w->sector;
    uint32_t base=0, part_size=0, total, reserved, fats, spf, roots, spc;
    uint32_t root, data, clusters, first=0, entries, fat12, nclusters, shift=0;
    uint32_t sectors=size>>9;
    if(!read_sector(w,0)) return READ_ERROR;
    if(le16(sector+510)!=0xaa55) return BAD_VOLUME;
    if(le16(sector+11)!=512) {
        unsigned type=sector[450];
        if(type!=1 && type!=4 && type!=6 && type!=14) return BAD_VOLUME;
        base=le32(sector+454); part_size=le32(sector+458);
        if(!base || !part_size || base>=262144u || part_size>262144u-base)
            return BAD_VOLUME;
        if(!read_sector(w,base)) return READ_ERROR;
    }
    if(le16(sector+510)!=0xaa55 || le16(sector+11)!=512) return BAD_VOLUME;
    spc=sector[13]; reserved=le16(sector+14); fats=sector[16];
    entries=le16(sector+17); spf=le16(sector+22);
    total=le16(sector+19); if(!total) total=le32(sector+32);
    if(!spc || spc>128 || (spc&(spc-1)) || !reserved ||
       (fats!=1 && fats!=2) || !spf || !entries || entries>4096 ||
       total>262144u-base || (part_size && total>part_size)) return BAD_VOLUME;
    roots=(entries+15u)/16u;
    root=reserved+fats*spf; data=root+roots;
    if(data>=total || total-data<sectors) return BAD_VOLUME;
    for(uint32_t v=spc;v>1;v>>=1) shift++;
    clusters=(total-data)>>shift;
    if(clusters<1 || clusters>=65525u) return BAD_VOLUME;
    fat12=clusters<4085u;
    if(((clusters+2u)*(fat12?3u:4u)+1u)/2u > spf*512u) return BAD_VOLUME;
    for(uint32_t i=0;i<roots;i++) {
        if(!read_sector(w,base+root+i)) return READ_ERROR;
        for(uint32_t j=0;j<16 && i*16+j<entries;j++) {
            const uint8_t *p=sector+j*32;
            uint32_t k=0;
            if(!p[0]) goto searched;
            if(p[0]==0xe5 || (p[11]&0xdf)) continue;
            while(k<11 && p[k]==(uint8_t)name[k]) k++;
            if(k!=11) continue;
            if(first || le32(p+28)!=size || le16(p+20)!=0) return BAD_CHAIN;
            first=le16(p+26);
            if(first<2) return BAD_CHAIN;
        }
    }
searched:
    if(!first) return NO_FILE;
    nclusters=(sectors+spc-1u)>>shift;
    if(first>=clusters+2 || nclusters>clusters+2-first ||
       first+nclusters-1u >= (fat12?0xff0u:0xfff0u)) return BAD_CHAIN;
    for(uint32_t f=0;f<fats;f++) {
        uint32_t cached=~0u;
        for(uint32_t i=0;i<nclusters;i++) {
            uint32_t cl=first+i, off=fat12?cl+cl/2u:cl*2u, value;
            uint32_t at=base+reserved+f*spf+(off>>9);
            if(cached!=at) {
                if(!read_sector(w,at)) return READ_ERROR;
                cached=at;
            }
            value=sector[off&511u];
            if((off&511u)==511u) {
                if(!read_sector(w,at+1)) return READ_ERROR;
                cached=at+1;
                value|=(uint32_t)sector[0]<<8;
            } else value|=(uint32_t)sector[(off&511u)+1]<<8;
            if(fat12) value=(cl&1u)?value>>4:value&0xfffu;
            if(i+1u<nclusters) { if(value!=cl+1u) return BAD_CHAIN; }
            else if(value<(fat12?0xff8u:0xfff8u)) return BAD_CHAIN;
        }
    }
    *lba=base+data+((first-2u)<<shift);
    *allocated=nclusters*spc;
    return OK;
}
static inline __attribute__((always_inline)) int write_checked(struct work *w, uint32_t lba) {
    w->failing_lba=lba;
    if(c2_write(lba,w->captured)!=1) return WRITE_ERROR;
    if(!read_sector(w,lba)) return READ_ERROR;
    for(unsigned i=0;i<512;i++) if(w->sector[i]!=w->captured[i]) return VERIFY_ERROR;
    return OK;
}
static int record(struct work *w, uint32_t status) {
    /* Native BE words. Record CRC at +508 covers all preceding bytes. */
    for(unsigned i=0;i<512;i++) w->captured[i]=0;
    uint32_t fields[]={0x43324452u,0x45433200u,2,status,w->phase,w->failing_lba,
                       SOURCE_BASE,SOURCE_BYTES,w->file[0].verified,
                       ~w->file[0].crc_source,~w->file[0].crc_card,
                       1,0x18000u,w->file[1].verified,~w->file[1].crc_source,~w->file[1].crc_card,
                       w->file[0].lba,w->file[1].lba,w->log_lba,0x017ef8d0u,sizeof(*w)};
    for(unsigned i=0;i<sizeof(fields)/sizeof(fields[0]);i++) be32(w->captured+i*4u,fields[i]);
    for(unsigned i=0;i<32;i++) w->captured[128+i]=w->session[i];
    be32(w->captured+508,~crc_update(~0u,w->captured,508));
    return write_checked(w,w->log_lba);
}
static int dump_range(struct work *w, unsigned file, uint32_t source, uint32_t offset, uint32_t sectors) {
    for(uint32_t n=0;n<sectors;n++) {
        for(unsigned i=0;i<512;i++) w->captured[i]=c2_memory_byte(source+n*512u+i);
        w->file[file].crc_source=crc_update(w->file[file].crc_source,w->captured,512);
        int status=write_checked(w,w->file[file].lba+offset+n);
        if(status) return status;
        w->file[file].crc_card=crc_update(w->file[file].crc_card,w->sector,512);
        w->file[file].verified++;
    }
    return OK;
}
static int overlaps(uint32_t a, uint32_t an, uint32_t b, uint32_t bn) {
    return a<b+bn && b<a+an;
}
int c2_dump(void) {
    _Alignas(8) struct work w;
    int status;
    w.log_lba=0; w.log_allocated_sectors=0; w.failing_lba=~0u; w.phase=0;
    for(unsigned i=0;i<2;i++) {
        w.file[i].lba=0; w.file[i].allocated_sectors=0; w.file[i].verified=0;
        w.file[i].crc_source=~0u; w.file[i].crc_card=~0u;
    }
    if(!C2_WORD(0x17dd82c) || !C2_WORD(0x17dd7cc) ||
       C2_WORD(0x17dd97c)!=1 || C2_BYTE(0x17ee11c) ||
       C2_WORD(0x17ee180)!=~0u || C2_WORD(0x17ee198)) return BAD_CONTEXT;
    status=locate(&w,OUTPUT_NAME,SOURCE_BYTES,&w.file[0].lba,&w.file[0].allocated_sectors);
    if(status) return status;
    status=locate(&w,"PRESERVEBIN",0x18000u,&w.file[1].lba,&w.file[1].allocated_sectors);
    if(status) return status;
    status=locate(&w,"DUMP    LOG",512,&w.log_lba,&w.log_allocated_sectors);
    if(status) return status;
    /* Reject overlapping allocations, including the output's cluster padding. */
    if(overlaps(w.file[0].lba,w.file[0].allocated_sectors,w.file[1].lba,w.file[1].allocated_sectors) ||
       overlaps(w.file[0].lba,w.file[0].allocated_sectors,w.log_lba,w.log_allocated_sectors) ||
       overlaps(w.file[1].lba,w.file[1].allocated_sectors,w.log_lba,w.log_allocated_sectors)) return BAD_CHAIN;
    /* A fresh host-prepared log prevents a stale prior success being reused.
     * The inspector requires its unique 256-bit session ID as well as CRCs. */
    if(!read_sector(&w,w.log_lba)) return READ_ERROR;
    if(getbe32(w.sector)!=0x43325741u || getbe32(w.sector+4)!=0x49543200u ||
       getbe32(w.sector+508)!=~crc_update(~0u,w.sector,508)) return BAD_CONTEXT;
    if(getbe32(w.sector+8)!=2 || getbe32(w.sector+12)!=RUNNING ||
       getbe32(w.sector+16)!=SOURCE_BASE || getbe32(w.sector+20)!=SOURCE_BYTES ||
       getbe32(w.sector+24)!=1 || getbe32(w.sector+28)!=0x18000u) return BAD_CONTEXT;
    for(unsigned i=0;i<32;i++) w.session[i]=w.sector[128+i];
    w.phase=1;
    status=record(&w,RUNNING);
    if(status) return status;
    status=dump_range(&w,0,SOURCE_BASE,0,SECTORS);
    if(!status) {
        w.phase=2;
        status=dump_range(&w,1,0,0,128);
    }
    if(!status) {
        w.phase=3;
        status=dump_range(&w,1,0xf8000u,128,64);
    }
    if(!status) {
        if(w.file[0].verified!=SECTORS || w.file[1].verified!=192 ||
           w.file[0].crc_source!=w.file[0].crc_card || w.file[1].crc_source!=w.file[1].crc_card) status=VERIFY_ERROR;
        else w.phase=4;
    }
    {
        int logged=record(&w,(uint32_t)status);
        if(logged) return logged;
    }
    return status;
}
