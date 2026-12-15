/* EXSpark RAW 1. No file API, allocation or sensor writes.
 * A synchronous foreground bridge invokes one step per completed job.
 * Only the four preallocated RAW0001.BIN through RAW0004.BIN are eligible. */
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
#define RELEASED 0x45584631u
enum raw_phase { IDLE, ROOT, FAT, MARKERS, RECHECK, WRITE, VERIFY, SEAL, CONFIRM, RELEASE };
/* Keep the transfer state together for compact SPARC addressing. */
static struct {
    uint32_t staging,read_crc,dir,second,available,slots[4],reuse,prior_crc;
    uint32_t phase,root,slot,first,cluster,last,copy,index,base,token,digest,endmark,checking;
    uint8_t entry[32];
} st;
static const struct exs_volume *v;
static volatile struct raw_job *job;
volatile uint8_t *binding;
union transfer_store transfer;
#define scratch transfer.words
#define crc_table transfer.table
/* Once the final directory recheck has passed, reserve the second sector
 * for the complete header and read it back into the first. */
#define header (scratch+128)
uint32_t scan,flushing;
char raw_badge[6]="RAW:1";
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
    st.staging=W(0x17e1cc0);
    binding=(volatile uint8_t *)(uintptr_t)v;
    job=(volatile struct raw_job *)(binding+60);
}
static void init_crc(void) {
    for(unsigned i=0;i<256;i++){
        uint32_t c=i;
        for(unsigned j=0;j<8;j++)c=(c>>1)^(0xedb88320u&(0u-(c&1)));
        crc_table[i]=c;
    }
}
static uint32_t done(const char *s) {
    st.phase=IDLE;st.second=scan=armed=flushing=0;raw_status=s;binding[RAW_ARM]=0;return 0;
}
static void advance_slot(void){
    if(!st.available){
        done(flushing?(armed?"SLOTS FLUSHED":"NO FILLED SLOT"):
                      (armed?"RAW VERIFIED":"NO EMPTY SLOT"));
        return;
    }
    unsigned n=0;
    while(!(st.available&(1u<<n)))n++;
    st.available^=1u<<n;
    raw_badge[4]='1'+n;
    scan=st.phase=IDLE;armed=n+1;
    if(flushing)return;
    raw_status=raw_badge;
    binding[RAW_ARM]=1;
}
void raw_sync(void) {
    if(armed&&!flushing&&!binding[RAW_ARM]&&!binding[RAW_BUSY])done("RAW INTERRUPTED");
}
void raw_stop(void){done("JPEG ONLY");}
void raw_toggle(unsigned flush) {
    if(binding[RAW_BUSY])return;
    unsigned active=armed||scan;
    raw_stop();
    if(active&&!flush)return;
    flushing=flush;
    if(v->copies!=2||v->spc<4){done("CHECK CARD FORMAT");return;}
    for(unsigned i=0;i<4;i++)st.slots[i]=0;
    st.available=0;st.root=v->root;scan=1;raw_status=flush?"FLUSHING":"CHECKING SLOTS";
}
static uint32_t issue(unsigned next,unsigned at,unsigned addr,unsigned count,int write) {
    if(at<v->base||at>=v->base+v->total||!count||count>v->base+v->total-at||
       (write&&(at<st.base||at+count>st.base+COUNT+1)))return done("CARD RANGE ERROR");
    st.phase=next;job->lba=at;job->buffer=addr;job->count=count;
    return write?2:1;
}
static uint32_t fetch(unsigned next,unsigned at,unsigned count) {
    if(count>2)return done("READ LIMIT");
    for(unsigned i=0;i<count*128;i++)scratch[i]=0xa5a5a5a5;
    return issue(next,at,(uintptr_t)scratch,count,0);
}
static unsigned le16(const uint8_t *p){return p[0]+256u*p[1];}
static unsigned fat_off(unsigned c){return v->bits==12?c+c/2:c*2;}
/* One queued sector per idle. The loader's separate staging sector
 * cannot overlap the ISO underlay. No capture is armed while scanning. */
