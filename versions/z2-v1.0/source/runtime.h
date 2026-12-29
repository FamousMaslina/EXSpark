#pragma once
#include "z2.h"
#include "profile.h"
enum { FORMAT, DATE, FLASH, ISO, EXT, MIN_ISO, MAX_ISO, METER, STOP, NSET };
enum { READY, SAVED, SESSION, FAILED };
typedef struct {
    u32 pair[2], gen, id, card, metered, selected;
    u8 pref[NSET], slot, active, status, open, tab, row, quick, painted;
    u8 gui[1024] __attribute__((aligned(4)));
    u8 io[512] __attribute__((aligned(32)));
} State;
/* Reserved pointer in the application's alignment gap. The startup zero loop
 * covers it. The heap break at 1fd81a0 and initialized data at 1fd81b0 stay intact. */
#define S (*(State * volatile *)0x1fd81a4)
static inline State *state(void){
    State *s=S;
    return s && s->active ? s : (State *)0;
}
State *load(void);
void save(State *s);
extern const unsigned short iso[],gain[];
