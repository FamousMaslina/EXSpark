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
    cmp %o4,0x70c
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
    set 16000,%l6
    clr [%i5+72]
again:
    call c2_core
     mov 24,%o0
    tst %o0
    bz finish
     deccc %l6
    bz finish
     cmp %o0,1
    be read
     ld [%i5+60],%o1
    cmp %o0,2
    bne finish
     nop
    set 0x20174,%l7
    ba transfer
     nop
read:
    set 0x20098,%l7
transfer:
    ld [%i5+64],%o2
    ld [%i5+68],%o3
    dec %o3
    cmp %o3,31
    bgu finish
     inc %o3
    mov %i5,%o0
    call raw_valid
     mov %l7,%o4
    tst %o0
    bz finish
     ld [%i5+60],%o1
    ld [%i5+64],%o2
    ld [%i5+68],%o3
    jmpl %l7,%o7
     mov 1,%o0
    ba again
     st %o0,[%i5+72]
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

/* Sole caller b1e50. The movie branch at b1e28 stays stock. Drop the
 * temporary window BEFORE capture, retaining all original arguments.
 * Substitute only for the default (zero) selector. Neither the Auto path
 * nor another Olympus policy gets a store. g2 is scratch in stock 92818. */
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
    cmp %l1,0x70c
    bgu iso_stock
     nop
    ldub [%l0+344],%l1
    cmp %l1,1
    bne iso_stock
     ldub [%l0+347],%l1
    sub %l1,1,%l2
    cmp %l2,4
    bgu iso_stock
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
     nop
    stb %l1,[%l0+0xc9]
    restore
    call stock_still
     nop
    set 0xb1e50,%o7
    sethi %hi(0x17dd800),%g2
    retl
     clrb [%g2+0xc9]
iso_stock:
    ba stock_still
     restore
