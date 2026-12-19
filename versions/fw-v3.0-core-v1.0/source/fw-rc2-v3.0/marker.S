/* Global v973u-75 only. The stock scan starting at 0xd2250 records the
 * cursor just past APP1 and reads successive halfwords at fp-16. Compare
 * only the first six, without issuing any read, seek or close. The branch
 * at 0xd2288 executes the original sethi %l4 in its delay slot. o0/o1/o3
 * are dead across the stock read and overwritten before their next use.
 * The following cmp at 0xd2294 replaces ICC. No window, call or stack. */
    .section .text
    .align 4
    .global c2_marker
    .type c2_marker, #function
c2_marker:
    set 0x17ef8d0, %o0
    ld [%o0], %o1
    btst 1, %o1
    be .Lreturn
     sethi %hi(0x17e1cc4), %o2
    ld [%o2+%lo(0x17e1cc4)], %o3
    sethi %hi(0x17e305c), %o2
    ld [%o2+%lo(0x17e305c)], %o2
    sub %o3, %o2, %o3
    sub %o3, 2, %o3
    cmp %o3, 10
    bgu .Lreject
     btst 1, %o3
    bne .Lreject
     sethi %hi(.Lmarker), %o2
    or %o2, %lo(.Lmarker), %o2
    lduh [%o2+%o3], %o2
    lduh [%fp-16], %o0
    cmp %o2, %o0
    bne .Lreject
     cmp %o3, 10
    bne .Lreturn
     nop
    or %o1, 2, %o1
.Lreject:
    andn %o1, 1, %o1
    sethi %hi(0x17ef8d0), %o0
    st %o1, [%o0+%lo(0x17ef8d0)]
.Lreturn:
    ba scanner_resume
     lduh [%fp-18], %o2
    .size c2_marker, .-c2_marker
    .section .rodata
    .align 2
.Lmarker:
    .byte 0xff,0xef,0,10
    .asciz "EXSLDR1"
