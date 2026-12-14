/* EXSpark RAW 1. No file API, allocation or sensor writes.
 * A synchronous foreground bridge invokes one step per completed job.
 * The only persistent destination is a preallocated, blank RAW0001.BIN. */
#include "raw.h"
#define W(a) (*(volatile const uint32_t *)(uintptr_t)(a))
#define B(a) (*(volatile const uint8_t *)(uintptr_t)(a))
#define A_BASE 0x010ae800u
#define B_BASE 0x011dd800u
#define A_COUNT (602u*4)
#define COUNT (A_COUNT+601u*4)
#define SIZE ((COUNT+1)*512)
#define BLANK 0x45584231u
#define COMPLETE 0x45585231u
enum phase { IDLE, ROOT, FAT, MARKERS, RECHECK, WRITE, VERIFY, SEAL, CONFIRM };
static const struct exs_volume *v;
static volatile struct raw_job *job;
static volatile uint8_t *binding;
static uint32_t staging,read_crc,dir;
static uint32_t scratch[512], header[128], crc_table[256];
static uint8_t entry[32];
static uint32_t phase,root,slot,first,cluster,last,copy,index,base,token,digest,endmark,checking;
uint32_t armed;
const char *raw_status="JPEG ONLY";

static uint32_t crc(uint32_t c,const volatile void *data,uint32_t n) {
    const volatile uint8_t *p=data;
    while(n--)c=crc_table[(c^*p++)&255]^(c>>8);
    return c;
}
static uint32_t source(uint32_t i) {
    return i<A_COUNT?A_BASE+512*i:B_BASE+512*(i-A_COUNT);
}
static uint32_t fingerprint(void) {
    uint32_t c=crc(~0u,(const void *)A_BASE,A_COUNT*512);
    return ~crc(c,(const void *)B_BASE,(COUNT-A_COUNT)*512);
}
void raw_bind(const struct exs_volume *volume) {
    v=volume;
    staging=W(0x17e1cc0);
    binding=(volatile uint8_t *)(uintptr_t)v;
    job=(volatile struct raw_job *)(binding+60);
    for(unsigned i=0;i<256;i++){
        uint32_t c=i;
        for(unsigned j=0;j<8;j++)c=(c>>1)^(0xedb88320u&(0u-(c&1)));
        crc_table[i]=c;
    }
}
static uint32_t done(const char *s) {
    phase=IDLE;armed=0;raw_status=s;return 0;
}
void raw_sync(void) {
    if(armed&&!binding[RAW_ARM]&&!binding[RAW_BUSY])done("RAW INTERRUPTED");
}
void raw_toggle(void) {
    if(binding[RAW_BUSY])return;
    if(armed){binding[RAW_ARM]=0;done("JPEG ONLY");return;}
    phase=IDLE;armed=1;raw_status="NEXT STILL / RAW AND JPEG";
    binding[RAW_ARM]=1;
}
static uint32_t issue(unsigned next,unsigned at,unsigned addr,unsigned count,int write) {
    if(at<v->base||at>=v->base+v->total||!count||count>v->base+v->total-at||
       (write&&(at<base||at+count>base+COUNT+1)))return done("CARD RANGE ERROR");
    phase=next;job->lba=at;job->buffer=addr;job->count=count;
    return write?2:1;
}
static uint32_t fetch(unsigned next,unsigned at,unsigned count) {
    if(count>4)return done("READ LIMIT");
    for(unsigned i=0;i<count*128;i++)scratch[i]=0xa5a5a5a5;
    return issue(next,at,(uintptr_t)scratch,count,0);
}
static unsigned le16(const uint8_t *p){return p[0]+256u*p[1];}
static unsigned fat_off(unsigned c){return v->bits==12?c+c/2:c*2;}
static uint32_t fat_page(void) {
    unsigned page=fat_off(cluster)>>9;
    if(page>=v->spf)return done("FAT RANGE ERROR");
    return fetch(FAT,v->fat+copy*v->spf+page,1+(page+1<v->spf));
}
static uint32_t markers(void) {
    unsigned n=COUNT+1-index;
    return fetch(MARKERS,base+index,n>4?4:n);
}
static uint32_t send_data(void) {
    unsigned n=(index<A_COUNT?A_COUNT:COUNT)-index;
    return issue(WRITE,base+1+index,source(index),n>32?32:n,1);
}
static uint32_t verify_data(void) {
    const volatile uint32_t *p=(const volatile uint32_t *)source(index);
    for(unsigned i=0;i<512;i++)scratch[i]=~p[i];
    return issue(VERIFY,base+1+index,(uintptr_t)scratch,4,0);
}
static int same_entry(const uint8_t *p) {
    for(unsigned i=0;i<32;i++)if(entry[i]!=p[i])return 0;
    return 1;
}
static int allowed(void) {
    /* Only the first still with a mounted, idle card and no open file.
     * Check the stock staging pointer against the value used by the loader. */
    return !W(0x17ef8b0)&&!B(0x17f07c8)&&!B(0x17e1dda)&&
           W(0x17ee180)==~0u&&W(0x17e1cec)==~0u&&!W(0x17e1cb8)&&
           W(0x17dd82c)&&W(0x17dd7cc)&&W(0x17dd97c)==1&&
           W(0x17e1de0)==1&&W(0x17e1cc0)==staging&&staging&&!(staging&1)&&
           (staging<=A_BASE-512||staging>=0x130a000)&&
           !W((uintptr_t)v+52);
}
uint32_t raw_step(void) {
    if(!v||!binding[RAW_BUSY]||!armed)return 0;
    if(phase&&job->result!=1)return done("CARD IO FAILED");
    if(!allowed())return done("STILL OR CARD BUSY");
    const uint8_t *buf=(const uint8_t *)scratch;
    switch(phase){
    case IDLE:
        if(v->copies!=2||v->spc<4)return done("CHECK CARD FORMAT");
        raw_status="RAW INTERRUPTED";
        first=0;checking=0;root=v->root;
        digest=fingerprint();
        return fetch(ROOT,root,1);
    case ROOT: {
        unsigned j=0;
        for(;j<512;j+=32){
            const uint8_t *p=buf+j;
            if(!*p)break;
            unsigned k=0;
            while(k<11&&p[k]=="RAW0001 BIN"[k])k++;
            if(k!=11)continue;
            if(first||(p[11]&0xdf)||le16(p+20)||
               (le16(p+28)|(le16(p+30)<<16))!=SIZE)return done("CHECK RAW0001.BIN");
            first=le16(p+26);
            if(first-2>=v->clusters)return done("BAD CLUSTER");
            dir=root;slot=j;
            for(k=0;k<32;k++)entry[k]=p[k];
        }
        if(j==512&&++root<v->data)return fetch(ROOT,root,1);
        if(!first)return done("NEED RAW0001.BIN");
        root=dir;
        base=v->data+(first-2)*v->spc;
        last=first;
        for(unsigned n=COUNT;n>=v->spc;n-=v->spc)last++;
        if(last-2>=v->clusters||last>=(v->bits==12?0xff0u:0xfff0u))return done("SLOT OUT OF RANGE");
        copy=0;cluster=first;return fat_page();
    }
    case FAT: {
        unsigned page=fat_off(cluster)>>9;
        do {
            unsigned off=fat_off(cluster)&511;
            if(off==511&&job->count!=2)return done("FAT RANGE ERROR");
            unsigned n=le16(buf+off);
            if(v->bits==12)n=cluster&1?n>>4:n&4095;
            if(cluster==last){
                if(n<(v->bits==12?0xff8u:0xfff8u)||(copy&&n!=endmark))return done("BAD FAT END");
                endmark=n;
            }else if(n!=cluster+1)return done("NEED CONTIGUOUS SLOT");
            cluster++;
        }while(cluster<=last&&(fat_off(cluster)>>9)==page);
        if(cluster<=last)return fat_page();
        if(!copy){copy=1;cluster=first;return fat_page();}
        if(!checking){index=0;return markers();}
        return fetch(RECHECK,root,1);
    }
    case MARKERS:
        for(unsigned j=0;j<job->count;j++,index++){
            const uint32_t *p=scratch+j*128;
            if(!index)token=p[2];
            if(p[0]!=BLANK||p[1]!=index||!token||p[2]!=token||p[3]!=~token)
                return done("NEED EMPTY RAW SLOT");
            for(unsigned k=4;k<128;k++)if(p[k])return done("SLOT NOT EMPTY");
        }
        if(index<=COUNT)return markers();
        checking=1;copy=0;cluster=first;return fat_page();
    case RECHECK:
        if(!same_entry(buf+slot))return done("SLOT CHANGED");
        if(checking==1){
            if(fingerprint()!=digest)return done("SOURCE CHANGED");
            index=0;return send_data();
        }
        if(fingerprint()!=digest)return done("SOURCE CHANGED");
        header[0]=COMPLETE;header[1]=token;header[2]=COUNT*512;header[3]=digest;
        header[4]=A_BASE;header[5]=602;header[6]=B_BASE;header[7]=601;
        header[8]=2048;header[9]=1616;header[10]=10;header[11]=0x9365c;
        header[12]=W(0x17ef2fc);header[13]=W(0x17ef300);header[14]=W(0x17dd84c);
        header[15]=W((uintptr_t)v+328);
        header[127]=~crc(~0u,header,508);
        return issue(SEAL,base,(uintptr_t)header,1,1);
    case WRITE:
        index+=job->count;
        if(index<COUNT)return send_data();
        read_crc=~0u;index=0;return verify_data();
    case VERIFY: {
        const volatile uint32_t *p=(const volatile uint32_t *)source(index);
        for(unsigned j=0;j<512;j++)if(p[j]!=scratch[j])return done("RAW VERIFY FAILED");
        read_crc=crc(read_crc,scratch,2048);
        index+=4;
        if(index<COUNT)return verify_data();
        if(~read_crc!=digest)return done("RAW CRC FAILED");
        checking=2;copy=0;cluster=first;return fat_page();
    }
    case SEAL:
        for(unsigned j=0;j<128;j++)scratch[j]=~header[j];
        return issue(CONFIRM,base,(uintptr_t)scratch,1,0);
    case CONFIRM:
        for(unsigned j=0;j<128;j++)if(scratch[j]!=header[j])return done("HEADER READ FAILED");
        return done("RAW VERIFIED");
    }
    return done("RAW INTERRUPTED");
}
