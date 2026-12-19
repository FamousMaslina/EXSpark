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

/* c2_core tail-calls this leaf after restoring the bridge window.
 * Keep the original CALL link, hand the callee the original ABI pair. */
    .section .text
    .align 4
    .global c2_dispatch
    .type c2_dispatch, #function
c2_dispatch:
    mov %o0,%g1
    mov %o1,%o0
    jmp %g1
     mov %o2,%o1
    .size c2_dispatch, .-c2_dispatch
