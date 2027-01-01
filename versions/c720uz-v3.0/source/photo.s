# Only the normal still dispatch at 71e18 (including the RAW wrapper)
# gets the sentinel. Restore the original metered Tv on all returns.
bulb_dispatch:
    # CJ taken preserves A=0 on C1. Spill the original A/B arguments
    # before the test and reload both even with BULB disabled.
    stl 1
    stl 2
    ldc 0
    ldc state
    stnl 30
    ldc state
    ldnl 29
    cj .pass
    ldl 2
    lsinc
    eqc 7
    cj .pass
    ldl 2
    ldnl 9
    cj .pass
    ldl 2
    ldnl 9
    ldnl 0
    eqc 1
    cj .pass
    ldl 2
    ldnl 9
    ldnl 1
    eqc 1
    cj .pass
    ldl 2
    ldnl 1
    cj .pass
    ldl 2
    ldnl 1
    lsinc
    eqc 1
    cj .manual
    j .mode_ok
.manual:
    # USER 72908 emits selector 0 only for exposure mode 3.
    # Check that exact combination before allowing manual BULB.
    ldl 2
    ldnl 1
    lsinc
    eqc 0
    cj .pass
    ajw -5
    ldc 0
    stl 3
    ldc 0
    stl 4
    ldc 49169
    ldl 6
    fcall tag_value
    ajw 5
    ldc 255
    and
    eqc 3
    cj .pass
.mode_ok:
    ldc 6
    ldc static_base
    ldnl 2403
    adc -1
    gtu
    cj .pass
    # Active-low two-stage shutter, flash head closed.
    ldc key_matrix
    ldnl 0
    ldc 0x02003000
    and
    eqc 0x02000000
    cj .pass
    ajw -6
    ldl 8
    ldnl 1
    adc 2
    stl 3
    ldl 3
    lsinc
    stl 4
    ldc timer_count
    ldnl 0
    ldc state
    stnl 30
    ldc 800
    ldc state
    stnl 31
    ldc 0x8000
    ldl 3
    ssinc
    ldl 8
    ldl 7
    fcall dispatch
    stl 5
    ldl 4
    ldl 3
    ssinc
    ldc timer_count
    ldnl 0
    ldc state
    ldnl 30
    sub
    ldc state
    stnl 30
    ldc 0
    ldc state
    stnl 31
    ldl 5
    ldl 6
    ajw 6
    jab
.pass:
    ldl 2
    ldl 1
    j dispatch

# At the start of the stock counter update, request a normal stop on
# release, head movement, elapsed timer or tick budget. No calls or
# waits in this routine. Olympus consumes the flag and drains the queue.
bulb_tick:
    ldl 5
    ldnl 94138
    eqc 65535
    cj .resume
    ldl 5
    ldnl 94139
    ldc 1
    gtu
    cj .resume
    ldc state
    ldnl 31
    cj .resume
    ldc state
    ldnl 31
    adc -1
    ldc state
    stnl 31
    ldc state
    ldnl 31
    cj .stop
    ldc bulb_limit
    ldc timer_count
    ldnl 0
    ldc state
    ldnl 30
    sub
    gtu
    cj .stop
    ldc key_matrix
    ldnl 0
    ldc 0x02003000
    and
    eqc 0x02000000
    cj .stop
    j .resume
.stop:
    ldc 1
    ldl 5
    stnl 94136
.resume:
    ldl 5
    ldnl 94136
    j count_resume

# A type-19 result has arrived. Keep the original callback and record a
# serial only after the stock stores, independent of display refreshes.
wb_notify:
    ajw -3
    ldl 8
    ldl 7
    fcall wb_result
    ldc 0xc0122328
    ldnl 29
    adc 1
    ldc 0xc0122328
    stnl 29
    ldl 3
    ajw 3
    jab

# Before the live matrix lookup. W4 was reused for parameter calls. Reload the
# gain pointer from W23+36 and keep W8 as the matrix index. Never modify a shared calibration record.
wb_preview:
    ldl 23
    ldnl 9
    eqc 0xc00c8f3c
    cj .original
    ldl 6
    eqc 0xc00c8f4c
    cj .original
    ldc 7
    ldl 8
    gtu
    cj .original
    ldc 6
    ldc static_base
    ldnl 2403
    adc -1
    gtu
    cj .original
    ajw -4
    ldl 12
    ldl 27
    ldnl 9
    fcall exs_preview
    stl 12
    ajw 4
.original:
    ldc 0
    stl 5
    ldl 8
    ldl 22
    j preview_resume

# W22 is the temporary 28-byte packet in 5590C. Preserve the native
# gain adjustment, matrix construction and copy into this capture.
wb_still:
    stl 1
    stl 2
    ajw -3
    ldl 5
    fcall exs_still
    ajw 3
    ldl 2
    ldl 1
    j matrix
