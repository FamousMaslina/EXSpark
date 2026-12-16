/* EXSpark RAW 1. No file API, allocation or sensor writes.
 * A synchronous foreground bridge invokes one step per completed UI.job.
 * Only the four preallocated RAW0001.BIN through RAW0004.BIN are eligible. */
#include "raw.h"
#include "../fw-v2.4/bridge.h"
#define W(a) WORD((uintptr_t)(a))
#define B(a) BYTE(a)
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
union transfer_store transfer;
#define scratch transfer.words
#define crc_table transfer.table
/* Once the final directory recheck has passed, reserve the second sector
 * for the complete header and read it back into the first. */
#define header (scratch+128)
char raw_badge[6]="RAW:1";

static uint32_t crc(uint32_t c,const volatile void *data,uint32_t n) {
    const volatile uint8_t *p=data;
    while(n--){
        c^=*p++;
        c=crc_table[c&15]^(c>>4);
        c=crc_table[c&15]^(c>>4);
    }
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
    UI.shot.value[1]=24;UI.volume=volume;UI.raw_status="JPEG ONLY";
    st.staging=W(0x17e1cc0);
    UI.binding=(volatile uint8_t *)(uintptr_t)UI.volume;
    UI.job=(volatile struct raw_job *)(UI.binding+60);
}
static void init_crc(void) {
    for(unsigned i=0;i<16;i++){
        uint32_t c=i;
        for(unsigned j=0;j<4;j++)c=(c>>1)^(0xedb88320u&(0u-(c&1)));
        crc_table[i]=c;
    }
}
static uint32_t done(const char *s) {
    st.phase=IDLE;st.second=UI.scan=UI.armed=UI.flushing=0;UI.raw_status=s;UI.binding[RAW_ARM]=0;return 0;
}
static void advance_slot(void){
    if(!st.available){
        done(UI.flushing?(UI.armed?"SLOTS FLUSHED":"NO FILLED SLOT"):
                      (UI.armed?"RAW VERIFIED":"NO EMPTY SLOT"));
        return;
    }
    unsigned n=0;
    while(!(st.available&(1u<<n)))n++;
    st.available^=1u<<n;
    raw_badge[4]='1'+n;
    UI.scan=st.phase=IDLE;UI.armed=n+1;
    if(UI.flushing)return;
    UI.raw_status=raw_badge;
    UI.binding[RAW_ARM]=1;
}
void raw_sync(void) {
    if(UI.armed&&!UI.flushing&&!UI.binding[RAW_ARM]&&!UI.binding[RAW_BUSY])done("RAW INTERRUPTED");
}
void raw_stop(void){done("JPEG ONLY");}
void raw_toggle(unsigned flush) {
    if(UI.binding[RAW_BUSY])return;
    unsigned active=UI.armed||UI.scan;
    raw_stop();
    if(active&&!flush)return;
    UI.flushing=flush;
    if(UI.volume->copies!=2||UI.volume->spc<4){done("CHECK CARD FORMAT");return;}
    for(unsigned i=0;i<4;i++)st.slots[i]=0;
    st.available=0;st.root=UI.volume->root;UI.scan=1;UI.raw_status=flush?"FLUSHING":"CHECKING SLOTS";
}
static uint32_t issue(unsigned next,unsigned at,unsigned addr,unsigned count,int write) {
    if(at<UI.volume->base||at>=UI.volume->base+UI.volume->total||!count||count>UI.volume->base+UI.volume->total-at||
       (write&&(at<st.base||at+count>st.base+COUNT+1)))return done("CARD RANGE ERROR");
    st.phase=next;UI.job->lba=at;UI.job->buffer=addr;UI.job->count=count;
    return write?2:1;
}
static uint32_t fetch(unsigned next,unsigned at,unsigned count) {
    if(count>2)return done("READ LIMIT");
    for(unsigned i=0;i<count*128;i++)scratch[i]=0xa5a5a5a5;
    return issue(next,at,(uintptr_t)scratch,count,0);
}
static unsigned le16(const uint8_t *p){return p[0]+256u*p[1];}
static unsigned fat_off(unsigned c){return UI.volume->bits==12?c+c/2:c*2;}
/* One queued sector per idle. The loader's separate staging sector
 * cannot overlap the ISO underlay. No capture is UI.armed while scanning. */
