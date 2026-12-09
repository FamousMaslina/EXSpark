#include "payload.h"
typedef uint32_t (*one_fn)(uint32_t);
typedef uint32_t (*read_fn)(void *,uint32_t);
typedef uint32_t (*size_fn)(void);
static int read_bytes(void *p, uint32_t n) {
    return FN(0x25c40,read_fn)(p,n)==0;
}
static int marked(void) {
    uint8_t h[8];
    uint32_t length=FN(0x271fc,size_fn)(), pos=2;
    int found=0;
    if(C2_WORD(0x17e1cc4)) return 0;
    if(length<4 || !read_bytes(h,2)) goto done;
    if(h[0]!=0xff || h[1]!=0xd8) goto done;
    for(unsigned segment=0;segment<64;segment++) {
        uint32_t n, next;
        if(pos>length || length-pos<4 || pos>65532u || !read_bytes(h,4)) break;
        if(h[0]!=0xff || h[1]==0xda || (h[1]>=0xd0 && h[1]<=0xd9) ||
           h[1]==0 || h[1]==1 || h[1]==0xff) break;
        n=((uint32_t)h[2]<<8)|h[3];
        if(n<2 || n>length-pos-2u || n>65534u-pos) break;
        next=pos+2u+n;
        if(h[1]==0xef && n==10) {
            static const uint8_t magic[8]={'C','2','D','U','M','P','1',0};
            unsigned i=0;
            if(!read_bytes(h,8)) break;
            while(i<8 && h[i]==magic[i]) i++;
            if(i==8) { found=1; break; }
        } else if(n>2 && FN(0x26700,one_fn)(n-2u)) break;
        pos=next;
    }
done:
    /* This is the stock read-mode close/reopen/seek operation, after reads return. */
    FN(0x44f24,one_fn)(0);
    return found;
}
uint32_t c2_metadata(uint32_t option) {
    int trigger=0;
    if((C2_FLAGS&(ARMED|ATTEMPTED))==ARMED) trigger=marked();
    uint32_t result=FN(0xd159c,one_fn)(option);
    if(trigger && C2_BYTE(0x17e303d)!=0xff &&
       *(volatile uint16_t *)(uintptr_t)0x17e3060!=4) C2_FLAGS|=PENDING;
    return result;
}
uint32_t c2_playback_close(uint32_t kind) {
    uint32_t result=FN(0x48b94,one_fn)(kind);
    if(kind==0x24 && (C2_FLAGS&(PENDING|ATTEMPTED))==PENDING) {
        C2_FLAGS&=~PENDING;
        /* Match the stock selected-image caller's final rejection conditions.
         * Some post-metadata processing happens inside app_open before close. */
        uint32_t format=C2_BYTE(0x17e303d);
        if(format==0xee || format==0xff ||
           *(volatile uint16_t *)(uintptr_t)0x17e3060==4) return result;
        C2_FLAGS|=ATTEMPTED;
        c2_signal(RUNNING);
        c2_signal((uint32_t)c2_dump());
    }
    return result;
}
