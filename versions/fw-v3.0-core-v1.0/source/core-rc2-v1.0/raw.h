#pragma once
#include "../fw-rc2-v3.0/abi.h"
void raw_bind(const struct exs_volume *);
void raw_toggle(unsigned flush);
void raw_stop(void);
void flush_tick(const struct exs_services *,const struct exs_services_ext *);
void raw_scan(const struct exs_services *);

uint32_t raw_step(void);
void raw_sync(void);
/* The foreground selector retires before the synchronous RAW job. */
/* GUI, exposure and RAW jobs run at disjoint foreground stages.
 * Keep two sectors for FAT12 boundary reads and a nibble CRC table. */
union transfer_store {
    struct { uint32_t words[256], table[16]; };
    uint8_t pixels[1744];
};

struct ui_state {
    unsigned confirm,visible,selection,dirty_row,render_wait,exposure,iso_disabled;
    const struct exs_services *services;
    const struct exs_services_ext *extension;
    struct exs_snapshot snapshot;
    unsigned cursor,experimental;
    struct {
        unsigned mode,field,edit,draft,click,previous,value[2];
    } shot;
    unsigned scan,flushing,armed;
    const char *raw_status;
    const struct exs_volume *volume;
    volatile struct raw_job *job;
    volatile uint8_t *binding;
    unsigned tab,stock,active,count,preferred_raw,lua;
    const char *status;
    struct item {char name[9]; uint16_t source,cache,bytes,size;} items[8];
    unsigned monitor,repair;
    struct {unsigned index,jpeg,size,name[3],marker;} scene_id;
};

#include "osd_memory.h"
#include "../fw-rc2-v3.0/bridge.h"
/* Private mutable state lives only inside the loader's 14,647-byte
 * allocation. Executable image, metadata and media buffers are disjoint. */
struct slot_state {
    uint32_t staging,read_crc,dir,second,available,slots[4],reuse,prior_crc;
    uint32_t phase,root,slot,first,cluster,last,copy,index,base,token,digest,endmark,checking;
    uint8_t entry[32];
};
struct catalog {
    unsigned phase,at,dir,end,mirror[2],gen,best,valid,changed,want,source_crc,expected,manual;
    uint32_t saved[2];
};
struct interpreter {
    unsigned pc,sp,wait,vars[8],stack[6],w,h,x,y;
    char label[14];
};

struct monitor {
    unsigned phase,pending,offset,first,count,checks,errors,photos,images,index,mode;
    unsigned installed;
    char line[2][44];
    unsigned owner,cache_base,render_cache;
    uint8_t under[9][220],fault_under[9][92];
};
struct working {
    struct ui_state user;
    unsigned count_layers;
    struct rect boxes[OWNERS];
    struct slot_state slot_state;
    struct catalog catalog;
    struct interpreter interpreter;
    char badge[6];
    uint32_t cache[128];
    union transfer_store media;
    struct {uint8_t left,top,width,style; char label[20];} panels[5];
    struct monitor monitor_state;
};
_Static_assert(sizeof(struct working)<=WORK_BYTES,"Tier 1 overflow");
static inline __attribute__((always_inline)) struct working *work(void){
    /* The loader cannot change address during a foreground callback. */
    uintptr_t base=(*(const uint32_t *)0x017ef8d0u)&~31u;
    return (struct working *)(base+WORK_OFFSET);
}
#define UI         (work()->user)
#define layers     (work()->count_layers)
#define claims     (work()->boxes)
#define raw_badge  (work()->badge)
#define transfer   (work()->media)
#define program    (work()->cache)
#define ram        (work()->monitor_state)
void clear_tab_cache(void);
void monitor_tick(void);
void frame_begin(void);
void monitor_mode(void);
void hud_hide(void);
void hud_draw(void);
