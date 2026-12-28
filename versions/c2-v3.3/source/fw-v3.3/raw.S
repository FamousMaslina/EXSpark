.section .dispatch4,"ax"
.align 4
/* Metering 5207c calls 5f800 at 52ed8 only after its fixed-focus bypass.
 * Preserve o7 and all consumed arguments. 5f800 never uses i3 or i5.
 * Carry the validated mode in i3 to the delay slot at 5f998. The scan
 * frame then sees the latch at fp+104, above args 7..9 and below the
 * two locals at +112 and +116 in the 120-byte caller frame. */
/* Stock 63ab8 calls the writer with o0=0. Carry its link and operation
 * without ever invoking the card overlay from the imaging stack. */
.global c2_film
c2_film:
    ba film_setup
     mov %i4,%o1
.global c2_wb
c2_wb:
    mov %i7,%o1
    ba wb_coefficients
     mov %i0,%o2

/* Arrive only from the three normal result stores, before Olympus
 * performs its range warning. No changes to the decision or warning. */
.global c2_focus_result
c2_focus_result:
    sethi %hi(0x17ef8d0),%o5
    ld [%o5+0xd0],%o5
    and %o5,28,%o4
    cmp %o4,8
    bne 1f
     and %o5,-32,%o5
    set 0x17f34a0,%o4
    sub %o5,%o4,%o4
    srl %o4,3,%o4
    cmp %o4,0x7dc
    bgu 1f
     nop
    ld [%o5+404],%o4
    cmp %o4,1
    bne 1f
     sethi %hi(0x17e30a0),%g2
    ld [%g2+0xa0],%o4
    st %o4,[%o5+404]
1:  ba focus_next
     sethi %hi(0x17ef000),%g2

.global c2_af_entry
c2_af_entry:
    set 0x92be0,%g2
    cmp %i7,%g2
    be 1f
     clr %o3
    add %g2,0x44,%g2
    cmp %i7,%g2
    bne af_scan
     nop
1:
    sethi %hi(0x17dd800),%o5
    ld [%o5+0x4c],%g2
    cmp %g2,15
    bne af_scan
     ld [%o5-16],%g2
    sub %g2,1,%g2
    cmp %g2,1
    bgu af_scan
     nop
    sethi %hi(0x17ef8d0),%o5
    ld [%o5+0xd0],%o5
    and %o5,28,%g2
    cmp %g2,8
    bne af_scan
     and %o5,-32,%o5
    set 0x17f34a0,%g2
    sub %o5,%g2,%g2
    srl %g2,3,%g2
    cmp %g2,0x7dc
    bgu af_scan
     nop
    ldub [%o5+344],%g2
    cmp %g2,1
    bne af_scan
     ld [%o5+1012],%g2
    cmp %g2,4
    bne af_scan
     nop
    ld [%o5+384],%o3
    set 0x41463100,%g2
    sub %o3,%g2,%o3
    cmp %o3,2
    bgu,a af_scan
     clr %o3
    /* Only the validated A/S/M latch for this still enables MF.
     * o0..o2 are live until all checks pass. No direct motor writes.
     * MF bytes are 'M','F',normal offset 0..16,macro offset 0..32. */
    mov 1,%g2
    st %g2,[%o5+404]   /* armed, but no confirmed result */
    ldub [%o5+350],%g2
    sub %g2,1,%g2
    cmp %g2,2
    bgu af_scan
     lduh [%o5+388],%g2
    set 0x4d46,%o4
    cmp %g2,%o4
    bne af_scan
     clr %o4
    sethi %hi(0x17dd7f0),%g2
    ld [%g2+0x3f0],%g2
    cmp %g2,1
    be 2f
     ldub [%o5+390],%g2
    cmp %g2,16
    bgu af_scan
     nop
    ba 3f
     mov -6,%o5
2:  ldub [%o5+391],%g2
    cmp %g2,32
    bgu af_scan
     mov 2,%o5
