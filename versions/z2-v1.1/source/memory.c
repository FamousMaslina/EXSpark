#include "runtime.h"
/* The reservation is a limit on the native ring, never a fake queue entry.
 * No client may write this interval until hardware ownership is confirmed. */
#define FLOOR 0x116e3800u
#define CEILING (FLOOR+0x100000u)
unsigned lease(void){
    if(!live())return 0;
    for(unsigned i=0;i<200;i++){
        if(!U8(0x1fc5478+i))continue;
        unsigned start=U32(0x1fc4e38+i*4),length=U32(0x1fc5158+i*4);
        if(start<0x103c5c00u || start>=FLOOR || !length || length>FLOOR-start)return 0;
    }
    return FLOOR;
}
_Static_assert(CEILING==0x117e3800u,"still buffer bound");
