/* The native compiler uses four-byte stacks. Align all C call boundaries.
 * No use of Thumb, VFP or the native compiler's reversed divide ABI. */
.syntax unified
.arm
.text
.macro fn name
.global \name
.type \name,%function
\name:
.endm
.macro enter
    push {r4,lr}
    mov r4,sp
    bic sp,sp,#7
.endm
.macro leave
    mov sp,r4
    pop {r4,lr}
.endm
.macro adapter name,func
    fn \name
    enter
    bl \func
    leave
    bx lr
.endm
adapter rtc_hook,date_check
fn play_date
    enter
    bl skip_date
    cmp r0,#0
    leave
    mov r1,#11
    ldrne r2,=0x1fd7207
    movne r3,#0
    strbne r3,[r2]
    ldrne pc,=0x16f0e0
    bx lr
adapter fixed_hook,fixed_gain
adapter tag_hook,tag_iso
adapter max_hook,upper
adapter max2_hook,upper2
adapter max_a_hook,upper_a
adapter frame_hook,frame
adapter key_choice_hook,key_choice
adapter key_set_hook,key_set

/* Restrict the virtual sixth choice to the Key func. submenu. The original
 * address is still used by stock settings and other descriptor consumers. */
.macro key_descriptor name,reg
    fn \name
    push {r4,lr}
    mov r4,sp
    bic sp,sp,#7
    bl key_table
    cmp r0,#0
    movne \reg,r0
    bl key_choice
    mov sp,r4
    pop {r4,pc}
.endm
key_descriptor key_list,r6
key_descriptor key_label,r5
/* F73EC has glyph tables for 1..5 rows. Render the six rows through two
 * overlapping five-row windows, using only the two outside cap glyphs. */
fn key_border
    ldr ip,[r0,#8]
    cmp ip,#6
    bne 1f
    cmp r2,#4
    ldrlo r0,=0x1c2cf8
    ldrhs r0,=lower_five
    subhs r2,r2,#1
1:
    ldr pc,=0xf73ec
lower_five:
    .word 0x72,0x43,5,14,0x1fd99f0
fn key_count
    enter
    push {r0,r2}
    bl key_table
    cmp r0,#0
    moveq r1,#4
    movne r1,#5
    pop {r0,r2}
    leave
    bx lr
adapter meter_hook,monitor

.macro event name,group,original
    fn \name
    enter
    push {r0,r1,r2,r3}
    orr r0,r0,#\group
    bl key
    cmp r0,#0
    pop {r0,r1,r2,r3}
    leave
    bxne lr
    ldr pc,=\original
.endm
event keys,0xe0,0x16cd34
event flash_key,0xc0,0x16bd74
event vertical,0x70,0x16daf0
fn refresh
    enter
    bl display
    leave
    ldr pc,=0x11a20c

fn selector
    enter
    push {r0,r2,r3,ip}
    mov r0,r1
    bl select_ae
    str r0,[r8,#0x23c]
    mov r1,r0
    pop {r0,r2,r3,ip}
    leave
    bx lr

/* Adjust before native aperture / shutter conversion. */
fn auto_p
    push {r6,lr}
    mov r6,sp
    bic sp,sp,#7
    mov r0,r4
    mov r1,r5
    bl adjust
    mov r4,r0
    mov r5,r1
    mov r0,r5
    mov sp,r6
    pop {r6,pc}
fn auto_a
    push {r7,lr}
    mov r7,sp
    bic sp,sp,#7
    mov r0,r6
    mov r1,r4
    bl adjust
    mov r6,r0
    mov r4,r1
    mov sp,r7
    pop {r7,lr}
    ldr pc,=0x94560
fn auto_s
    enter
    mov r7,r1
    mov r0,fp
    mov r1,sl
    bl adjust
    mov fp,r0
    mov sl,r1
    leave
    bx lr
fn auto_return
    mov r0,r4
    enter
    bl bounded
    leave
    bx lr

/* 125368 keeps queue pointers, lengths and occupied flags in three arrays.
 * Keep r2 and r3 intact across all four replacements. */
.macro ceiling name,normal,limited,reg
    fn \name
    enter
    push {r0-r3}
    bl lease
    cmp r0,#0
    pop {r0-r3}
    leave
    ldreq \reg,=\normal
    ldrne \reg,=\limited
    bx lr
.endm
ceiling still_end,0x117e3800,0x116e3800,r1
ceiling still_size,0x141dc00,0x131dc00,r1
ceiling stream_end,0x11c70800,0x116e3800,r1
ceiling stream_size,0x17e2000,0x1246000,r0
.ltorg
