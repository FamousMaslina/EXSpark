/* EXSpark RAW 1. Verified direct transfers from the two original fields.
 * A synchronous foreground bridge invokes one step per completed UI.job.
 * Only the four preallocated RAW0001.BIN through RAW0004.BIN are eligible. */
#include "internal.h"
#include "../fw-v3.2-rc2/bridge.h"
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
#define st (work()->slot_state)


#define scratch transfer.words
#define crc_table transfer.table
/* Once the final directory recheck has passed, reserve the second sector
 * for the complete header and read it back into the first. */
#define header (scratch+128)


/* These calls are bound to identical V1.0.1 helper entries. Their
 * resident prefixes and transfer scratch offsets are static assertions. */
extern uint32_t crc(uint32_t,const volatile void *,uint32_t);
extern uint32_t fingerprint(void);
extern void advance_slot(void);
extern uint32_t issue(unsigned,unsigned,unsigned,unsigned,int);
extern uint32_t fetch(unsigned,unsigned,unsigned);
extern unsigned slot_id(const uint8_t *);
extern unsigned fat_off(unsigned);
extern int valid(const uint32_t *);
extern uint32_t fat_page(void),markers(void),verify_data(void);
extern int allowed(void);
static unsigned le16(const uint8_t *p){return p[0]+256u*p[1];}
static uint32_t source(uint32_t i) {
    return i<A_COUNT?A_BASE+512*i:B_BASE+512*(i-A_COUNT);
}
static void init_crc(void) {
    for(unsigned i=0;i<16;i++){
        uint32_t c=i;
        for(unsigned j=0;j<4;j++)c=(c>>1)^(0xedb88320u&(0u-(c&1)));
        crc_table[i]=c;
    }
}
static uint32_t done(const char *s) {
    crc_table[0]=0;st.phase=IDLE;st.second=UI.scan=UI.armed=UI.flushing=0;keep(RT.raw_message,s);UI.raw_status=RT.raw_message;UI.binding[RAW_ARM]=0;return 0;
}
static const uint32_t layout[]={A_BASE,602,B_BASE,601,2048,1616,10,0x9365c};
#include "capture.h"
static uint32_t send_data(void) {
    unsigned n=(st.index<A_COUNT?A_COUNT:COUNT)-st.index;
    return issue(WRITE,st.base+1+st.index,source(st.index),n>32?32:n,1);
}
static int same_entry(const uint8_t *p) {
    for(unsigned i=0;i<32;i++)if(st.entry[i]!=p[i])return 0;
    return 1;
}
/* Count the top four bits in each MSB-first group, one complete row at
 * a time. Never split the fifth byte across transfers or include padding.
 * The final source fingerprint and committed header gate publication. */
static void count_row(unsigned sector){
    const volatile uint8_t *row=(const volatile uint8_t *)source(sector);
    unsigned phase=sector<A_COUNT?0:2;
    for(unsigned i=0;i<2020;i+=5){
        RT.results[phase][row[i]>>4]++;
        RT.results[phase+1][(row[i+1]>>2)&15]++;
        RT.results[phase][row[i+2]&15]++;
        RT.results[phase+1][((row[i+3]&3)<<2)|(row[i+4]>>6)]++;
    }
}
static uint32_t step(void) {
    if(st.phase&&UI.job->result!=1){RT.events|=EX_BIT(EX_CARD_ERROR);return done("CARD IO FAILED");}
    if(!allowed())return done("STILL OR CARD BUSY");
    const uint8_t *buf=(const uint8_t *)scratch;
    switch(st.phase){
    case IDLE:
        if(UI.volume->copies!=2||UI.volume->spc<4)return done("CHECK CARD FORMAT");
        if(!UI.flushing){keep(RT.raw_message,"RAW INTERRUPTED");UI.raw_status=RT.raw_message;}
        init_crc();if(!UI.flushing)st.digest=fingerprint();
next_candidate:
        st.first=0;st.checking=0;st.root=UI.volume->root;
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
        if(st.reuse&&~st.read_crc!=st.prior_crc){
            /* An interrupted write left a released header over mixed data.
             * Never repair or overwrite it. Only retry before any write to
             * this slot, while the same capture still owns the source. */
            if(!st.available)return done("NO SAFE RAW SLOT");
            advance_slot();
            UI.binding[RAW_ARM]=0;
            goto next_candidate;
        }
        st.checking=1;st.copy=0;st.cluster=st.first;return fat_page();
    case RECHECK:
        if(!same_entry(buf+st.slot))return done("SLOT CHANGED");
        if(UI.flushing)return fetch(RELEASE,st.base,1);
        if(st.checking==1){
            if(fingerprint()!=st.digest)return done("SOURCE CHANGED");
            if(capture_begin())return done("RAW CANCELLED");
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
        if((RT.apps&APP_HISTOGRAM) && (st.index&2))count_row(st.index-2);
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
        if(UI.flushing){advance_slot();return 0;}
        if(RT.apps&APP_HISTOGRAM)RT.job[2]=1;
        RT.events|=EX_BIT(EX_SAVED);
        advance_slot();
        return 0;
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

unsigned exspark_main(const struct exs_api *a,unsigned event){
    (void)a;
    if(event==EXS_RAW){UI.cursor=UI.shot.edit=UI.shot.click=layers=0;return raw_step();}
    if(event==EXS_IDLE && UI.flushing)flush_tick(UI.services,UI.extension);
    return 0;
}
