#include "bridge.h"
typedef uint32_t (*one_fn)(uint32_t);
static int read_bytes(void *p,uint32_t n) {
    return FN(0x25c40,uint32_t (*)(void *,uint32_t))(p,n)==0;
}
static int marked(void) {
    uint8_t h[8];
    uint32_t length=FN(0x271fc,uint32_t (*)(void))(),pos=2;
    int found=0;
    if (WORD(0x17e1cc4)) return 0;
    if (length<4 || !read_bytes(h,2) || h[0]!=0xff || h[1]!=0xd8) goto done;
    for (unsigned segment=0;segment<64;segment++) {
        uint32_t n,next;
        if (pos>length || length-pos<4 || pos>65532u || !read_bytes(h,4)) break;
        if (h[0]!=0xff || h[1]==0xda || (h[1]>=0xd0 && h[1]<=0xd9) ||
            !h[1] || h[1]==1 || h[1]==0xff) break;
        n=((uint32_t)h[2]<<8)|h[3];
        if (n<2 || n>length-pos-2u || n>65534u-pos) break;
        next=pos+2u+n;
        if (h[1]==0xef && n==10) {
            static const uint8_t magic[8]={'E','X','S','L','D','R','1',0};
            unsigned i=0;
            if (!read_bytes(h,8)) break;
            while (i<8 && h[i]==magic[i]) i++;
            if (i==8) {found=1;break;}
        } else if (n>2 && FN(0x26700,one_fn)(n-2u)) break;
        pos=next;
    }
done:
    FN(0x44f24,one_fn)(0); /* Unchanged stock read-mode close/reopen/seek. */
    return found;
}
uint32_t c2_metadata(uint32_t option) {
    int trigger=(FLAGS&ARMED)?marked():0;
    uint32_t result=FN(0xd159c,one_fn)(option);
    if ((FLAGS&ARMED) && trigger && BYTE(0x17e303d)!=0xee && BYTE(0x17e303d)!=0xff &&
        *(volatile uint16_t *)(uintptr_t)0x17e3060!=4) FLAGS|=PENDING;
    return result;
}
uint32_t c2_playback_open(uint32_t kind,uint32_t index,uint32_t option) {
    uint32_t result;
    c2_core(EXS_LEAVE);
    FLAGS&=~(ARMED|PENDING);
    if (kind==0x24 && WORD(0x17dd82c) && WORD(0x17dd7cc) && WORD(0x17dd97c)==1)
        FLAGS|=ARMED;
    result=FN(0x47cf4,uint32_t (*)(uint32_t,uint32_t,uint32_t))(kind,index,option);
    FLAGS&=~ARMED;
    if (!result) FLAGS&=~PENDING;
    return result;
}
uint32_t c2_playback_close(uint32_t kind) {
    uint32_t result=FN(0x48b94,one_fn)(kind);
    if (kind!=0x24 || BYTE(0x17e303d)==0xee || BYTE(0x17e303d)==0xff ||
        *(volatile uint16_t *)(uintptr_t)0x17e3060==4) FLAGS&=~PENDING;
    /* No loader, file open, allocation or menu draw runs on the JPEG stack. */
    return result;
}
uint32_t c2_idle(uint32_t a,uint32_t b) {
    if (c2_context()) c2_core(EXS_PREPARE);
    uint32_t result=FN(0x9c6f8,uint32_t (*)(uint32_t,uint32_t))(a,b);
    c2_load_tick();return result;
}
uint32_t c2_display(uint32_t a,uint32_t b) {
    /* Restore the underlay before the foreground's stock playback redraw. */
    if (c2_context()) c2_core(EXS_PREPARE);
    return FN(0x9c338,uint32_t (*)(uint32_t,uint32_t))(a,b);
}
uint32_t c2_receive(uint32_t message) {
    uint32_t result=FN(0x29368,one_fn)(message);
    if (result && c2_context()) c2_core(EXS_PREPARE);
    return result;
}
uint32_t c2_key(uint32_t key,uint32_t b) {
    /* Class 7: A starts UP/tele, F completes it; B/0 belong to DOWN/wide.
     * The old F -> LEAVE routing immediately hid a newly reopened panel.
     * Own the complete UP gesture, emitting one edge even if A repeats.
     * Complete an owned gesture during temporary busy/context transitions
     * too, so its release neither latches UP nor reaches stock zoom. */
    if ((FLAGS&READY) && STATE) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        if ((key&255u)==15 && s->up_down) {
            s->up_down=0;c2_core(EXS_RELEASE);return key;
        }
        if (c2_context()) {
            if ((key&255u)==10) {
                if (!s->up_down) {s->up_down=1;c2_core(EXS_UP);}
                return key;
            }
            /* Ignore duplicate UP-end messages in our supported context. */
            if ((key&255u)==15) return key;
        }
    }
    if (c2_context()) c2_core(EXS_LEAVE);
    return FN(0xb6f60,uint32_t (*)(uint32_t,uint32_t))(key,b);
}
