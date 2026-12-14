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
