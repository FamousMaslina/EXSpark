/* HAL 1.2 keeps the 1.1 wire bits and adds a statically bound ARM target. */
#pragma once
#define EXS_HAL_VERSION 0x0102u
enum hal_model { HAL_C2=1, HAL_C720=2, HAL_Z2=3 };
enum hal_feature {
    H_RAW=1, H_PREFS=2, H_FLASH=4, H_AF=8, H_WB=16, H_FILM=32,
    H_SCRIPTS=64, H_EXPOSURE=128, H_OSD=256
};
#define HAL_C2_BASE (H_RAW|H_PREFS|H_EXPOSURE|H_OSD)
#define HAL_C2_SERVICES (HAL_C2_BASE|H_SCRIPTS|H_AF|H_WB|H_FILM)
#define HAL_C720_SERVICES (H_RAW|H_PREFS|H_FLASH|H_OSD)
#define HAL_Z2_SERVICES (H_RAW|H_PREFS|H_FLASH|H_EXPOSURE|H_OSD)
#ifndef HAL_PROVIDER
static inline unsigned hal_model(void);
static inline unsigned hal_caps(void);
static inline unsigned hal_raw(void);
static inline int hal_toggle_raw(void);
static inline int hal_has(unsigned mask){return (hal_caps() & mask)==mask;}
#endif