static unsigned slot_id(const uint8_t *p) {
    for(unsigned i=0;i<11;i++)if(i!=6&&p[i]!="RAW0001 BIN"[i])return 4;
    return p[6]-'1';
}
static const uint32_t layout[]={A_BASE,602,B_BASE,601,2048,1616,10,0x9365c};
static int valid(const uint32_t *p){
    for(unsigned i=16;i<127;i++)if(p[i])return 0;
    for(unsigned i=0;i<8;i++)if(p[4+i]!=layout[i])return 0;
    return p[1] && p[2]==COUNT*512 && p[127]==~crc(~0u,p,508);
}
void raw_scan(const struct exs_services *s){
    if(!UI.scan)return;
    const uint8_t *buf=(const uint8_t *)UI.binding+EXS_STAGE_OFFSET;
    int result=s->read_sector(1,st.root,(void *)buf,1);
    if(result==2)return;
    if(!result){done("CARD IO FAILED");return;}
    if(UI.scan==1){
        unsigned j=0;
        for(;j<512;j+=32){
            const uint8_t *p=buf+j;
            if(!*p)break;
            unsigned n=slot_id(p);
            if(n>=4)continue;
            unsigned c=le16(p+26);
            if(st.slots[n]||(p[11]&0xdf)||le16(p+20)||c-2>=UI.volume->clusters||
               (le16(p+28)|(le16(p+30)<<16))!=SIZE){done("CHECK RAW SLOTS");return;}
            unsigned at=UI.volume->data+(c-2)*UI.volume->spc;
            if(at+COUNT>=UI.volume->base+UI.volume->total){done("SLOT OUT OF RANGE");return;}
            for(unsigned k=0;k<4;k++)if(st.slots[k]&&at+COUNT-st.slots[k]<=2*COUNT){
                done("SLOTS OVERLAP");return;
            }
            st.slots[n]=at;
        }
        if(j==512&&++st.root<UI.volume->data)return;
    }else if(UI.flushing?W(buf)==COMPLETE:(W(buf)==BLANK||W(buf)==RELEASED))
        st.available|=1u<<(UI.scan-2);
    while(++UI.scan<=5){
        st.root=st.slots[UI.scan-2];
        if(st.root)return;
    }
    advance_slot();
}
static uint32_t fat_page(void) {
    unsigned page=fat_off(st.cluster)>>9;
    if(page>=UI.volume->spf)return done("FAT RANGE ERROR");
    return fetch(FAT,UI.volume->fat+st.copy*UI.volume->spf+page,1+(page+1<UI.volume->spf));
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
    return !(W(0x17ef8b0)|B(0x17f07c8)|B(0x17e1dda)|
           ~W(0x17ee180)|~W(0x17e1cec)|W(0x17e1cb8))&&
           W(0x17dd82c)&&W(0x17dd7cc)&&W(0x17dd97c)==1&&
           W(0x17e1de0)==1&&W(0x17e1cc0)==st.staging&&st.staging&&!(st.staging&1)&&
           (st.staging<=A_BASE-512||st.staging>=0x130a000)&&
           !W((uintptr_t)UI.volume+52);
}
static uint32_t step(void) {
    if(st.phase&&UI.job->result!=1)return done("CARD IO FAILED");
    if(!allowed())return done("STILL OR CARD BUSY");
    const uint8_t *buf=(const uint8_t *)scratch;
    switch(st.phase){
    case IDLE:
        if(UI.volume->copies!=2||UI.volume->spc<4)return done("CHECK CARD FORMAT");
        if(!UI.flushing)UI.raw_status="RAW INTERRUPTED";
        st.first=0;st.checking=0;st.root=UI.volume->root;
        init_crc();if(!UI.flushing)st.digest=fingerprint();
        return fetch(ROOT,st.root,1);
    case ROOT: {
        unsigned j=0;
        for(;j<512;j+=32){
            const uint8_t *p=buf+j;
            if(!*p)break;
            if(slot_id(p)!=UI.armed-1)continue;
            if(st.first||(p[11]&0xdf)||le16(p+20)||
               (le16(p+28)|(le16(p+30)<<16))!=SIZE)return done("CHECK RAW SLOTS");
            st.first=le16(p+26);
            if(st.first-2>=UI.volume->clusters)return done("BAD CLUSTER");
            st.dir=st.root;st.slot=j;
            for(unsigned k=0;k<32;k++)st.entry[k]=p[k];
        }
        if(j==512&&++st.root<UI.volume->data)return fetch(ROOT,st.root,1);
        if(!st.first)return done("SLOT MISSING");
        st.root=st.dir;
        st.base=UI.volume->data+(st.first-2)*UI.volume->spc;
        if(st.base!=st.slots[UI.armed-1])return done("SLOT CHANGED");
        st.last=st.first;
        for(unsigned n=COUNT;n>=UI.volume->spc;n-=UI.volume->spc)st.last++;
        if(st.last-2>=UI.volume->clusters||st.last>=(UI.volume->bits==12?0xff0u:0xfff0u))return done("SLOT OUT OF RANGE");
        st.copy=0;st.cluster=st.first;return fat_page();
    }
    case FAT: {
        unsigned page=fat_off(st.cluster)>>9;
        do {
            unsigned off=fat_off(st.cluster)&511;
            if(off==511&&UI.job->count!=2)return done("FAT RANGE ERROR");
            unsigned n=le16(buf+off);
            if(UI.volume->bits==12)n=st.cluster&1?n>>4:n&4095;
            if(st.cluster==st.last){
                if(n<(UI.volume->bits==12?0xff8u:0xfff8u)||(st.copy&&n!=st.endmark))return done("BAD FAT END");
                st.endmark=n;
            }else if(n!=st.cluster+1)return done("NEED CONTIGUOUS SLOT");
            st.cluster++;
        }while(st.cluster<=st.last&&(fat_off(st.cluster)>>9)==page);
        if(st.cluster<=st.last)return fat_page();
        if(!st.copy){st.copy=1;st.cluster=st.first;return fat_page();}
        if(!st.checking&&!UI.flushing){st.index=0;st.reuse=0;return markers();}
        return fetch(RECHECK,st.root,1);
    }
    case MARKERS:
        for(unsigned j=0;j<UI.job->count;j++,st.index++){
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
        if(UI.flushing)return fetch(RELEASE,st.base,1);
        if(st.checking==1){
            if(fingerprint()!=st.digest)return done("SOURCE CHANGED");
            st.index=0;return send_data();
        }
        if(fingerprint()!=st.digest)return done("SOURCE CHANGED");
        for(unsigned j=16;j<127;j++)header[j]=0;
        header[0]=COMPLETE;header[1]=st.token;header[2]=COUNT*512;header[3]=st.digest;
        for(unsigned i=0;i<8;i++)header[4+i]=layout[i];
        header[12]=W(0x17ef2fc);header[13]=W(0x17ef300);header[14]=W(0x17dd84c);
        header[15]=W((uintptr_t)UI.volume+328);
        header[127]=~crc(~0u,header,508);
        return issue(SEAL,st.base,(uintptr_t)header,1,1);
    case WRITE:
        st.index+=UI.job->count;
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
    if(!UI.volume||!UI.binding[RAW_BUSY]||!UI.armed||UI.flushing)return 0;
    return step();
}

/* Playback only. One queued sector, with no Core frame on the media stack.
 * The only permitted write is a checked slot header after both FATs and
 * the directory recheck. The shutter path remains disarmed throughout. */
void flush_tick(const struct exs_services *s,const struct exs_services_ext *e){
    if(!st.phase){step();return;}
    uint32_t addr=UI.job->buffer,at=UI.job->lba;
    int r;
    if(st.phase==SEAL){
        if((!W((uintptr_t)UI.volume+52)&&!allowed())||at!=st.base||addr!=(uintptr_t)header||UI.job->count!=1){done("SLOT CHANGED");return;}
        r=e->write_sector(1,at,(void *)addr,1);
    }else r=s->read_sector(1,at+st.second,(void *)(addr+st.second*512),1);
    if(r==2)return;
    if(!st.second&&r==1&&UI.job->count==2){
        st.second=1;
        return;
    }
    st.second=0;UI.job->result=r;
    step();
}
