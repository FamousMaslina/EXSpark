/* SX745 v745-79, ARM state. No hooks in shared FAT or updater code. */
    .syntax unified
    .arm
    .text
    .balign 4
    .equ raw_flag, 0x01fd71aa
    .equ active, 0x01fc214c
    .equ counter, 0x01fc2a5c
    .equ folder_cluster, 0x01fd15b6
    .equ standalone, 2
    .equ paired, 3

    .macro entry name
    .global \name
    .type \name, %function
\name:
    .endm

    .macro call addr
    ldr ip, =\addr
    mov lr, pc
    bx ip
    .endm

/* Preserve the native 0/1 service selection from 127280. Sample Core once
 * at the actual save point. r9 is live for the original ldrsb at 128884.
 * The old ARM caller only guarantees 4-byte alignment at interior sites. */
    entry raw_gate
    /* A prior JPEG has exclusive use of the shared file services. Keep
     * its reservation until its worker consumes it, even if a subsequent
     * shot has already cleared the service byte at 1272C8. */
    ldr r9, =raw_flag
    ldr r1, =0x01fc2a64
    ldr r1, [r1]
    cmp r1, #0
    beq 1f
    ldrb r1, [r9]
    cmp r1, #1
    movne r1, #0
    strb r1, [r9]
    bx lr
1:
    push {r4, lr}
    mov r4, sp
    bic sp, sp, #7
    bl exs_pair
    cmp r0, #0
    movne r1, #0
    strne r1, [r0]
    bl exs_raw
    mov sp, r4
    pop {r4, lr}
    ldr r9, =raw_flag
    ldrb r1, [r9]
    cmp r1, #1
    bxeq lr
    mov r1, #0
    strb r1, [r9]
    sub r1, r0, #1
    cmp r1, #1
    bxhi lr
    ldr r2, =active
    ldr r1, [r2, #4]
    sub r1, r1, #1
    cmp r1, #2
    bxhi lr
    ldrb r1, [r2, #0x94]
    cmp r1, #0
    bxne lr
    ldr r1, [r2, #0x44]
    cmp r1, #0
    bxeq lr
    /* 3F2D8 clears the depth and cluster. 3EF24 increments the depth
     * on each directory entry. Require DCIM and its child, as selected
     * by E8D3C. On a fresh card first let stock create the folders. */
    ldr r1, =0x01fd3d4e
    ldrb r1, [r1]
    cmp r1, #2
    bxne lr
    ldr r1, =folder_cluster
    ldrh r1, [r1]
    cmp r1, #2
    bxlo lr
    ldr r1, =0x01fd15ae
    ldrh r1, [r1]
    cmp r1, #0
    bxeq lr
    /* Leave four-digit folder rollover to the native JPEG path. */
    ldr r1, =counter
    ldr r1, [r1]
    ldr r2, =9999
    cmp r1, r2
    bxhs lr
    add r0, r0, #1
    strb r0, [r9]
    /* Same sector count and volume bound as 44854..44888. A mounted
     * FAT can report an unsigned underflow on a full synthetic card.
     * Budget two clusters of slack plus 4 MiB for a companion JPEG. */
    push {lr}
    call 0x41730
    pop {lr}
    ldr r1, =0x01fc04cc
    ldr r1, [r1]
    cmp r0, r1
    bhi raw_error
    ldr r1, =0x01fd15ae
    ldrh r1, [r1]
    ldr r2, =(0x599000 / 512)
    add r1, r2, r1, lsl #1
    ldrb r2, [r9]
    cmp r2, #paired
    addeq r1, r1, #8192
    cmp r0, r1
    blo raw_error
    bx lr

raw_error:
    mov r0, #0x55
    call 0xdad7c
    call 0x12d784
    ldr pc, =0x128d94

/* EB1E0 type 0 accepts the same 12-byte name in r1 that its normal
 * E5D1C call generates. Preserve the final space after the FAT suffix. */
    entry raw_open
    ldr ip, =raw_flag
    ldrb ip, [ip]
    cmp ip, #1
    ldreq pc, =0xeb1e0
    push {lr}
    sub sp, sp, #12
    ldr r0, =counter
    ldr r0, [r0]
    add r0, r0, #1
    mov r1, sp
    call 0xe5d1c
    ldr r0, =0x20574152
    str r0, [sp, #8]
    mov r1, sp
    mov r0, #0
    mov r2, #0
    call 0xeb1e0
    add sp, sp, #12
    pop {pc}

/* The next instruction calls E6630. It records non-displayable DCF
 * numbers separately. Never add a fictitious image to the playback list. */
    entry raw_account
    ldr ip, =raw_flag
    ldrb ip, [ip]
    cmp ip, #1
    ldreq pc, =0x125144
    ldr r1, =0x01fd0efc
    ldr r1, [r1]
    cmp r1, #0
    bne raw_error
    cmp ip, #paired
    bxne lr
    push {r4, lr}
    mov r4, sp
    bic sp, sp, #7
    bl exs_pair
    mov sp, r4
    pop {r4, lr}
    cmp r0, #0
    bxeq lr
    ldr r1, =folder_cluster
    ldrh r1, [r1]
    str r1, [r0, #4]
    ldr r1, =counter
    ldr r1, [r1]
    add r1, r1, #1
    str r1, [r0]
    bx lr

/* Skip JPEG preparation and encoding for standalone only. Keep the
 * original settings restoration at 128ADC through 128B68 and exit via
 * 12D708. Never dispatch a JPEG result for an encoder that didn't run. */
    entry raw_encode
    ldr ip, =raw_flag
    ldrb ip, [ip]
    cmp ip, #standalone
    ldreq lr, =0x128adc
    ldr pc, =0x12d6e8

    entry raw_dispatch
    ldr ip, =raw_flag
    ldrb ip, [ip]
    cmp ip, #standalone
    ldreq pc, =0x128d9c
    ldr pc, =0x112da0

/* The still writer can perform a second scan before opening a JPEG.
 * Accept the reserved number only once and in the original directory.
 * If the rescan already saw this RAW, give EB1E0 an explicit name
 * and synchronize the open image's number at 1FC0D9C. Leave the global
 * counter, new-file and existing-file checks alone. */
    entry raw_jpeg
    push {r4, r5, r6, lr}
    mov r4, sp
    bic sp, sp, #7
    bl exs_pair
    mov sp, r4
    cmp r0, #0
    beq 1f
    ldr r5, [r0]
    mov r1, #0
    str r1, [r0]
    cmp r5, #0
    beq 1f
    ldr r1, [r0, #4]
    ldr r2, =folder_cluster
    ldrh r2, [r2]
    cmp r1, r2
    bne 1f
    ldr r6, =counter
    ldr r2, [r6]
    cmp r2, r5
    bne 1f
    sub sp, sp, #12
    mov r0, r5
    mov r1, sp
    call 0xe5d1c
    mov r2, #0
    mov r1, sp
    mov r0, #1
    call 0xeb1e0
    add sp, sp, #12
    ldr r6, =0x01fc0d9c
    str r5, [r6]
    pop {r4, r5, r6, pc}
1:
    mov r2, #0
    mov r1, #0
    mov r0, #1
    pop {r4, r5, r6, lr}
    ldr pc, =0xeb1e0
    .ltorg
