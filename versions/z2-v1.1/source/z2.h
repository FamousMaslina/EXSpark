#pragma once
#include "hal.h"
#if !defined(__arm__) || !defined(__ARMEL__) || defined(__thumb__)
#error SX745 requires little-endian ARM state
#endif
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned u32;
#define U8(a) (*(volatile u8 *)(a))
#define U16(a) (*(volatile u16 *)(a))
#define U32(a) (*(volatile u32 *)(a))
#define AE(off) U32(0x1fc07d0+(off))
#define UI 0x1fc214c
extern unsigned exs_raw(void);
extern int cycle_raw(void);
static inline unsigned hal_model(void){return HAL_Z2;}
static inline unsigned hal_caps(void){return HAL_Z2_SERVICES;}
static inline unsigned hal_raw(void){return exs_raw();}
static inline int hal_toggle_raw(void){return cycle_raw();}
static inline int still(void){
    unsigned d=U8(0x1fc3099);
    /* Stock 141CDC and 160E84 distinguish both shooting displays. */
    unsigned selector=U8(0x1fc30cb);
    return (selector==0 || selector==2) && d<=18 && !(d&1);
}
static inline int live(void){
    return U8(0x1fd470b)==1 && !U8(0x1fd4762) && !U8(0x1fd476c) &&
           U32(UI+0x60)==1 && still();
}
static inline int available(void){
    return live() && !U8(0x1fd4a39) && !U8(0x1fd4a3f) &&
           !U8(0x1fd719e) && !U8(0x1fd47d2);
}
extern int read_sector(unsigned,unsigned,void*,unsigned);
extern int write_sector(unsigned,unsigned,const void*,unsigned);
extern int pool_get(void **,unsigned,unsigned);
extern void osd_lock(int),osd_clear(int);
extern int osd_text(const char *,int,int,unsigned);
extern int stock_clock(void);
extern unsigned stock_iso(unsigned);
extern unsigned stock_tag(unsigned);
extern unsigned stock_limit(void),stock_limit2(void);
extern unsigned stock_meter(unsigned,unsigned);
extern void stock_redraw(unsigned);
