/* Leaf wrapper, standard SPARC ABI; no additional register window.
 * Own 96-byte stack frame, link at +92 beyond six ABI argument spill slots.
 * Preserve o0/o1/o2 on entry and stock o0 result. Only g1/o3/o4/o5 scratch.
 */
    .section .text
    .align 4
    .global c2_playback_open
    .type c2_playback_open, #function
c2_playback_open:
    sub %sp, 96, %sp
    st %o7, [%sp+92]
    set 0x017ef8d0, %g1
    ld [%g1], %o3
    andn %o3, 3, %o3
    st %o3, [%g1]
    andcc %o3, 4, %g0
    bne 1f
    nop
    cmp %o0, 0x24
    bne 1f
    nop
    set 0x017dd82c, %o4
    ld [%o4], %o5
    tst %o5
    be 1f
    nop
    set 0x017dd7cc, %o4
    ld [%o4], %o5
    tst %o5
    be 1f
    nop
    set 0x017dd97c, %o4
    ld [%o4], %o5
    cmp %o5, 1
    bne 1f
    nop
    or %o3, 1, %o3
    st %o3, [%g1]
1:
    call 0x00047cf4
    nop
    set 0x017ef8d0, %g1
    ld [%g1], %o3
    andn %o3, 1, %o3
    tst %o0
    bne 2f
    nop
    andn %o3, 2, %o3
2:
    st %o3, [%g1]
    ld [%sp+92], %o7
    retl
    add %sp, 96, %sp
    .size c2_playback_open, .-c2_playback_open
