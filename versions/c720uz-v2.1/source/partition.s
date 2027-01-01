# Live recording only. state[6] is 0 away, 1 reserved, 2 yielded.
# state[7] increments at each new interval. Never assume a zeroed arena.
# The extension has no writers or critical state in the proposed MiB.
live_frame:
    # A is the reply halfword from 0x8a5f4. No acquisition on error.
    cj .display
    fcall pc_cancel
    ldc 0
    ldc state
    stnl 6
    ldl 17
    lsinc
    ldl 22
    fcall show
    j live_resume
.display:
    ldc 0xc0123480
    ldnl 0
    cj .no_mf
    ldl 17
    lsinc
    fcall mf_frame
.no_mf:
    ldc pc_link
    ldnl 6
    cj .no_pc_frame
    ldl 17
    lsinc
    fcall pc_frame
.no_pc_frame:
    ldl 17
    lsinc
    ldl 22
    fcall show
    ldc state
    ldnl 6
    cj .consider
    j live_resume
.consider:
    ldl 22
    ldnl 0x179e
    eqc 1
    cj live_resume
    ldl 22
    ldnl 0x179d
    cj .check
    j live_resume
.check:
    # Require the known five dynamic preview selectors and no prior
    # third/fourth owners. Re-evaluate only on another good frame.
    ldl 22
    ldnlp 0x10cd
    lsinc
    eqc 0
    cj live_resume
    ldc owner
    adc 17
    lbinc
    cj .bayer
    j live_resume
.bayer:
    ldc owner
    ldnlp 7
    lsinc
    cj .adjust
    j live_resume
.adjust:
    ldc 3
    ldc owner
    adc 5
    lbinc
    gtu
    cj live_resume
    ldc 3
    ldc owner
    adc 10
    lbinc
    gtu
    cj live_resume
    ldc owner
    ldnlp 3
    lbinc
    eqc 5
    cj live_resume
    ldl 22
    ldnl 0x177cd
    eqc 0xc0144800
    cj live_resume
    ldl 22
    ldnl 0x177ce
    eqc 0xc015aac0
    cj live_resume
    ldl 22
    ldnl 0x177cf
    eqc 0xc0170d80
    cj live_resume
    ldl 22
    ldnl 0x177d0
    eqc 0xc0187040
    cj live_resume
    ldl 22
    ldnl 0x177d1
    eqc 0xc019d300
    cj live_resume
    ldc state
    ldnl 7
    adc 1
    ldc state
    stnl 7
    ldc 1
    ldc state
    stnl 6
    j live_resume

live_stop:
    fcall pc_pause
    fcall preview_stop
    ldc 1
    ldl 11
    stnl 0x179d
    ldc 0
    ldc state
    stnl 6
    j stop_resume

live_end:
    fcall pc_pause
    ldc 0
    ldc state
    stnl 6
    ldc 0
    ldl 19
    stnl 0
    ldl 22
    j end_resume

# Instead of manufacturing occupied rows, deny admission before any
# allocator store. Keep stock capacities away from the shooting loop.
bayer:
    ldc state
    ldnl 1
    cj .b_admit
    j b_busy
.b_admit:
    ldc state
    ldnl 6
    eqc 1
    cj .b_stock
    ldl 0
    adc 17
    lbinc
    cj .b_check
    j b_busy
.b_check:
    ldl 0
    adc 15
    lbinc
    cj .b_count
    ldl 0
    adc 16
    lbinc
    cj .b_count
    j b_busy
.b_count:
    ldc 2
    j .b_test
.b_stock:
    ldc 3
.b_test:
    ldl 0
    adc 5
    lbinc
    gt
    j b_continue

adjust:
    ldc state
    ldnl 1
    cj .a_admit
    j a_busy
.a_admit:
    ldc state
    ldnl 6
    eqc 1
    cj .a_stock
    ldl 3
    ldnlp 7
    lsinc
    cj .a_check
    j a_busy
.a_check:
    ldl 3
    adc 26
    lbinc
    cj .a_count
    ldl 3
    adc 27
    lbinc
    cj .a_count
    j a_busy
.a_count:
    ldl 1
    lbinc
    ldc 1
    gt
    j a_continue
.a_stock:
    ldl 1
    lbinc
    ldc 3
    gt
    j a_continue

# Unconditional direct lookups have no error contract. A null result
# makes stock callers unsafe. Relinquish BEFORE returning a conflicting
# pointer and keep the interval revoked until the live loop ends.
resolved:
    ldl 0
    eqc 0
    cj .present
    ldc 0xc0144800
    stl 0
.present:
    ldc state
    ldnl 6
    eqc 1
    cj .return
    ldl 0
    ldc 0xc0744800
    sub
    ldc 0x2bb800
    rev
    gtu
    cj .return
    ldc 2
    ldc state
    stnl 6
    ldl 0
    ldc state
    stnl 8
.return:
    ldl 0
    ldl 2
    ajw 2
    jab

dynamic:
    # Registered aliases must yield too, before they are published.
    ldc state
    ldnl 6
    eqc 1
    cj .dyn
    ldl 8
    ldc 0xc0744800
    sub
    ldc 0x2bb800
    rev
    gtu
    cj .dyn
    ldc 2
    ldc state
    stnl 6
    ldl 8
    ldc state
    stnl 8
.dyn:
    ldc 255
    stl 2
    ldl 6
    ldnlp 1839
    j dyn_continue

# Olympus requests the whole playback work span here. Release rather
# than shrinking its pool. Stock still owns large playback images.
playback:
    ldc 0
    ldc state
    stnl 6
    ldl 4
    ldl 0
    ldnl 1
    gtu
    j play_continue
