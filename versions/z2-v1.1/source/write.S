.syntax unified
.arm
.text
.global raw_write_hook
.type raw_write_hook,%function
raw_write_hook:
    push {r4,lr}
    mov r4,sp
    bic sp,sp,#7
    bl raw_write
    mov sp,r4
    pop {r4,pc}

/* Preserve the native event release before painting. */
.global live_tick
.type live_tick,%function
live_tick:
    push {r4,r5,r6,lr}
    mov r4,sp
    bic sp,sp,#7
    ldr ip,=0x15bd0
    mov lr,pc
    bx ip
    mov r5,r0
    bl live_overlay
    mov r0,r5
    mov sp,r4
    pop {r4,r5,r6,pc}
