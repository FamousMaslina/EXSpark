# The native inputs span W[3..4]. Keep the caller's frame for the
# original lookup, then tail-call the bounded selection helper.
sv_capture:
    ajw -5
    ldc 0
    stl 3
    ldc 0
    stl 4
    ldc 0x810a
    ldc static_base
    fcall tag_value
    ajw 5
    j reported_sv

sv_tag:
    ajw -5
    ldl 8
    stl 3
    ldl 9
    stl 4
    ldc 0x810a
    ldc static_base
    fcall tag_value
    ajw 5
    j image_sv

sv_live:
    ajw -4
    ldc 10
    ldc static_base
    fcall param_get
    ajw 4
    j reported_sv

# Both the numeric Exif producer and live decimal formatter meet here.
iso_number:
    ajw -3
    stl 4
    stl 5
.high:
    ldl 5
    xsword
    eqc 2262
    cj .native_number
    ldc image_index
    ldnl 0
    eqc 14
    cj .native_number
    ldc 1800
    ldl 3
    ajw 3
    jab
.native_number:
    ldl 5
    j number_resume

# The original playback temporary W[10] is only four bytes. Format the
# four digits directly after ISO in the 12-byte W[11..13] buffer.
play_iso:
    ldl 7
    eqc 1000
    cj .second
    j .wide
.second:
    ldl 7
    eqc 1250
    cj .third
    j .wide
.third:
    ldl 7
    eqc 1600
    cj .fourth
    j .wide
.fourth:
    ldl 7
    eqc 1800
    cj .stock
.wide:
    j play_coords
.stock:
    ldc 999
    ldl 7
    gtu
    j play_check
play_digits:
    ldl 7
    stl 3
    ldc 3
    stl 4
    ldc 0
    stl 5
    ldc 999
    ldl 7
    gtu
    cj .four
    j play_three
.four:
    ldc 0x004f5349
    stl 11
    ldc 4
    stl 4
    ldlp 11
    adc 3
    ldl 15
    fcall format_digits
    j play_draw

jpeg_start:
    ldc 14336
    sub
    stl 28
    ldlp 12
    ldl 6
    fcall image_jpeg
    j jpeg_resume

# The live path passes zero for every value outside the four stock choices.
# Replay that fallback unless the EXSGUI still override is active.
live_extra:
    ldc image_index
    ldnl 0
    cj .check_auto
    j .still
.check_auto:
    ldc auto_switch
    ldnl 0
    cj .zero
.still:
    ldc 6
    ldc static_base
    ldnl 2403
    adc -1
    gtu
    cj .zero
    ldl 3
    xsword
    ldl 15
    j format_sv
.zero:
    ldc 0
    ldl 15
    j format_sv

olympus_solve:
    ajw -3
    stl 4
    stl 5
    ldl 5
    j solve_resume
flash_bound:
    ajw -3
    ldl 8
    ldl 11
    fcall auto_reference
    ajw 3
    stl 5
    ldl 8
    ldnlp 3
    lbinc
    ldl 7
    j flash_resume
shake_reference:
    ajw -3
    ldl 7
    ldl 12
    fcall auto_reference
    ajw 3
    stl 4
    ldl 9
    ldnlp 3
    lbinc
    ldl 8
    j shake_resume
