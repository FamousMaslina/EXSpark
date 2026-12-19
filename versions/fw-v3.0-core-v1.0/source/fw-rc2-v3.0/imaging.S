/* EXSpark RC2-V3.0 retains the RC3.1 imaging gates. All routing and IC102 address controls are resident.
 * The application map is fixed even before the loader has started. */
.section .text,"ax"
.align 4
.global deny_movie, deny_encoder, deny_selection, c2_panorama
deny_movie:
    retl
     mov -1,%o0
deny_encoder:
    retl
     clr %o0
deny_selection:
    ba selection_end
     mov -1,%i0
c2_panorama:
    ba pano_no
     nop
.section .after,"ax"
.global allowed_drive,c2_drive
allowed_drive:
    cmp %i0,1
    bgu,a drive_apply
     clr %i0
    ba drive_apply
     nop
c2_drive:
    sethi %hi(0x17dd897),%o1
    ldub [%o1+0x97],%o2
    cmp %o2,0
    be,a 1f
     mov 1,%o2
    clr %o2
1:  retl
     stb %o2,[%o1+0x97]

/* Single still slot. Never wrap onto a pending file or follow the
 * alternate index. The prefix builder itself has a fixed base at BC98C. */
.section .extra,"ax"
.macro single name,frame,resume
.global \name
\name:
    save %sp,-\frame,%sp
    sethi %hi(0x17ef800),%o0
    ld [%o0+0xb0],%o1
    sethi %hi(0x17e3400),%o0
    ldub [%o0+0xa0],%o2
    or %o1,%o2,%o1
    sethi %hi(0x17f0000),%o0
    lduh [%o0+0x21c],%o2
    orcc %o1,%o2,%g0
    be \resume
     nop
    ret
     restore %g0,0,%o0
.endm
single gate_capture,128,capture_next
single gate_encoder,432,encoder_next

/* Validate actual byte addresses on every setup AND again before launch.
 * Do not assume a caller checks the setup return. */
.macro encoder name,resume
.global \name
\name:
    save %sp,-96,%sp
    set 0x17dc000,%o1
    sub %i0,%o1,%o2
    set 0x23fec,%o1
    cmp %o2,%o1
    bgu invalid_encoder
     andcc %i0,3,%g0
    bne invalid_encoder
     nop
    ld [%i0+16],%o0
    set 0x130e400,%o1
    cmp %o0,%o1
    bne invalid_encoder
     ld [%i0+8],%o0
    set 0x1780000,%o1
    sub %o0,%o1,%o0
    cmp %o0,0x400
    bgu invalid_encoder
     andcc %o0,0x3ff,%g0
    bne invalid_encoder
     nop
    ba \resume
     nop
.endm
encoder gate_dma,dma_next
encoder gate_launch,launch_next
invalid_encoder:
    ret
     restore %g0,0,%o0

/* Use only the fixed main bank. The thumbnail can select either
 * of the two audited KiB indices, both above the permanent region. */
.section .extra,"ax"
.global program_main,program_thumb,band_limit
program_main:
    mov 0xc39,%o3
    ba main_next
     st %o3,[%l4+0x394]
program_thumb:
    and %o4,1,%o4
    set 0x1c00,%o2
    or %o2,0x200,%o2
    or %o4,%o2,%o4
    ba thumb_next
     st %o4,[%l4+0x394]

/* Do not submit a further band after timeout or a high byte count.
 * First band starts a new pass. The mid-pass meaning of A0802C and
 * the maximum in-flight volume still need measurements on IC102. */
band_limit:
    sethi %hi(0x17f0000),%l4
    ld [%l4+0x370],%o5
    tst %o5
    bne band_error
     tst %g4
    be band_next
     nop
    sethi %hi(0xa08000),%o5
    ld [%o5+0x2c],%o5
    and %o5,255,%o5
    cmp %o5,0x28
    blu band_next
     nop
band_error:
    mov 1,%o5
    st %o5,[%l4+0x370]
    ba band_ack
     nop

/* C0C08 serves ordinary file-backed pictures and the strip reader.
 * In mode 0 a partial final read of 1..512 can be extended by 96 KiB
 * because C0C90 adds 128 KiB after subtracting one 32 KiB chunk. */
.global gate_read
gate_read:
    save %sp,-96,%sp
    set 0x1000000,%o0
    cmp %i0,%o0
    blu read_no
     sethi %hi(0x16b2000),%o0
    cmp %i0,%o0
    bgeu read_no
     sub %o0,%i0,%o0
    tst %i1
    be read_no
     cmp %i1,%o0
    bgu read_no
     tst %i2
    bne read_next
     sethi %hi(0x8000),%o1
    cmp %i1,%o1
    bleu read_next
     sub %o1,1,%o1
    and %i1,%o1,%o1
    sub %o1,1,%o1
    cmp %o1,511
    bgu read_next
     sub %o0,%i1,%o0
    set 0x18000,%o1
    cmp %o0,%o1
    bgeu read_next
     nop
read_no:
    ret
     restore %g0,1,%o0

/* Check the supplied KiB index BEFORE shifting, then remaining bytes
 * by subtraction. A sector-aligned ceiling also bounds halfword rounding.
 * No indirect loads or reads of the MMIO destination are needed. */
