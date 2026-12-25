/* EXSpark hardware abstraction layer V1.1 */
#pragma once
#include "hal.h"
/* The paired C-2 loader provides banked services. Do not query until bind.
 * AF, WB and film vary with the installed bridge, even on the same body. */
static inline unsigned hal_model(void){return HAL_C2;}
static inline int hal_af(void){return (AF_WORD&0xffffff00u)==AF_V1;}
static inline int hal_wb(void){return SERVICE.wb_tag==WB_V2;}
static inline int hal_film(void){return SERVICE.spare==FILM_V1;}
static inline unsigned hal_caps(void){
    return (UI.extension->capabilities>>16) & (HAL_C2_BASE|H_SCRIPTS|
        (hal_af()?H_AF:0)|(hal_wb()?H_WB:0)|(hal_film()?H_FILM:0));
}
static inline int scripts_available(void){return !!(UI.extension->capabilities&(H_SCRIPTS<<16));}
static inline unsigned hal_raw(void){return UI.armed && !UI.flushing;}
static inline int hal_toggle_raw(void){
    library_cancel();
    UI.extension->write_sector(0,0,0,0);
    raw_toggle(0);
    UI.preferred_raw=!!UI.scan;
    return 1;
}
static inline int hal_focus_fixed(void){return BYTE(0x17dd8a8)!=0;}
