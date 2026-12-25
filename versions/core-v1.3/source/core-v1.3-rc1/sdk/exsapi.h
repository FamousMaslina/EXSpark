#ifndef EXSAPI_H
#define EXSAPI_H
#include <stdint.h>
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
#define EXS_VERSION(major,minor) ((uint32_t)(major)<<16|(minor))
#define EXSAPI_VERSION EXS_VERSION(1,0)
enum ex_error { EX_OK=0, EX_PENDING=1, EX_UNSUPPORTED=-1, EX_INVALID=-2, EX_BUSY=-3,
    EX_SPACE=-4, EX_IO=-5, EX_VERSION=-6, EX_STALE=-7, EX_CORRUPT=-8, EX_CANCEL=-9, EX_BUDGET=-10 };
enum ex_cap { EX_INFO,EX_METER,EX_REQUEST,EX_BATTERY_PERCENT,EX_CAPTURE_COUNT,
    EX_PACKED,EX_MODIFY_COPY,EX_RAW_CANCEL,EX_RAW_SLOT,EX_RAW_PAIR,EX_CFA_STATS,
    EX_IMAGE,EX_GRAPHICS,EX_MEMORY,EX_EVENTS,EX_TICKS,EX_CONFIG,EX_LOG,EX_PLAYBACK,
    EX_VOLTAGE,EX_SHUTTER,EX_MS,EX_PREVIEW,EX_JPEG,EX_RTC,EX_FILES,EX_POWER,EX_EXIF,EX_SENSOR_WRITE,EX_FOCUS,EX_FLASH };
#define EX_BIT(i) (1u<<(i))
enum ex_event_id { EX_INIT,EX_START,EX_STOP,EX_PAUSE,EX_RESUME,EX_IDLE,EX_TIMER,EX_BUTTON,
    EX_MENU_OPEN,EX_MENU_CLOSE,EX_LIVE,EX_METERED,EX_RAW_READY,EX_BEFORE_SAVE,EX_TILE,EX_SAVED,
    EX_CARD_ERROR,EX_PUBLICATION,EX_PLAY_ENTER,EX_PLAY_EXIT,EX_SETTINGS,EX_LOW_BATTERY,EX_PRESSURE,EX_CAPTURE_COMPLETE,EX_END };
enum ex_mode { EX_AUTO,EX_A,EX_S,EX_M };
enum ex_color { EX_RED,EX_GREEN,EX_BLUE,EX_CYAN,EX_MAGENTA,EX_YELLOW };
typedef struct { uint32_t mode,shutter_us,iso,aperture_x10; } ex_request;
typedef struct {
    uint32_t model,firmware,core,api,tick,publications,mode,playback_index;
    int32_t battery_percent,battery_mv;
    uint32_t meter_num,meter_den,meter_f10,meter_iso,flags,raw_slot;
    ex_request requested;
} ex_info;
typedef struct { uint16_t x,y,w,h; } ex_rect;
typedef struct {
    uint32_t width,height,stride,bytes,depth,packing;
    uint8_t cfa[4];
    ex_rect crop;
    int32_t black,white;
    uint32_t frame,slot,exposure_word,aperture_x10,mode;
} ex_frame;
enum { EX_MSB10=1, EX_SAVE_ORIGINAL=0, EX_SAVE_EDIT=1, EX_SAVE_PAIR=2 };
typedef struct {
    uint32_t token,flags;
    uint8_t *packed;
    uint32_t bytes;
    ex_rect region;
    const ex_frame *frame;
} ex_tile;
typedef struct {
    uint32_t samples,sum,low,high,minimum,maximum;
    uint32_t *hist; /* optional 4 x 1024, phase order (y&1)*2+(x&1) */
} ex_stats;
typedef struct { uint32_t event,tick,value; int32_t status; ex_tile *tile; } ex_event;
typedef struct { uint32_t total,free,largest,used,peak,failures,fragments,owned,limit; } ex_memory;
typedef struct { uint32_t id,delay,period; } ex_timer;
typedef struct { uint32_t key,type,length; uint8_t bytes[24]; } ex_value;
enum { EX_INT,EX_BOOL,EX_ENUM,EX_STRING };
enum { EX_ALLOC,EX_ZERO,EX_RESIZE,EX_FREE,EX_SCRATCH,EX_MEASURE,EX_LIMIT };
typedef struct { void *ptr; uint32_t size,align; ex_memory stats; } ex_alloc;
typedef struct { uint32_t id,flags; ex_request request; } ex_shot;
struct ex_api;
typedef int (*ex_callback)(const struct ex_api *,const ex_event *,void *);
typedef struct {
    uint32_t bytes,api,version,requires,budget,autostart;
    const char *name,*author;
    ex_callback handler;
    void *state;
} ex_app;
enum ex_op { EX_GET,EX_SET_EXPOSURE,EX_GET_MV,EX_TRIGGER,EX_TIME_MS,EX_GET_FRAME,EX_SET_SAVE,
    EX_SUBSCRIBE,EX_UNSUBSCRIBE,EX_DELAY,EX_CANCEL_TIMER,EX_READ_CONFIG,EX_WRITE_CONFIG,
    EX_RESET_CONFIG,EX_DEBUG,EX_LAST_ERROR,EX_GET_TICK,EX_GET_PLAYBACK,EX_SET_SLOT,EX_SET_RAW,
    EX_GET_PREVIEW,EX_GET_EXIF,EX_LOCK_FOCUS,EX_SET_FLASH,EX_FS_OPEN,EX_GET_RTC };
/* Calls are synchronous unless EX_PENDING is returned. Function and data
 * pointers are borrowed for one invocation of a trusted native callback. */
typedef struct ex_api {
    uint32_t bytes,version,capabilities;
    int (*call)(uint32_t op,void *arg,uint32_t bytes);
    int (*memory)(uint32_t op,ex_alloc *);
    int (*acquire)(uint32_t token,ex_tile *);
    int (*release)(ex_tile *);
    int (*pixels)(ex_tile *,ex_rect,uint16_t *,uint32_t pitch,uint32_t write);
    int (*statistics)(ex_tile *,ex_rect,ex_stats *);
    int (*process)(uint32_t op,void *params,uint32_t bytes);
    int (*draw)(uint32_t op,void *params,uint32_t bytes);
} ex_api;
static inline int ex_supports(const ex_api *api,uint32_t cap){
    return api && api->bytes>=12 && api->version>>16==1 && cap<32 && (api->capabilities&EX_BIT(cap))!=0;
}
static inline int ex_compatible(const ex_api *api,const ex_app *app){
    if(!api || !app || api->bytes<sizeof(*api) || app->bytes<sizeof(*app) ||
        api->version>>16!=app->api>>16 || api->version<app->api)return EX_VERSION;
    if((api->capabilities&app->requires)!=app->requires)return EX_UNSUPPORTED;
    return app->handler && app->name && app->author ? EX_OK:EX_INVALID;
}
const char *ex_error_string(int);
#ifdef __cplusplus
}
#endif
#endif