.macro bounds index,length,bad
    set 0x1ac8,%l4
    cmp \index,%l4
    bgeu \bad
     sub %l4,\index,%l4
    sll %l4,10,%l4
    tst \length
    be \bad
     cmp \length,%l4
    bgu \bad
     nop
.endm

.section .decode,"ax"
/* Two index-cache file reads occur before the hardware submission. */
.macro index_file name,next,close
.global \name
\name:
    bounds %i1,%l0,\close
    ba \next
     mov %l0,%o1
.endm
index_file gate_small,index_small,index_small_close
index_file gate_full,index_full,index_full_close

.macro decode name,index,length,next,fail
.global \name
\name:
    bounds \index,\length,\fail
    sethi %hi(0xa00400),%l4
    ba \next
     st \index,[%l4+0x394]
.endm
decode decoder_main,%l7,%l0,play_next,reject_decode
decode decoder_cache,%i1,%l2,cache_next,reject_decode
decode decoder_index,%i1,%l0,index_next,reject_decode
decode decoder_other,%i3,%i1,other_next,reject_decode
/* C4508 uses constant index 0xc73 with an unsigned 16-bit count.
 * Include the extra halfword issued for even lengths too. */
.global decoder_small
decoder_small:
    cmp %l7,0xc73
    bne reject_decode
     srl %l6,16,%l4
    tst %l4
    bne reject_decode
     tst %l6
    be reject_decode
     sethi %hi(0xa00400),%l4
    ba small_next
     st %l7,[%l4+0x394]

reject_decode:
    ret
     restore %g0,-1,%o0

.section .extra,"ax"
/* Before publication require the actual JPEG and its charged size.
 * The stock rule charges one more KiB at exact multiples. */
.global gate_publish
gate_publish:
    save %sp,-96,%sp
    tst %i0
    bne bad_span
     sethi %hi(0x17f0000),%o0
    ld [%o0+0x200],%o1
    ld [%o0+0x208],%o2
    set 0x130c800,%o3
    cmp %o2,%o3
    blu bad_span
     sethi %hi(0x16b2000),%o3
    cmp %o2,%o3
    bgeu bad_span
     sub %o3,%o2,%o3
    tst %o1
    be bad_span
     cmp %o1,%o3
    bgeu bad_span
     srl %o1,10,%o1
    inc %o1
    srl %o3,10,%o3
    cmp %o1,%o3
    bgu bad_span
     sethi %hi(0x17ef8d0),%o0
    /* Count a bounded still reaching publication. No callback, file I/O
     * or workspace access on the encoder stack. READY is loader-owned. */
    ld [%o0+0xd0],%o0
    and %o0,28,%o1
    cmp %o1,8
    bne publish_next
     andn %o0,31,%o0
    set 0x17f34a0,%o1
    sub %o0,%o1,%o1
    set (0x7800-1016-13600),%o2
    cmp %o1,%o2
    bgu publish_next
     nop
    ld [%o0+268],%o1
    inc %o1
    ba publish_next
     st %o1,[%o0+268]
bad_span:
    ret
     restore %g0,0,%o0

/* Check both sides of the JPEG assembler's copy. Arithmetic cannot
 * wrap onto either the partition or an alias above populated RAM. */
.macro copy_range ptr
    set 0x16b2000,%o0
    cmp \ptr,%o0
    blu 1f
     nop
    set 0x1738000,%o0
    cmp \ptr,%o0
    blu bad_span
     sethi %hi(0x1800000),%o0
    cmp \ptr,%o0
    bgeu bad_span
     nop
1:  sub %o0,\ptr,%o0
    cmp %i2,%o0
    bgu bad_span
     nop
.endm
.global gate_copy
gate_copy:
    save %sp,-96,%sp
    copy_range %i0
    copy_range %i1
    ba copy_next
     nop

/* Includes the continuation of an already-open save. An invalid extent
 * cannot submit a single file fragment or advance the pending descriptor. */
.global gate_save
gate_save:
    sethi %hi(0x17ef800),%g2
    ld [%g2+0x330],%o3
    ld [%g2+0x334],%o4
    set 0x130c800,%l4
    cmp %o3,%l4
    blu bad_span
     sethi %hi(0x16b2000),%l4
    cmp %o3,%l4
    bgeu bad_span
     sub %l4,%o3,%l4
    tst %o4
    be bad_span
     cmp %o4,%l4
    bgu bad_span
     nop
    ba save_next
     nop

.section .banks,"ax"
/* Bound the independently computed display bank operands as well as
 * the JPEG input indices. All ten sites displace SET FIRST, not a branch
 * delay slot. Original store resumes only after checking the operand. */
.macro display at,value
.global bank_\at
bank_\at:
    set 0x180000,%l4
    cmp \value,%l4
    bgu reject_decode
     sethi %hi(0xa00800),%l4
    ba store_\at
     nop
.endm
display c0aa8,%o3
display c0ac4,%o2
display c1a18,%o1
display c1cf8,%o3
display c3468,%o4
display c3484,%o3
display c3ef0,%o5
display c3f0c,%o4
display c4890,%o2
display c6e7c,%o2
