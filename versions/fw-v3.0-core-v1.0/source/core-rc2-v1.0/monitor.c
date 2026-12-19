/* Session ownership is independent of window visibility. Only the end
 * 96 KiB holds rebuildable glyphs and panel rows. Tier 1 remains usable if the service refuses. */
#include "raw.h"
#include "exposure.h"
enum { BASE=POOL_BASE, SIZE=416*1024, FILL=1, CHECK=2, FAULT=3 };
extern void build_glyphs(volatile uint8_t *);
static unsigned request(unsigned op,unsigned arg){
    const struct partition_api *api=(const void *)UI.extension;
    return api->request(op,arg,POOL_VERSION);
}
__attribute__((noinline)) void frame_begin(void){
    if(ram.phase==FAULT)return;
    const volatile struct pool *p=(const void *)(UI.binding+60);
    if(p->frame!=1)return;
    if(!ram.phase){
        if(request(POOL_LARGEST,0)!=POOL_SIZE)goto fail;
        ram.owner=request(POOL_ALLOC,SIZE);
        if(ram.owner!=BASE)goto fail;
        ram.cache_base=request(POOL_ALLOC,POOL_SIZE-SIZE);
        if(ram.cache_base!=BASE+SIZE)goto fail;
    }
    if(ram.owner!=BASE || ram.cache_base!=BASE+SIZE ||
       request(POOL_SIZEOF,ram.owner)!=SIZE || request(POOL_SIZEOF,ram.cache_base)!=POOL_SIZE-SIZE ||
       ram.offset>=SIZE || (ram.offset&1023))goto fail;
    if(!ram.phase){
        clear_tab_cache();
        build_glyphs((volatile uint8_t *)ram.cache_base);
        ram.phase=FILL;ram.pending=1;
    }
    ram.render_cache=!ram.first;
    return;
fail:
    ram.phase=FAULT;ram.render_cache=0;
    request(POOL_FAULT,0);
}
void monitor_mode(void){
    unsigned next=WORD(0x17dd84c)==1 ? 1 : 2;
    if(ram.mode && next!=ram.mode)ram.pending++;
    ram.mode=next;
}
__attribute__((noinline)) void monitor_tick(void){
    const volatile struct pool *p=(const void *)(UI.binding+60);
    if(!ram.phase || ram.phase==FAULT || p->frame!=1)return;
    unsigned photos=p->photos, images=p->images,index=WORD(0x17e1ff0);
    ram.pending+=photos-ram.photos+images-ram.images;
    if(ram.mode==1 && images==ram.images && index!=ram.index)ram.pending++;
    ram.photos=photos;ram.images=images;ram.index=index;
    if(!ram.pending)return;
    if(ram.phase==CHECK)((void (*)(void))(uintptr_t)0x11e08)();
    for(unsigned chunk=0;chunk<8;chunk++){
        if(HALF(0x17f0718))return;
        uintptr_t address=BASE+ram.offset;
        volatile uint32_t *p=(volatile uint32_t *)address;
        for(unsigned i=0;i<256;i++){
            unsigned expected=(ram.offset+4*i)^0x5aa5c33cu;
            if(ram.phase==FILL){p[i]=expected;continue;}
            unsigned diff=p[i]^expected;
            if(diff)for(unsigned k=0;k<4;k++,diff<<=8)if(diff>>24){
                if(!ram.first)ram.first=address+4*i+k;
                ram.count++;
            }
        }
        ram.offset+=1024;
        if(ram.offset==SIZE){
            ram.offset=0;
            if(ram.phase==FILL)ram.phase=CHECK;
            else{
                ram.errors=ram.count;ram.count=0;ram.checks++;ram.pending--;
            }
            return;
        }
    }
}

static char *append(char *p,const char *s){
    while(*s)*p++=*s++;
    return p;
}
static void band(unsigned n,unsigned op){
    for(unsigned y=0;y<9;y++){
        uint8_t row[220];
        for(unsigned x=0;x<220;x++)row[x]=1;
        if(y && y<8)osd_scanline(row,2,y-1,ram.line[n],2,5);
        UI.extension->display.row(n?65:5,1+n*9+y,n?92:220,row,n?ram.fault_under[y]:ram.under[y],op);
    }
}
void hud_hide(void){
    while(ram.installed)band(--ram.installed,2);
}
__attribute__((noinline)) void hud_draw(void){
    const char *state=ram.phase==FAULT?"POOL FAULT":!ram.phase?"UNAVAILABLE":ram.phase==FILL?"FILLING":
        ram.count?"COUNTING":ram.errors?"CORRUPT":ram.first?"PRIOR FAIL":
        ram.pending?"CHECKING":"INTACT";
    char *p=append(append(ram.line[0],"416K "),state);
    p=decimal(append(p," C"),ram.checks);
    p=decimal(append(p," E"),ram.count?ram.count:ram.errors);
    *p=0;
    band(0,0);ram.installed=1;
    if(ram.first){
        p=append(ram.line[1],"FIRST 0X");
        for(int j=28;j>=0;j-=4)*p++="0123456789ABCDEF"[(ram.first>>j)&15];
        *p=0;
        band(1,0);ram.installed=2;
    }
}
