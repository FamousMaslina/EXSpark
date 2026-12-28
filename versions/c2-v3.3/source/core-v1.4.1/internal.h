#pragma once
#include "raw.h"
#include "sdk/exsapi.h"
enum { MAIN_BANK, RAW_BANK, APPS, CATALOG, PROCESSING, RESOURCES, MENU_BANK, COLOR_BANK, FILM_BANK };
/* The V3.1 loader cleared this entire range and had no AF service.
 * Only the low byte of AF1 is a client request. */
#define AF_WORD (((volatile struct loader *)UI.binding)->shoot.af)
#define AF_MODE UI.binding[AF_SERVICE+3]

static inline void next_bank(unsigned id){UI.binding[361]=id+1;}
/* Stable EXP1 bit positions. Retired bits must never acquire a new meaning. */
enum { APP_HISTOGRAM=2u, APP_CONSOLE=16u, APP_MASK=APP_HISTOGRAM|APP_CONSOLE };
struct allocation {uint32_t address,size;uint16_t owner,align;};
struct wb_settings {
    uint16_t red,blue;
    int8_t amber,magenta;
    uint8_t manual,visual;
};
_Static_assert(sizeof(struct wb_settings)==8,"WB2 preferences");
#define SERVICE (((volatile struct loader *)UI.binding)->shoot)
#define WB RT.balance
/* Off, enabled, or a latched high selector during the still worker. */
#define HIGH_ISO SERVICE.high_iso
#define HIGH_PREF 0x48493101u
#define ISO_VALUES {0,141,200,283,400,100,0,0,500,640,800,1000,1250,1600}
#include "hal/c2.h"
static inline unsigned af_available(void){return hal_af();}
static inline int rc2(void){return hal_wb();}
static inline int film_available(void){return hal_film();}
struct recipe {
    unsigned control,gains;
    char file[8],label[12];
};
struct film_list {
    volatile struct film_request request;
    unsigned at,end;
    unsigned short phase,index,count,active,errors,limit;
    struct recipe items[7];
};
_Static_assert(192+sizeof(struct film_list)<=DIR_BYTES,"film capacity");
#define FILMS (*(struct film_list *)((uint8_t *)work()+DIR_OFFSET+192))
static inline void select_film(unsigned i){
    struct film_list *f=&FILMS;
    f->request.control=0;
    f->active=i;
    if(i){
        f->request.gains=f->items[i-1].gains;
        f->request.control=f->items[i-1].control;
    }
}
enum { PAPER_OFF, PAPER_ARMED, PAPER_READING, PAPER_SET, PAPER_FAILED };
struct runtime {
    unsigned initialized, apps,running,mf[2],mf_on,token,results[4][16];
    ex_frame frame;
    char message[32],raw_message[32];
    unsigned ticks,photos,mode,keys,events,last_error,app_id;
    unsigned current,peak,failures,app_limits[8],app_peaks[8];
    struct allocation blocks[16];
    unsigned due[8],interval[8],mask[8];
    char trace[8][20];
    unsigned cursor,level,sequence,config_dirty;
    ex_value prefs[4];
    unsigned job[8]; /* glyphs, log state and scheduler */
    unsigned focus_range,paper,save_wb,flags;
    ex_tile active;
    int availability[2];
    struct wb_settings balance;
    unsigned sums[3],last_cycle,good,editing,box;
    int draft;
};
_Static_assert(sizeof(struct runtime)<=V4_WORK-DIR_OFFSET-DIR_BYTES,"runtime budget");
#define RT (*(struct runtime *)((uint8_t *)work()+DIR_OFFSET+DIR_BYTES))
static inline unsigned limited(int n){
    return n<128?128:n>511?511:(unsigned)n;
}
static inline void publish_wb(void){
    if(rc2()){
        unsigned r=limited(WB.red+4*(WB.magenta+WB.amber));
        unsigned b=limited(WB.blue+4*(WB.magenta-WB.amber));
        SERVICE.gains=WB.manual?(r<<16)|b:0;
    }
}
static inline void publish_mf(void){
    if(af_available())
        ((volatile struct loader *)UI.binding)->shoot.mf=
            (RT.mf_on?0x4d460000u:0)|(RT.mf[0]<<8)|RT.mf[1];
}
static inline void keep(char *d,const char *s){
    unsigned n=0;
    while(n<31 && s[n]){d[n]=s[n];n++;}
    d[n]=0;
}
static inline unsigned header_word(unsigned index){
    return ((const unsigned *)((const struct loader *)UI.volume)->file)[index];
}
