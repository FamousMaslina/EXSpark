#ifndef EXS_IMAGE_H
#define EXS_IMAGE_H
#include "exsapi.h"
enum ex_filter {
    EX_GAIN, EX_BLACK, EX_LUT, EX_CONTRAST, EX_CLAMP, EX_DEFECT, EX_SMOOTH,
    EX_NOISE, EX_GRAIN, EX_MATRIX, EX_BOX2, EX_FILTER_COUNT
};
/* Planar 10-bit samples except interleaved RGB for EX_MATRIX. Strides in
 * uint16_t samples. CFA spatial filters use distance two, preserving phase. */
typedef struct {
    uint16_t *src,*dst;
    uint32_t width,height,pitch,out_pitch,phase;
    int32_t p[9];
    const uint16_t *lut;
    uint32_t seed,noise,samples;
} ex_image;
int ex_process(uint32_t,void *,uint32_t);
int ex_pixels(ex_tile *,ex_rect,uint16_t *,uint32_t,uint32_t);
int ex_statistics(ex_tile *,ex_rect,ex_stats *);
#endif
