#include "bridge.h"
typedef uint32_t (*one_fn)(uint32_t);
extern uint32_t c2_repaint_tail(uint32_t);
extern uint32_t c2_sector_tail(struct loader *);
uint32_t c2_playback_open(uint32_t kind,uint32_t index,uint32_t option) {
    uint32_t result;
    /* The selection stack must never enter a Core, even when the stale
     * display mode still reports live shooting. New selection invalidates
     * the prior repaint, active sector continuation and script frame. */
    if ((FLAGS&READY) && STATE) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        ++s->pool.images;
        s->up_down=(s->up_down&~4u)|IMAGE_CHANGED;
        s->job.status=0;
    }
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
        HALF(0x17e3060)==4) FLAGS&=~PENDING;
    /* No loader, file open, allocation or menu draw runs on the JPEG stack. */
    return result;
}
extern uint32_t stock_mode(uint32_t);
uint32_t c2_idle(uint32_t a,uint32_t b) {
    uint32_t result=FN(0x9c6f8,uint32_t (*)(uint32_t,uint32_t))(a,b);
    c2_load_tick();
    if ((FLAGS&READY) && STATE) {
        struct loader *s=(struct loader *)(uintptr_t)STATE;
        /* Never carry a write across an input, repaint or scene change. */
        int available=!HALF(0x17f0718) && !WORD(0x17e1cb8) &&
                      !WORD(0x17efc3c) && !BYTE(0x17f0820);
        int playback=available && c2_context();
        /* Leave the Core and its register windows before changing modes.
         * Take a request once. Never synthesize an MCU reply or a shutter. */
        if(s->shoot.paper && s->shoot.wb_tag==WB_V2 && ++s->shoot.frames>180){
            s->shoot.paper=s->shoot.transition=0;
        }
        if(s->shoot.transition && s->shoot.wb_tag==WB_V2){
            unsigned target=s->shoot.transition;
            s->shoot.transition=0;
            if(available && !s->job.status && !s->shoot.busy && !WORD(0x17ef8b0) &&
               WORD(0x17e1de0)==1 && WORD(0x17dd824)==1 &&
               ((target==10 && playback) || (target==9 && c2_photo_io()))){
                s->up_down&=~4u;
                return stock_mode(target);
            }
            s->shoot.paper=0;
        }
        if(s->job.status==4 && !playback)s->job.status=6;
        if (playback && s->job.status!=4 && (s->up_down&4u)) {
            s->up_down&=~4u;
            /* Tail-dispatch after the core/input stack has unwound; the
             * normal idle service resumes on the following loop. */
            return c2_repaint_tail(BYTE(0x17f0870)?1u:0u);
        }
        /* Physical reads execute only after every core callback has returned.
         * The leaf tail worker also removes this wrapper's register window. */
        if(s->job.status==4 || (s->job.status==1 && (playback || (available && c2_photo_io()))))return c2_sector_tail(s);
    }
    return result;
}
uint32_t c2_display(uint32_t a,uint32_t b) {
    /* Restore the underlay before the foreground's stock playback redraw. */
    if (c2_context()) c2_core(EXS_PREPARE);
    return FN(0x9c338,uint32_t (*)(uint32_t,uint32_t))(a,b);
}
SEG(extra) uint32_t c2_receive(uint32_t message) {
    uint32_t result=FN(0x29368,one_fn)(message);
    if(result && (FLAGS&READY) && STATE){
        struct loader *s=(void *)(uintptr_t)STATE;
        if(s->shoot.wb_tag==WB_V2 && s->shoot.paper){
            s->shoot.paper=s->shoot.transition=0;
        }
    }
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
    /* E3 is physical RIGHT and E4 is LEFT. Do not reuse the reversed
     * historical playback names in the live photo binding. */
    unsigned k=key&255;
    if ((k==1 || k==3 || k==4) && iso_input(k==1?EXS_ISO_OK:k+27)) return key;
    if (c2_context()) {
        if ((k==1 || k-3<=2) && c2_core(8+k)) return key;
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
            uint32_t bit=k-9;
            if (s->up_down&bit) return key;
            if (iso_input(k+15)) {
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
