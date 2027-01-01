/* EXSpark hardware abstraction layer V1.3 */
#pragma once
#include "hal.h"
_Static_assert(EXS_HAL_VERSION==0x0103 && HAL_C720==2,"C720 adapter");
#define C720_GUI_ABI 0x0101u
extern unsigned raw_get(void);
extern unsigned raw_set(unsigned);
static inline unsigned hal_model(void){return HAL_C720;}
const volatile unsigned exs_services=HAL_C720_SERVICES|H_WB|H_EXPOSURE|H_AF|H_SCRIPTS|H_LUA3|H_SHOOT;
static inline unsigned hal_caps(void){return exs_services;}
static inline unsigned hal_raw(void){return raw_get();}
static inline int hal_toggle_raw(void){return raw_set(!hal_raw());}
