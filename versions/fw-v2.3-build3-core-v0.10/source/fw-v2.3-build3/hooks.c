#include "bridge.h"
typedef uint32_t (*one_fn)(uint32_t);
extern uint32_t c2_repaint_tail(uint32_t);
extern uint32_t c2_sector_tail(struct loader *);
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
    c2_load_tick();
    if ((FLAGS&READY) && STATE && (c2_context() || c2_photo_io())) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        if (c2_context() && (s->up_down&4u)) {
            s->up_down&=~4u;
            /* Tail-dispatch after the core/input stack has unwound; the
             * normal idle service resumes on the following loop. */
            return c2_repaint_tail(BYTE(0x17f0870)?1u:0u);
        }
        /* Physical reads execute only after every core callback has returned.
         * The leaf tail worker also removes this wrapper's register window. */
        if (sector_job(s)->status==1 || (c2_context() && sector_job(s)->status==4)) return c2_sector_tail(s);
    }
    return result;
}
uint32_t c2_display(uint32_t a,uint32_t b) {
    /* Restore the underlay before the foreground's stock playback redraw. */
    if (c2_context()) c2_core(EXS_PREPARE);
    return FN(0x9c338,uint32_t (*)(uint32_t,uint32_t))(a,b);
}
uint32_t c2_receive(uint32_t message) {
    uint32_t result=FN(0x29368,one_fn)(message);
    if(result && c2_live()) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        if ((FLAGS&READY) && s && s->header[0]) {
            c2_core(EXS_ISO_PAUSE);
            if (BYTE(message+2)==1) c2_core(EXS_ISO_CANCEL);
        } else c2_core(EXS_PREPARE);
    }
    if (result && c2_context()) {
        /* Success belongs to the receiver, not the GUI. Returning zero for a
         * consumed class-E key bypasses the foreground's normal completion
         * services (0x2bfc4/0x2a51c), preventing subsequent MCU input delivery.
         * Class-E ownership is decided at its normal dispatcher below. */
        if (BYTE(message+2)==1) c2_core(EXS_LEAVE);
        c2_core(EXS_PREPARE);
    }
    return result;
}
/* Only dispatch the optional ABI events to the exact companion, once
 * startup has finished. The stock movie dispatcher tests 17dd8c8. */
static int iso_input(uint32_t event) {
    struct loader *s=(struct loader *)(uintptr_t)STATE;
    return (FLAGS&28u)==READY && s && s->header[0] && c2_live()
        && !BYTE(0x17dd8c9) && c2_core(event);
}
uint32_t c2_button(uint32_t key) {
    if ((key&255u)==1 && iso_input(EXS_ISO_OK)) return key;
    if (c2_context()) {
        uint32_t event=(key&255u)==1?EXS_MENU:(key&255u)==3?EXS_LEFT:
                       (key&255u)==4?EXS_RIGHT:(key&255u)==5?EXS_DISPLAY:0;
        if (event && c2_core(event)) return key;
        c2_core(EXS_LEAVE);
    }
    /* Preserve the original single-argument class-E handler outside GUI
     * ownership, including unsupported modes and the stock update context. */
    return FN(0xb6bc8,one_fn)(key);
}
uint32_t c2_key(uint32_t key,uint32_t b) {
    /* Class 7: A starts UP/tele, F completes it; B/0 belong to DOWN/wide.
     * The old F -> LEAVE routing immediately hid a newly reopened panel.
     * Own the complete UP gesture, emitting one edge even if A repeats.
     * Complete an owned gesture during temporary busy/context transitions
     * too, so its release neither latches UP nor reaches stock zoom. */
    if ((FLAGS&READY) && STATE) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        if ((key&255u)==15 && (s->up_down&1u)) {
            s->up_down&=~1u;c2_core(EXS_RELEASE);return key;
        }
        if ((key&255u)==0 && (s->up_down&2u)) {
            s->up_down&=~2u;c2_core(EXS_DOWN_END);return key;
        }
        uint32_t k=key&255u;
        if (k==10 || k==11) {
            uint32_t bit=k==10?1u:2u;
            if (s->up_down&bit) return key;
            if (iso_input(k==10?EXS_ISO_UP:EXS_ISO_DOWN)) {
                s->up_down|=bit;
                return key;
            }
        }
        if (c2_context()) {
            if (k==10) {
                s->up_down|=1u;c2_core(EXS_UP);
                return key;
            }
            /* Ignore duplicate UP-end messages in our supported context. */
            if ((key&255u)==15) return key;
            if ((key&255u)==11) {
                if (c2_core(EXS_DOWN)) {s->up_down|=2u;return key;}
            }
        }
    }
    if (c2_context()) c2_core(EXS_LEAVE);
    return FN(0xb6f60,uint32_t (*)(uint32_t,uint32_t))(key,b);
}
/* Only the two photo/motion capture callers are retargeted. The shared MCU
 * transaction and every updater/diagnostic caller retain stock instructions. */
/* See the register-preserving wrapper in raw.S. */

extern uint32_t stock_preview(uint32_t);
uint32_t c2_live_prepare(uint32_t arg) {
    if (c2_live()) {
        /* Normalize a remembered zoom on entry to still preview. Never
         * touch a temporary internal code such as 100 at stock 5c59c. */
        if (WORD(0x17dd850)-1u<6u) {
            WORD(0x17dd850)=0;
            BYTE(0x17dd8c1)=0;
        }
        c2_core(EXS_PREPARE);
    }
    return stock_preview(arg);
}