3:  sethi %hi(0x17e2008),%o0
    ld [%o0+8],%o0
    sub %o0,56,%o1
    cmp %o1,64
    bgu,a 4f
     mov 99,%o0
4:  add %o0,%o5,%o0
    and %o0,-2,%o0
    ba af_fixed
     add %o0,%g2,%o0

/* Preserve the native samples, peak tracking and refinement. These three
 * BA,A sites resume at the next original word or an existing decision.
 * No additional register windows, calls or MMIO in the measurement loop. */
.global c2_af_early
c2_af_early:
    ld [%fp+104],%g2
    cmp %g2,1
    be af_track
     add %fp,-1344,%o4
    cmp %g2,2
    be,a af_threshold
     sub %o4,400,%o4     /* primary peak instead of combined[index+100] */
    ba af_threshold
     nop
.global c2_af_final
c2_af_final:
    ld [%fp+104],%o1
    cmp %o1,1
    be af_check_combined
     add %fp,-144,%o0
    ba af_check_primary
     nop
.global c2_af_rejected
c2_af_rejected:
    ld [%fp+104],%o1
    cmp %o1,2
    be,a af_fallback
     clr %l2             /* report primary extrema on this C0 return */
    ba af_check_combined
     add %fp,-144,%o0

/* Ordinary still, BA,A replaces SETHI at 9365c. Only o0..5 and ICC
 * are dead. Keep stock link, globals and stack. One bridge window during
 * media calls, no Core frames. Never resume a job after leaving this site. */
.section .extra,"ax"
.align 4
.global raw_still
raw_still:
    sethi %hi(0x17ef8d0),%o5
    ld [%o5+0xd0],%o5
    and %o5,28,%o4
    cmp %o4,8
    bne resume
     and %o5,-32,%o5
    set 0x17f34a0,%o4
    sub %o5,%o4,%o4
    srl %o4,3,%o4
    cmp %o4,0x7dc
    bgu resume
     sethi %hi(0x17fd000),%o4
    lduh [%o5+344],%o4
    cmp %o4,0x101
    bne resume
     nop
    ldstub [%o5+346],%o4
    tst %o4
    bnz resume
     nop
    clrb [%o5+345]
    sethi %hi(0x17fd000),%o4
    cmp %sp,%o4
    blu,a resume
     clrb [%o5+346]
    save %sp,-96,%sp
    mov %g1,%l0
    mov %g3,%l1
    mov %g4,%l2
    mov %g5,%l3
    mov %g6,%l4
    mov %g7,%l5
    set 24000,%l6
    clr [%i5+376]
again:
    call c2_core
     mov 24,%o0
    tst %o0
    bz finish
     deccc %l6
    bz finish
     cmp %o0,1
    be read
     ld [%i5+364],%o1
    cmp %o0,2
    bne finish
     nop
    set 0x20174,%l7
    ba transfer
     nop
read:
    set 0x20098,%l7
transfer:
    ld [%i5+368],%o2
    ld [%i5+372],%o3
    dec %o3
    cmp %o3,31
    bgu finish
     inc %o3
    mov %i5,%o0
    call raw_valid
     mov %l7,%o4
    tst %o0
    bz finish
     ld [%i5+364],%o1
    ld [%i5+368],%o2
    ld [%i5+372],%o3
    jmpl %l7,%o7
     mov 1,%o0
    ba again
     st %o0,[%i5+376]
finish:
    mov %l0,%g1
    mov %l1,%g3
    mov %l2,%g4
    mov %l3,%g5
    mov %l4,%g6
    mov %l5,%g7
    clrb [%i5+346]
    restore
resume:
    ba early_next
     sethi %hi(0x17dd400),%g2

/* 297f8 saves one window. Its early error paths return that window's
 * outgoing o2 at 2990c, without defining it first. Keep stock depth and
 * the incoming value across the Core call. Stock 297f8 uses i0 only,
 * leaving i4 and i5 untouched for the loader pointer and caller link. */
