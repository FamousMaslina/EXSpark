/* Foreground read continuation, with no SAVE and no live core frames.
 * Offsets 44/48/52/56 are file_lba[0..3] in the unchanged loader layout.
 * The stock call may clobber all scratch globals: reload STATE afterward. */
    .section .text
    .align 4
    .global c2_sector_tail
    .type c2_sector_tail, #function
c2_sector_tail:
    st %o7, [%o0+56]
    ld [%o0+44], %o1
    ld [%o0+48], %o2
    mov 1, %o3
    sethi %hi(0x20098), %g1
    jmpl %g1+%lo(0x20098), %o7
    mov 1, %o0
    sethi %hi(0x17ef8d0), %g1
    ld [%g1+%lo(0x17ef8d0)], %g1
    and %g1, -32, %g1
    cmp %o0, 1
    be 1f
    mov 2, %o2
    mov 3, %o2
1:
    st %o2, [%g1+52]
    ld [%g1+56], %o7
    retl
    nop
    .size c2_sector_tail, .-c2_sector_tail
