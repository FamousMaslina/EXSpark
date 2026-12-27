/* EXSpark HAL V1.1. Stable service bits on both CPUs. */
#ifndef EXSPARK_HAL_H
#define EXSPARK_HAL_H
/* The target implementation is statically bound. No target pointers,
 * compiler layouts or SDK types are serialized into the common directory. */
#define EXS_HAL_VERSION 0x0101u
enum hal_model { HAL_C2=1, HAL_C720=2 };
enum hal_feature {
    H_RAW=1, H_PREFS=2, H_FLASH=4, H_AF=8, H_WB=16, H_FILM=32,
    H_SCRIPTS=64, H_EXPOSURE=128, H_OSD=256
};
#define HAL_C2_BASE (H_RAW|H_PREFS|H_EXPOSURE|H_OSD)
#define HAL_C2_SERVICES (HAL_C2_BASE|H_SCRIPTS|H_AF|H_WB|H_FILM)
#define HAL_C720_SERVICES (H_RAW|H_PREFS|H_FLASH|H_OSD)
#ifndef HAL_PROVIDER
static inline unsigned hal_model(void);
static inline unsigned hal_caps(void);
static inline unsigned hal_raw(void);
static inline int hal_toggle_raw(void);
static inline int hal_has(unsigned mask){return (hal_caps() & mask)==mask;}
#endif
#endif