.section .text,"ax"
.align 4
.global c2_meter_wait
c2_meter_wait:
    sethi %hi(0x17ef8d0),%o4
    ld [%o4+0xd0],%o4
    and %o4,28,%o5
    cmp %o5,8
    bne stock_meter
     and %o4,-32,%o4
    tst %o4
    bz stock_meter
     nop
    save %sp,-104,%sp
    mov %o2,%l0
    ld [%i4+340],%l1
    or %l1,8,%l1
    st %l1,[%i4+340]
    call c2_core
     mov 16,%o0
    mov %l0,%o2
    restore
    mov %o7,%o5
    call stock_meter
     nop
    mov %o5,%o7
    save %sp,-96,%sp
    ld [%i4+340],%l1
    andn %l1,8,%l1
    st %l1,[%i4+340]
    call c2_core
     mov 17,%o0
    ret
     restore

/* Sole caller b1e50. RC3.1 forces the still branch. Drop the
 * temporary window BEFORE capture, retaining all original arguments.
 * Substitute only for the default (zero) selector. Keep the gate scoped to the
 * normal call, including with automatic ISO. g2 is scratch in stock 92818. */
.section .extra,"ax"
.align 4
.global c2_iso_still
c2_iso_still:
    save %sp,-96,%sp
    sethi %hi(0x17ef8d0),%l0
    ld [%l0+0xd0],%l0
    and %l0,28,%l1
    cmp %l1,8
    bne iso_stock
     and %l0,-32,%l0
    set 0x17f34a0,%l1
    sub %l0,%l1,%l1
    srl %l1,3,%l1
    cmp %l1,0x7dc
    bgu iso_stock
     nop
    ldub [%l0+344],%l1
    cmp %l1,1
    bne iso_stock
     ldub [%l0+347],%l1
    clr [%l0+404]   /* No success survives entry to a new still. */
    clr [%l0+412]   /* A shutter request cancels white paper. */
    clr [%l0+408]
    mov %l0,%l5
    sethi %hi(0x17dd800),%l0
    ld [%l0+0x4c],%l2
    cmp %l2,15
    bne iso_stock
     lduh [%l0+0xc8],%l2
    tst %l2
    bnz iso_stock
     sethi %hi(0x17e1c00),%l2
    ldub [%l2+0x1da],%l2
    tst %l2
    bnz iso_stock
     sethi %hi(0x17f0400),%l2
    ldub [%l2+0x38b],%l3
    cmp %l3,1
    bne iso_stock
     lduh [%l2+0x38c],%l3
    ldub [%l2+0x3ff],%l2
    orcc %l2,%l3,%g0
    bnz iso_stock
     ldub [%l5+348],%l3
    lduh [%l0+0xc2],%l2
    tst %l2
    bnz,a 3f
     clr %l3
3:  orcc %l1,%l3,%g0
    bz iso_stock
     cmp %l3,3
    bgu iso_stock
     cmp %l1,5
    bleu normal_iso
     sub %l1,8,%l4
    /* 6/7 remain unsupported. Only EXSGUI can arm 8..13. */
    cmp %l4,5
    bgu iso_stock
     ldub [%l5+351],%l6
    cmp %l6,1
    bne iso_stock
     tst %l2
    bnz iso_stock
     sethi %hi(0x17ef000),%o0
    /* Reject fallback, unordered or stale AGC anchors. The entire
     * extension must fit in the linear 512..1023 segment. */
    ld [%o0+0x330],%o1
    ld [%o0+0x380],%o2
    ld [%o0+0x384],%o3
    cmp %o1,10
    blu iso_stock
     cmp %o1,%o2
    bgeu iso_stock
     cmp %o2,%o3
    bgeu iso_stock
     sub %o3,512,%o4
    cmp %o4,171
    bgu iso_stock
     sethi %hi(0x17e2000),%o4
    lduh [%o4+12],%o5
    cmp %o1,%o5
    bne iso_stock
     lduh [%o4+14],%o5
    cmp %o2,%o5
    bne iso_stock
     lduh [%o4+16],%o5
    cmp %o3,%o5
    bne iso_stock
     nop
    stb %l1,[%l5+351]
    mov 4,%l1
