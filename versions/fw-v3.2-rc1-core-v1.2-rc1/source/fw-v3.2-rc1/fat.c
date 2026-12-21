/* Bounded read-only FAT12/FAT16 traversal. No stock filesystem cursor changes.
 * Supports superfloppy or first primary FAT partition, nested 8.3 directories,
 * fragmented files, FAT12 entries crossing sectors and matching FAT copies. */
#include "bridge.h"
static uint32_t le16(const uint8_t *p) {return p[0]|(uint32_t)p[1]<<8;}
static uint32_t le32(const uint8_t *p) {return le16(p)|le16(p+2)<<16;}
static inline __attribute__((always_inline)) int read_at(struct loader *s,uint32_t lba) {
    if (!s->read_budget || lba>=262144u) return 0;
    s->read_budget--;
    return c2_read(lba,s->sector);
}
static int cluster_ok(const struct volume *v,uint32_t c) {
    /* mount() bounds clusters below 65525: unsigned subtraction also rejects
     * 0/1 and avoids a second comparison without changing the valid set. */
    return c-2u<v->clusters && c<(v->bits==12?0xff0u:0xfff0u);
}
static int eoc(const struct volume *v,uint32_t c) {return c>=(v->bits==12?0xff8u:0xfff8u);}
static uint32_t lba(const struct volume *v,uint32_t c) {return v->data+(c-2)*v->spc;}
static inline __attribute__((always_inline)) int advance(struct loader *s,uint32_t c,uint32_t *next) {
    struct volume *v=&s->v;
    uint32_t off=v->bits==12?c+c/2:c*2, value=0;
    if (!cluster_ok(v,c) || (off>>9)>=v->spf) return 0;
    for (uint32_t copy=0;copy<v->copies;copy++) {
        uint32_t at=v->fat+copy*v->spf+(off>>9), n;
        if (!read_at(s,at)) return 0;
        n=s->sector[off&511u];
        if ((off&511u)==511) {
            if ((off>>9)+1>=v->spf || !read_at(s,at+1)) return 0;
            n|=(uint32_t)s->sector[0]<<8;
        } else n|=(uint32_t)s->sector[(off&511u)+1]<<8;
        if (v->bits==12) n=c&1?n>>4:n&4095u;
        if (copy && value!=n) return 0;
        value=n;
    }
    if (!cluster_ok(v,value) && !eoc(v,value)) return 0;
    *next=value;return 1;
}
static __attribute__((noinline)) int next_cluster(struct loader *s,uint32_t c,uint32_t *next) { return advance(s,c,next); }
static int mount(struct loader *s) {
    struct volume *v=&s->v;
    uint32_t part_size=0, reserved, entries, end;
    v->base=0;
    if (!read_at(s,0) || le16(s->sector+510)!=0xaa55) return 0;
    if (le16(s->sector+11)!=512) {
        uint32_t type=s->sector[450];
        if (type!=1 && type!=4 && type!=6 && type!=14) return 0;
        v->base=le32(s->sector+454);part_size=le32(s->sector+458);
        if (!v->base || v->base>=262144u || !part_size || part_size>262144u-v->base ||
            !read_at(s,v->base)) return 0;
    }
    if (le16(s->sector+510)!=0xaa55 || le16(s->sector+11)!=512) return 0;
    v->spc=s->sector[13];reserved=le16(s->sector+14);v->copies=s->sector[16];
    entries=le16(s->sector+17);v->spf=le16(s->sector+22);
    v->total=le16(s->sector+19);if (!v->total) v->total=le32(s->sector+32);
    if (!v->spc || v->spc>128 || (v->spc&(v->spc-1)) || !reserved ||
        (v->copies!=1 && v->copies!=2) || !v->spf || !entries || entries>4096 ||
        v->total>262144u-v->base || (part_size && v->total>part_size)) return 0;
    v->roots=(entries+15u)/16u;
    v->fat=v->base+reserved;v->root=v->fat+v->copies*v->spf;
    v->data=v->root+v->roots;end=v->base+v->total;
    if (v->data>=end) return 0;
    /* Power-of-two division compiles without a SPARClite divide helper. */
    v->clusters=end-v->data;
    for (uint32_t n=v->spc;n>1;n>>=1) v->clusters>>=1;
    if (!v->clusters || v->clusters>=65525u) return 0;
    v->bits=v->clusters<4085?12:16;
    if (((v->clusters+2u)*(v->bits==12?3u:4u)+1u)/2u>v->spf*512u) return 0;
    return 1;
}
static inline __attribute__((always_inline)) int find(struct loader *s,uint32_t directory,const char *name,int is_dir,
                uint32_t *first,uint32_t *size) {
    struct volume *v=&s->v;
    uint32_t c=directory, seen[32], count=0;
    for (;;) {
        uint32_t start,nsectors;
        if (!c) {start=v->root;nsectors=v->roots;}
        else {
            if (!cluster_ok(v,c) || count==32) return 0;
            for (uint32_t i=0;i<count;i++) if (seen[i]==c) return 0;
            seen[count++]=c;start=lba(v,c);nsectors=v->spc;
        }
        for (uint32_t n=0;n<nsectors;n++) {
            if (!read_at(s,start+n)) return 0;
            for (uint32_t j=0;j<512;j+=32) {
                const uint8_t *p=s->sector+j;
                uint32_t k=0;
                if (!p[0]) return 0;
                if (p[0]==0xe5 || p[11]==0xf || (p[11]&0xc8) ||
                    (!!(p[11]&0x10)!=!!is_dir)) continue;
                while (k<11 && p[k]==(uint8_t)name[k]) k++;
                if (k!=11) continue;
                if (le16(p+20)) return 0;
                *first=le16(p+26);*size=le32(p+28);
                return cluster_ok(v,*first);
            }
        }
        if (!c || !next_cluster(s,c,&c) || eoc(v,c)) return 0;
    }
}
int c2_locate(struct loader *s,int automatic) {
    static const char flag[]="[EXSpark]\nautoload=1\n",safe[]="safe=1\n";
    static const char names[][12]={"EXSPARK    ","BOOT    INI","CORE       ","CORE    BIN"};
    uint32_t c=0,size;
    s->read_budget=256;s->up_down=0;
    if (!mount(s)) return 0;
    for (unsigned index=0;index<4;index++) {
        uint32_t found,next;
        if(index==1 && !automatic)continue;
        if(!find(s,c,names[index],!(index&1),&found,&size))return 0;
        if(index!=1){c=found;continue;}
        if((size!=sizeof(flag)-1 && size!=sizeof(flag)+sizeof(safe)-2) || !next_cluster(s,found,&next) || !eoc(&s->v,next) ||
            !read_at(s,lba(&s->v,found)))return 0;
        for(unsigned i=0;i<sizeof(flag)-1;i++)if(s->sector[i]!=flag[i])return 0;
        if(size!=sizeof(flag)-1){
            for(unsigned i=0;i<sizeof(safe)-1;i++)if(s->sector[sizeof(flag)-1+i]!=safe[i])return 0;
            s->up_down=128;
        }
    }
    if(size<HEADER_BYTES || size>MAX_FILE)return 0;
    s->file_bytes=size;s->sectors=(size+511u)>>9;
    s->cursor.cluster=c;s->cursor.within=0;s->cursor.running=~0u;
    return read_at(s,lba(&s->v,c));
}
/* The declared length bounds the chain. A cycle cannot end at exactly
 * the required EOC. Validate both FATs before consuming a cluster. */
SEG(stream) int next_sector(struct loader *s){
    uint32_t c=s->cursor.cluster, index=s->cursor.within;
    const struct volume *v=&s->v;
    if(index>=v->spc || !cluster_ok(v,c))return 0;
    if(!index){
        uint32_t next;
        s->read_budget=4;
        if(!next_cluster(s,c,&next) || eoc(v,next)!=(s->sectors-s->loaded<=v->spc))return 0;
        s->cursor.remaining=next;
    }
    if(++s->cursor.within==v->spc){
        s->cursor.within=0;
        s->cursor.cluster=s->cursor.remaining;
    }
    return c2_read(lba(v,c)+index,s->sector);
}
