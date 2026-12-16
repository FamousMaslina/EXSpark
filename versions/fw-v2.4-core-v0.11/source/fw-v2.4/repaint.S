/* Leaf tail trampoline. GCC tail-calls this direct symbol with RESTORE in
 * the call delay slot, so the original OSD routine gets its original caller
 * window/stack depth. Only ABI scratch g1 changes; no new window or stack. */
    .section .text
    .align 4
    .global c2_repaint_tail
    .type c2_repaint_tail, #function
c2_repaint_tail:
    sethi %hi(0x6f390), %g1
    jmp %g1 + %lo(0x6f390)
    nop
    .size c2_repaint_tail, .-c2_repaint_tail