normal_iso:
    tst %l1
    bnz,a 1f
     stb %l1,[%l0+0xc9]
1:  clr [%l5+356]
    stb %l3,[%l5+350]
    restore
    call stock_still
     nop
    set 0xb1e50,%o7
    sethi %hi(0x17ef8d0),%g2
    ld [%g2+0xd0],%g2
    and %g2,-32,%g2
    clrb [%g2+350]
    ldub [%g2+351],%o4
    cmp %o4,8
    mov 1,%o5
    bgeu,a 2f
     stb %o5,[%g2+351]
2:  ldub [%g2+347],%o4
    tst %o4
    sethi %hi(0x17dd800),%g2
    bnz,a 1f
     clrb [%g2+0xc9]
1:  retl
     nop
iso_stock:
    ba stock_still
     restore

/* Only the paired B1E50 wrapper can set the active mode byte. A normal
 * return clears it, even on cancellation. Reject other stock callers,
 * flash, burst and movie paths. RAM reads only until the gate succeeds. */
.macro active fallback
    sethi %hi(0x17ef8d0),%o1
    ld [%o1+0xd0],%o1
    and %o1,28,%o2
    cmp %o2,8
    bne \fallback
     and %o1,-32,%o1
    set 0x17f34a0,%o2
    sub %o1,%o2,%o2
    srl %o2,3,%o2
    cmp %o2,0x7dc
    bgu \fallback
     nop
    ldub [%o1+350],%o2
    sub %o2,2,%o3
    cmp %o3,1
    bgu \fallback
     sethi %hi(0x17f0400),%o3
    lduh [%o3+0x352],%o3
    tst %o3
    bnz \fallback
     nop
.endm

/* Replace the 4c890 CALL. Stock SAVE and the entire calibrated timing
 * correction are retained. Working code 0 is wide, not 28 (530b4).
 * Geometric midpoints of the three corrections are about 1.94 and 5.99. */
.section .text,"ax"
.global c2_iris
c2_iris:
    sethi %hi(0x17ef8d0),%o3
    ld [%o3+0xd0],%o3
    and %o3,28,%o4
    cmp %o4,8
    bne no_override
     and %o3,-32,%o3
    set 0x17f34a0,%o4
    sub %o3,%o4,%o4
    srl %o4,3,%o4
    cmp %o4,0x7dc
    bgu no_override
     nop
    ldub [%o3+350],%o4
    sub %o4,1,%o5
    cmp %o5,2
    bgu no_override
     sethi %hi(0x17f0400),%o5
    lduh [%o5+0x352],%o5
    tst %o5
    bnz no_override
     btst 4,%o7
    /* The link is 4c890 for iris or 4e4c4 for reporting. Only raise
     * the local report ceiling after a successful scoped timing override.
     * Keep the original measured input, split and rounding. No AE limit
     * variable or EXIF field is patched. */
    bz iris_mode
     cmp %o4,2
    ld [%o3+356],%o4
    tst %o4
    bnz,a stock_split
     sethi %hi(4000768),%o0
    ba stock_split
     nop
no_override:
    btst 4,%o7
    bnz stock_split
     nop
    ba stock_iris
     nop
iris_mode:
    mov %o3,%o1
    bne 1f
     ldub [%o1+349],%o4
    sethi %hi(0x17ef000),%o3
    ld [%o3+0x2e0],%o3
    ld [%o1+352],%o5
    add %o3,%o3,%o1
    cmp %o5,%o1
    bleu 2f
     clr %o4
    umul %o3,6,%o1
    cmp %o5,%o1
    bleu 2f
     mov 56,%o4
    mov 90,%o4
1:  cmp %o4,90
    be 2f
     cmp %o4,56
    bne,a 2f
     clr %o4
