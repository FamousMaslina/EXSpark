/* Cooperative, read-only FAT12/16 directory enumeration. Exactly one logical
 * sector at most per tick; bounded chains, matching FAT copies, no file opens,
 * writes, script execution or stock filesystem cursor changes. */
#include "catalog.h"
struct listing lists[2];
uint32_t catalog_revision;
static int (*read_sector)(int,uint32_t,void *,uint32_t);
static struct {
    uint32_t base,total,fat,root,data,spc,spf,roots,clusters,copies,bits;
    uint32_t phase,back,mode,cluster,offset,seen[32],nseen,budget;
    uint32_t exspark,dirs[2],fat_off,fat_copy,fat_low,fat_value;
    uint8_t sector[512];
} s;
enum { BOOT=1, PARTITION, DIRECTORY, FAT_FIRST, FAT_SECOND, DONE };
static uint32_t le16(const uint8_t *p) {return p[0]|(uint32_t)p[1]<<8;}
static uint32_t le32(const uint8_t *p) {return le16(p)|le16(p+2)<<16;}
static int valid(uint32_t c) {return c>=2 && c<s.clusters+2 && c<(s.bits==12?0xff0u:0xfff0u);}
static int end(uint32_t c) {return c>=(s.bits==12?0xff8u:0xfff8u);}
static int equal(const uint8_t *a,const char *b) {
    for (unsigned i=0;i<11;i++) if (a[i]!=(uint8_t)b[i]) return 0;
    return 1;
}
static void directory(uint32_t cluster,uint32_t mode) {
    s.cluster=cluster;s.mode=mode;s.offset=0;s.nseen=0;s.phase=DIRECTORY;
    if (cluster) s.seen[s.nseen++]=cluster;
}
static void finish(int error) {
    catalog_revision++;
    if (s.mode<2) {
        if (error) {lists[0].error=1;lists[1].error=1;s.phase=DONE;return;}
        if (!s.mode && s.exspark) {directory(s.exspark,1);return;}
        if (!s.mode) {s.phase=DONE;return;}
        if (s.dirs[0]) {directory(s.dirs[0],2);return;}
    } else if (error) {lists[s.mode-2].count=0;lists[s.mode-2].error=1;}
    if (s.mode<3 && s.dirs[1]) {directory(s.dirs[1],3);return;}
    s.phase=DONE;
}
static inline __attribute__((always_inline)) int read_at(uint32_t lba) {
    if (!s.budget || lba>=262144u) {finish(1);return 0;}
    int result=read_sector(1,lba,s.sector,1);
    if (result==2) return 0; /* Queued read: no physical I/O on the core stack. */
    if (result!=1) {finish(1);return 0;}
    s.budget--;return 1;
}
static void mount(void) {
    const uint8_t *p=s.sector;
    uint32_t reserved=le16(p+14),entries=le16(p+17),total=le16(p+19);
    if (!total) total=le32(p+32);
    s.spc=p[13];s.copies=p[16];s.spf=le16(p+22);
    if (le16(p+510)!=0xaa55 || le16(p+11)!=512 || !s.spc || s.spc>128 ||
        (s.spc&(s.spc-1)) || !reserved || (s.copies!=1 && s.copies!=2) ||
        !s.spf || !entries || entries>4096 || !total || total>262144u-s.base ||
        (s.total && total>s.total)) {finish(1);return;}
    s.total=total;s.roots=(entries+15u)>>4;s.fat=s.base+reserved;
    s.root=s.fat+s.copies*s.spf;s.data=s.root+s.roots;
    if (s.data>=s.base+total) {finish(1);return;}
    s.clusters=s.base+total-s.data;
    for (uint32_t n=s.spc;n>1;n>>=1) s.clusters>>=1;
    s.bits=s.clusters<4085?12:16;
    if (!s.clusters || s.clusters>=65525u ||
        ((s.clusters+2)*(s.bits==12?3u:4u)+1u)/2u>s.spf*512u) {finish(1);return;}
    directory(0,0);
}
static void append(const uint8_t *p) {
    struct listing *l=&lists[s.mode-2];
    if (s.mode==3 && equal(p,"CORE    BIN")) return;
    if (l->count==CATALOG_MAX) {if (!l->more) catalog_revision++;l->more=1;return;}
    catalog_revision++;
    struct item *item=&l->items[l->count++];
    uint32_t n=0;
    for (unsigned i=0;i<8 && p[i]!=' ';i++) item->name[n++]=(char)p[i];
    if (p[8]!=' ') {
        item->name[n++]='.';
        for (unsigned i=8;i<11 && p[i]!=' ';i++) item->name[n++]=(char)p[i];
    }
    for (unsigned i=0;i<n;i++)
        if ((uint8_t)item->name[i]<32 || (uint8_t)item->name[i]>126) item->name[i]='?';
    item->name[n]=0;item->enabled=0;
}
static void next_value(uint32_t value) {
    if (s.fat_copy && value!=s.fat_value) {finish(1);return;}
    s.fat_value=value;
    if (++s.fat_copy<s.copies) {s.phase=FAT_FIRST;return;}
    if (end(value)) {finish(0);return;}
    if (!valid(value) || s.nseen==32) {finish(1);return;}
    for (uint32_t i=0;i<s.nseen;i++) if (s.seen[i]==value) {finish(1);return;}
    s.seen[s.nseen++]=value;s.cluster=value;s.offset=0;s.phase=DIRECTORY;
}
void catalog_init(int (*reader)(int,uint32_t,void *,uint32_t)) {
    /* Called once after core initialization; enabled choices survive closing
     * and reopening the GUI during this resident session. */
    read_sector=reader;
    catalog_revision=0;
    s.phase=BOOT;s.base=0;s.total=0;s.budget=256;s.mode=0;s.exspark=0;
    s.dirs[0]=s.dirs[1]=0;
    for (unsigned i=0;i<2;i++) {lists[i].count=0;lists[i].error=0;lists[i].more=0;}
}
int catalog_busy(void) {return s.phase && s.phase!=DONE;}
void catalog_tick(void) {
    uint32_t at,n;
    if (!read_sector || !catalog_busy()) return;
    switch(s.phase) {
    case BOOT:
        if (!read_at(0)) break;
        if (le16(s.sector+11)==512) {mount();break;}
        n=s.sector[450];s.base=le32(s.sector+454);s.total=le32(s.sector+458);
        if (le16(s.sector+510)!=0xaa55 || (n!=1 && n!=4 && n!=6 && n!=14) ||
            !s.base || s.base>=262144u || !s.total || s.total>262144u-s.base) {finish(1);break;}
        s.phase=PARTITION;break;
    case PARTITION: if (read_at(s.base)) mount();break;
    case DIRECTORY:
        if (s.cluster && !valid(s.cluster)) {finish(1);break;}
        at=s.cluster?s.data+(s.cluster-2)*s.spc:s.root;
        if (!read_at(at+s.offset)) break;
        for (unsigned i=0;i<512;i+=32) {
            const uint8_t *p=s.sector+i;
            if (!p[0]) {finish(0);return;}
            if (p[0]==0xe5 || p[0]=='.' || p[11]==15 || (p[11]&0xc8)) continue;
            if (s.mode<2) {
                if (!(p[11]&16)) continue;
                if (le16(p+20) || !valid(le16(p+26))) {finish(1);return;}
                if (!s.mode && equal(p,"EXSPARK    ")) s.exspark=le16(p+26);
                if (s.mode==1 && equal(p,"SCRIPTS    ")) s.dirs[0]=le16(p+26);
                if (s.mode==1 && equal(p,"CORE       ")) s.dirs[1]=le16(p+26);
            } else if (!(p[11]&16)) append(p);
        }
        if (++s.offset<(s.cluster?s.spc:s.roots)) break;
        if (!s.cluster) {finish(0);break;}
        s.fat_off=s.bits==12?s.cluster+s.cluster/2:s.cluster*2;
        s.fat_copy=0;s.phase=FAT_FIRST;break;
    case FAT_FIRST:
        if ((s.fat_off>>9)>=s.spf) {finish(1);break;}
        at=s.fat+s.fat_copy*s.spf+(s.fat_off>>9);
        if (!read_at(at)) break;
        n=s.fat_off&511u;s.fat_low=s.sector[n];
        if (n==511) {s.phase=FAT_SECOND;break;}
        n=s.fat_low|((uint32_t)s.sector[n+1]<<8);
        if (s.bits==12) n=s.cluster&1?n>>4:n&4095u;
        next_value(n);break;
    case FAT_SECOND:
        if ((s.fat_off>>9)+1>=s.spf) {finish(1);break;}
        if (!read_at(s.fat+s.fat_copy*s.spf+(s.fat_off>>9)+1)) break;
        n=s.fat_low|((uint32_t)s.sector[0]<<8);
        if (s.bits==12) n=s.cluster&1?n>>4:n&4095u;
        next_value(n);break;
    default:break;
    }
}