static unsigned slot_id(const uint8_t *p) {
    for(unsigned i=0;i<11;i++)if(i!=6&&p[i]!="RAW0001 BIN"[i])return 4;
    return p[6]-'1';
}
static int valid(const uint32_t *p){
    for(unsigned i=16;i<127;i++)if(p[i])return 0;
    return p[1] && p[2]==COUNT*512 && p[4]==A_BASE && p[5]==602 &&
        p[6]==B_BASE && p[7]==601 && p[8]==2048 && p[9]==1616 &&
        p[10]==10 && p[11]==0x9365c &&
        p[127]==~crc(~0u,p,508);
}
void raw_scan(const struct exs_services *s){
    if(!scan)return;
    const uint8_t *buf=(const uint8_t *)binding+EXS_STAGE_OFFSET;
    int result=s->read_sector(1,st.root,(void *)buf,1);
    if(result==2)return;
    if(!result){done("CARD IO FAILED");return;}
    if(scan==1){
        unsigned j=0;
        for(;j<512;j+=32){
            const uint8_t *p=buf+j;
            if(!*p)break;
            unsigned n=slot_id(p);
            if(n>=4)continue;
            unsigned c=le16(p+26);
            if(st.slots[n]||(p[11]&0xdf)||le16(p+20)||c-2>=v->clusters||
               (le16(p+28)|(le16(p+30)<<16))!=SIZE){done("CHECK RAW SLOTS");return;}
            unsigned at=v->data+(c-2)*v->spc;
            if(at+COUNT>=v->base+v->total){done("SLOT OUT OF RANGE");return;}
            for(unsigned k=0;k<4;k++)if(st.slots[k]&&at+COUNT-st.slots[k]<=2*COUNT){
                done("SLOTS OVERLAP");return;
            }
            st.slots[n]=at;
        }
        if(j==512&&++st.root<v->data)return;
    }else if(flushing?W(buf)==COMPLETE:(W(buf)==BLANK||W(buf)==RELEASED))
        st.available|=1u<<(scan-2);
    while(++scan<=5){
        st.root=st.slots[scan-2];
        if(st.root)return;
    }
    advance_slot();
}
static uint32_t fat_page(void) {
    unsigned page=fat_off(st.cluster)>>9;
    if(page>=v->spf)return done("FAT RANGE ERROR");
    return fetch(FAT,v->fat+st.copy*v->spf+page,1+(page+1<v->spf));
}
static uint32_t markers(void) {
    unsigned n=COUNT+1-st.index;
    return fetch(MARKERS,st.base+st.index,n>2?2:n);
}
static uint32_t send_data(void) {
    unsigned n=(st.index<A_COUNT?A_COUNT:COUNT)-st.index;
    return issue(WRITE,st.base+1+st.index,source(st.index),n>32?32:n,1);
}
static uint32_t verify_data(void) {
    const volatile uint32_t *p=(const volatile uint32_t *)source(st.index);
    for(unsigned i=0;i<256;i++)scratch[i]=~p[i];
    return issue(VERIFY,st.base+1+st.index,(uintptr_t)scratch,2,0);
}
static int same_entry(const uint8_t *p) {
    for(unsigned i=0;i<32;i++)if(st.entry[i]!=p[i])return 0;
    return 1;
}
static int allowed(void) {
    /* Require a mounted, idle card and no open file.
     * Check the stock staging pointer against the value used by the loader. */
    return !W(0x17ef8b0)&&!B(0x17f07c8)&&!B(0x17e1dda)&&
           W(0x17ee180)==~0u&&W(0x17e1cec)==~0u&&!W(0x17e1cb8)&&
           W(0x17dd82c)&&W(0x17dd7cc)&&W(0x17dd97c)==1&&
           W(0x17e1de0)==1&&W(0x17e1cc0)==st.staging&&st.staging&&!(st.staging&1)&&
           (st.staging<=A_BASE-512||st.staging>=0x130a000)&&
           !W((uintptr_t)v+52);
}
static uint32_t step(void) {
    if(st.phase&&job->result!=1)return done("CARD IO FAILED");
    if(!allowed())return done("STILL OR CARD BUSY");
    const uint8_t *buf=(const uint8_t *)scratch;
    switch(st.phase){
    case IDLE:
        if(v->copies!=2||v->spc<4)return done("CHECK CARD FORMAT");
        if(!flushing)raw_status="RAW INTERRUPTED";
        st.first=0;st.checking=0;st.root=v->root;
        init_crc();if(!flushing)st.digest=fingerprint();
        return fetch(ROOT,st.root,1);
    case ROOT: {
        unsigned j=0;
        for(;j<512;j+=32){
            const uint8_t *p=buf+j;
            if(!*p)break;
            if(slot_id(p)!=armed-1)continue;
            if(st.first||(p[11]&0xdf)||le16(p+20)||
               (le16(p+28)|(le16(p+30)<<16))!=SIZE)return done("CHECK RAW SLOTS");
            st.first=le16(p+26);
            if(st.first-2>=v->clusters)return done("BAD CLUSTER");
            st.dir=st.root;st.slot=j;
            for(unsigned k=0;k<32;k++)st.entry[k]=p[k];
        }
        if(j==512&&++st.root<v->data)return fetch(ROOT,st.root,1);
        if(!st.first)return done("SLOT MISSING");
        st.root=st.dir;
        st.base=v->data+(st.first-2)*v->spc;
        if(st.base!=st.slots[armed-1])return done("SLOT CHANGED");
        st.last=st.first;
        for(unsigned n=COUNT;n>=v->spc;n-=v->spc)st.last++;
        if(st.last-2>=v->clusters||st.last>=(v->bits==12?0xff0u:0xfff0u))return done("SLOT OUT OF RANGE");
        st.copy=0;st.cluster=st.first;return fat_page();
    }
    case FAT: {
        unsigned page=fat_off(st.cluster)>>9;
        do {
            unsigned off=fat_off(st.cluster)&511;
            if(off==511&&job->count!=2)return done("FAT RANGE ERROR");
            unsigned n=le16(buf+off);
            if(v->bits==12)n=st.cluster&1?n>>4:n&4095;
            if(st.cluster==st.last){
                if(n<(v->bits==12?0xff8u:0xfff8u)||(st.copy&&n!=st.endmark))return done("BAD FAT END");
                st.endmark=n;
            }else if(n!=st.cluster+1)return done("NEED CONTIGUOUS SLOT");
            st.cluster++;
        }while(st.cluster<=st.last&&(fat_off(st.cluster)>>9)==page);
        if(st.cluster<=st.last)return fat_page();
        if(!st.copy){st.copy=1;st.cluster=st.first;return fat_page();}
        if(!st.checking&&!flushing){st.index=0;st.reuse=0;return markers();}
        return fetch(RECHECK,st.root,1);
    }
    case MARKERS:
        for(unsigned j=0;j<job->count;j++,st.index++){
            const uint32_t *p=scratch+j*128;
            if(!st.index && p[0]==RELEASED && valid(p)){
                st.reuse=1;st.token=p[1];st.prior_crc=p[3];st.read_crc=~0u;continue;
            }
            if(st.reuse){st.read_crc=crc(st.read_crc,p,512);continue;}
            if(!st.index)st.token=p[2];
            if(p[0]!=BLANK||p[1]!=st.index||!st.token||p[2]!=st.token||p[3]!=~st.token)
                return done("NEED EMPTY RAW SLOT");
            for(unsigned k=4;k<128;k++)if(p[k])return done("SLOT NOT EMPTY");
        }
        if(st.index<=COUNT)return markers();
        if(st.reuse&&~st.read_crc!=st.prior_crc)return done("SLOT CHANGED");
        st.checking=1;st.copy=0;st.cluster=st.first;return fat_page();
    case RECHECK:
        if(!same_entry(buf+st.slot))return done("SLOT CHANGED");
        if(flushing)return fetch(RELEASE,st.base,1);
        if(st.checking==1){
            if(fingerprint()!=st.digest)return done("SOURCE CHANGED");
            st.index=0;return send_data();
        }
        if(fingerprint()!=st.digest)return done("SOURCE CHANGED");
        for(unsigned j=16;j<127;j++)header[j]=0;
        header[0]=COMPLETE;header[1]=st.token;header[2]=COUNT*512;header[3]=st.digest;
        header[4]=A_BASE;header[5]=602;header[6]=B_BASE;header[7]=601;
        header[8]=2048;header[9]=1616;header[10]=10;header[11]=0x9365c;
        header[12]=W(0x17ef2fc);header[13]=W(0x17ef300);header[14]=W(0x17dd84c);
        header[15]=W((uintptr_t)v+328);
        header[127]=~crc(~0u,header,508);
        return issue(SEAL,st.base,(uintptr_t)header,1,1);
    case WRITE:
        st.index+=job->count;
        if(st.index<COUNT)return send_data();
        st.read_crc=~0u;st.index=0;return verify_data();
    case VERIFY: {
        const volatile uint32_t *p=(const volatile uint32_t *)source(st.index);
        for(unsigned j=0;j<256;j++)if(p[j]!=scratch[j])return done("RAW VERIFY FAILED");
        st.read_crc=crc(st.read_crc,scratch,1024);
        st.index+=2;
        if(st.index<COUNT)return verify_data();
        if(~st.read_crc!=st.digest)return done("RAW CRC FAILED");
        st.checking=2;st.copy=0;st.cluster=st.first;return fat_page();
    }
    case RELEASE:
        /* Header only. Retain the previous payload CRC to check before reuse. */
        if(scratch[0]!=COMPLETE||!valid(scratch))return done("BAD RAW HEADER");
        for(unsigned j=0;j<127;j++)header[j]=scratch[j];
        header[0]=RELEASED;
        header[127]=~crc(~0u,header,508);
        return issue(SEAL,st.base,(uintptr_t)header,1,1);
    case SEAL:
        for(unsigned j=0;j<128;j++)scratch[j]=~header[j];
        return issue(CONFIRM,st.base,(uintptr_t)scratch,1,0);
    case CONFIRM:
        for(unsigned j=0;j<128;j++)if(scratch[j]!=header[j])return done("HEADER READ FAILED");
        advance_slot();return 0;
    }
    return done("RAW INTERRUPTED");
}


uint32_t raw_step(void){
    if(!v||!binding[RAW_BUSY]||!armed||flushing)return 0;
    return step();
}

/* Playback only. One queued sector, with no Core frame on the media stack.
 * The only permitted write is a checked slot header after both FATs and
 * the directory recheck. The shutter path remains disarmed throughout. */
void flush_tick(const struct exs_services *s,const struct exs_services_ext *e){
    if(!st.phase){step();return;}
    uint32_t addr=job->buffer,at=job->lba;
    int r;
    if(st.phase==SEAL){
        if((!W((uintptr_t)v+52)&&!allowed())||at!=st.base||addr!=(uintptr_t)header||job->count!=1){done("SLOT CHANGED");return;}
        r=e->write_sector(1,at,(void *)addr,1);
    }else r=s->read_sector(1,at+st.second,(void *)(addr+st.second*512),1);
    if(r==2)return;
    if(!st.second&&r==1&&job->count==2){
        st.second=1;
        return;
    }
    st.second=0;job->result=r;
    step();
}
