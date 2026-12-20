#pragma once
#include "raw.h"
#include "sdk/exsapi.h"
enum { MAIN_BANK, RAW_BANK, APPS, CATALOG, PROCESSING, RESOURCES };
static inline void next_bank(unsigned id){UI.binding[361]=id+1;}
/* Stable EXP1 bit positions. Retired bits must never acquire a new meaning. */
enum { APP_HISTOGRAM=2u, APP_CONSOLE=16u, APP_MASK=APP_HISTOGRAM|APP_CONSOLE };
struct allocation {uint32_t address,size;uint16_t owner,align;};
struct runtime {
    unsigned initialized, apps,running,reserved0[3],token,results[4][16];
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
    unsigned reserved1[3],flags;
    ex_tile active;
    int availability[2];
};
_Static_assert(sizeof(struct runtime)<=V4_WORK-DIR_OFFSET-DIR_BYTES,"runtime budget");
#define RT (*(struct runtime *)((uint8_t *)work()+DIR_OFFSET+DIR_BYTES))
static inline void keep(char *d,const char *s){
    unsigned n=0;
    while(n<31 && s[n]){d[n]=s[n];n++;}
    d[n]=0;
}
static inline unsigned header_word(unsigned index){
    return ((const unsigned *)((const struct loader *)UI.volume)->file)[index];
}