2:  sethi %hi(0x17ee800),%o1
    st %o4,[%o1+0x284]
    ba iris_correction
     save %sp,-96,%sp

/* 533d4 was SETHI g2. l2 is the unforced, aperture-corrected
 * meter sum. The following stock block kills o1..o4 before use.
 * Apply only after the AE pass and before the half-press report.
 * Keep the original CALL at 53464. The capture stage 53d10 reloads
 * f2e0 and uses ea8c for the count of full 33299 us periods. */
.section .extra,"ax"
.global c2_time
c2_time:
    active time_stock
    cmp %i2,4
    bgeu time_stock
     sethi %hi(0x17dd800),%o3
    lduh [%o3+0xc2],%o3
    tst %o3
    bnz time_stock
     ld [%o1+352],%o4
    sub %o4,1000,%o2
    set 3999000,%o3
    cmp %o2,%o3
    bgu time_stock
     sethi %hi(33299),%o3
    or %o3,%lo(33299),%o3
    st %l2,[%o1+356]
    /* Avoid a negative reconstructed remainder in stock 59280.
     * 110 + 500 - 101 reaches line four in 58664. */
    clr %o2
1:  cmp %o4,%o3
    blu 2f
     cmp %o4,110
    inc %o2
    ba 1b
     sub %o4,%o3,%o4
2:  blu,a 3f
     mov 110,%o4
3:  sethi %hi(0x17ee800),%g2
    st %o2,[%g2+0x28c]
    st %o4,[%g2+0x288]
    sethi %hi(0x17ef000),%g2
    ba report_time
     st %o4,[%g2+0x2e0]
time_stock:
    ba check_time
     sethi %hi(0x17ee800),%g2


/* Keep the stock 400 selector visible to all ordinary clients. These
 * two still AE calls alone get a higher numeric seed. Gain writes are
 * eligible only for that same numeric ISO while the wrapper is live.
 * All entries are leaf tails, keeping the original link and stack. */
.section .staging,"ax"
.align 4
.global c2_high_seed,c2_high_convert,c2_high_write
c2_high_seed:
    ba high_lookup
     clr %o2
c2_high_convert:
    ba high_lookup
     mov 1,%o2
c2_high_write:
    mov 2,%o2
high_lookup:
    sethi %hi(0x17ef8d0),%o3
    ld [%o3+0xd0],%o3
    and %o3,28,%o4
    cmp %o4,8
    bne high_native
     and %o3,-32,%o3
    set 0x17f34a0,%o4
    sub %o3,%o4,%o4
    srl %o4,3,%o4
    cmp %o4,0x7dc
    bgu high_native
     nop
    ldub [%o3+351],%o4
    sub %o4,8,%o4
    cmp %o4,5
    bgu high_native
     sethi %hi(0x17dd800),%o5
    ldub [%o5+0xc9],%o5
    cmp %o5,4
    bne high_native
     sll %o4,2,%o4
    set high_values,%o5
    add %o4,%o5,%o5
    lduh [%o5],%o4
    tst %o2
    bz,a high_return
     mov %o4,%o0
    cmp %o0,%o4
    bne high_native
     sethi %hi(0x17ef000),%o4
    ld [%o4+0x384],%o4
    lduh [%o5+2],%o5
    add %o4,%o5,%o0
    cmp %o2,2
    be stock_gain
     clr %o1
high_return:
    retl
     nop
.section .text,"ax"
.align 4
high_native:
    tst %o2
    bz stock_selector
     cmp %o2,1
    be stock_convert
     nop
    ba stock_gain
     nop
high_values:
    .half 500,55,640,115,800,170,1000,225,1250,280,1600,340
/* Private half-ISO byte FF indicates an extension. The numeric
 * halfword at 17f075c and gain bits retain their original widths. */
.global c2_high_private
c2_high_private:
    cmp %o0,400
    bleu private_next
     srl %o0,1,%o1
    ba private_next
     mov 255,%o1
