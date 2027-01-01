# At the final still setup (0x7190a), W67 = real row, W10 = capture
# object. Stock job construction still runs for every ordinary exposure.
# State words: arm, phase, row, job, attempts, last result, live, epoch,
# revoked address, trigger count, fingerprint, saves, refusals, extra
# selector, driver observations and a reserved word. All in USER BSS.
prepare:
    ajw -9
    ldl 76
    ldl 81
    fcall job_setup
    ldc state
    stl 5
    ldl 5
    ldnl 0
    eqc 1
    cj .out
    ldl 14
    eqc 0
    cj .out
    ldl 5
    ldnl 1
    eqc 0
    cj .out
    # A playback-only arm is consumed once. A persistent selection is
    # still subject to the same checks for each new exposure.
    ldl 5
    ldnl 16
    ldl 5
    stnl 0
    fcall paint
    ldl 5
    ldnl 4
    adc 1
    ldl 5
    stnl 4
    ldl 17
    eqc 2
    cj .normal
    j .deny
.normal:
    ldl 76
    ldl 81
    fcall tag
    eqc 0x101
    cj .deny
    ldc owner
    adc 5
    lbinc
    eqc 1
    cj .deny
    ldc owner
    adc 15
    lbinc
    eqc 1
    cj .deny
    ldc owner
    ldnlp 4
    lsinc
    eqc 0
    cj .deny
    ldc owner
    adc 10
    lbinc
    eqc 0
    cj .deny
    ldl 78
    lsinc
    eqc 0
    cj .deny
    ldl 79
    lsinc
    eqc 0
    cj .deny
    ldlp 40
    ldnl 3
    eqc 0x05dc07e0
    cj .deny
    ldlp 40
    ldnl 6
    eqc frame
    cj .deny
    ldlp 40
    ldnlp 5
    lsinc
    eqc 1
    cj .deny
    ldl 76
    ldl 81
    fcall object
    stl 6
    ldl 6
    cj .deny
    # Paired mode requires a normal JPEG job. Never repurpose a TIFF
    # or the alternate recording worker, or silently change its quality.
    ldl 5
    ldnl 25
    cj .reserve
    ldl 6
    ldnlp 1
    lsinc
    cj .jpeg
    j .deny
.jpeg:
    ldl 6
    ldnl 453
    eqc 9
    cj .reserve
    j .deny
.reserve:
    # Reserve actual adjacent storage through Olympus. No fake job.
    ldc 0x100
    stl 3
    ldlp 7
    ldl 81
    fcall allocate
    eqc 0
    cj .deny
    ldlp 7
    lsinc
    eqc 0x102
    cj .rollback
    ldl 76
    ldl 5
    stnl 2
    ldl 6
    ldl 5
    stnl 3
    ldc 0x102
    ldl 5
    stnl 13
    ldc 0
    ldl 5
    stnl 14
    ldc 0
    ldl 5
    stnl 5
    # Retain exact stock quality and JPEG compression for this row.
    ldl 5
    ldnl 25
    ldl 5
    stnl 26
    ldl 6
    ldnlp 35
    lsinc
    ldl 5
    stnl 27
    ldl 6
    adc 146
    lsinc
    ldl 5
    stnl 28
    # Format word zero selects the mode 1 driver stride. Preserve
    # camera setup, exposure, optical offsets and normal shutter flow.
    ldc 0
    ldlp 40
    ssinc
    ldc 2
    ldl 6
    ldnlp 1
    ssinc
    ldc 4
    ldl 6
    ldnlp 35
    ssinc
    ldc 0
    ldl 6
    adc 146
    ssinc
    ldc 1
    ldl 5
    stnl 1
    j .out
.rollback:
    ldlp 7
    lsinc
    ldl 81
    fcall release
.deny:
    ldc 0x1a81
    stl 14
    ldc 0x1a81
    ldl 5
    stnl 5
    ldl 5
    ldnl 12
    adc 1
    ldl 5
    stnl 12
.out:
    ldl 9
    ajw 9
    jab

# Before the synchronous type 7 operation. Others tail-call unmodified.
expose:
    ldc state
    ldnl 1
    eqc 1
    cj .ordinary
    ajw -8
    ldl 15
    stl 9
    ldl 16
    ldnlp 37
    stl 10
    ldc state
    stl 5
    ldl 16
    ldnl 57
    ldl 5
    ldnl 2
    sub
    cj .same
    j .bad
.same:
    ldl 10
    lsinc
    eqc 7
    cj .bad
    ldl 10
    ldnl 7
    ldl 16
    ldnlp 21
    sub
    cj .packet
    j .bad
.packet:
    ldl 10
    ldnl 9
    cj .bad
    ldl 10
    ldnl 9
    lsinc
    eqc 1
    cj .bad
    ldl 10
    ldnl 9
    ldnl 1
    eqc 1
    cj .bad
    ldl 10
    ldnl 7
    stl 6
    ldl 6
    lsinc
    eqc 0
    cj .bad
    ldl 6
    ldnl 6
    eqc frame
    cj .bad
    ldl 6
    ldnl 3
    eqc 0x05dc07e0
    cj .bad
    fcall owned
    cj .bad
    # Write probes only inside the two reserved Bayer slots.
    ldc 0
    fcall rows
    ldc 2
    ldl 5
    stnl 1
    ldl 10
    ldl 9
    fcall bulb_dispatch
    stl 7
    ldl 7
    eqc 0
    cj .failed
    ldl 5
    ldnl 14
    eqc 1
    cj .bad
    ldl 5
    ldnl 1
    eqc 2
    cj .bad
    ldl 6
    ldnl 6
    eqc frame
    cj .bad
    ldl 6
    ldnl 3
    eqc 0x05dc07e0
    cj .bad
    fcall owned
    cj .bad
    ldc 1
    fcall rows
    stl 4
    ldl 4
    cj .bad
    ldl 4
    ldl 5
    stnl 10
    ldc 3
    ldl 5
    stnl 1
    j .exit
.bad:
    ldc 0x3c80
    stl 7
.failed:
    ldl 7
    ldl 5
    stnl 5
    ldc 5
    ldl 5
    stnl 1
.exit:
    ldl 7
    ldl 8
    ajw 8
    jab
.ordinary:
    ldl 8
    ldnlp 37
    ldl 7
    j bulb_dispatch

# Hook immediately after the real line/total register store. W3 holds
# units of 32 bytes per row. Do not synthesize a hardware acknowledgement.
driver:
    ldc state
    ldnl 1
    eqc 2
    cj .resume
    ldl 3
    eqc 126
    cj .resume
    ldl 15
    ldnl 3
    eqc 0x05dc07e0
    cj .resume
    ldl 15
    ldnl 6
    eqc frame
    cj .resume
    ldl 15
    lsinc
    eqc 0
    cj .resume
    ldc state
    ldnl 14
    adc 1
    ldc state
    stnl 14
.resume:
    ldl 14
    ldnl 0x1720c
    j driver_resume

owned:
    ldc owner
    adc 5
    lbinc
    eqc 2
    cj .no
    ldc owner
    adc 15
    lbinc
    eqc 1
    cj .no
    ldc owner
    ldnlp 4
    lsinc
    eqc 1
    cj .no
    ldc owner
    adc 10
    lbinc
    eqc 0
    cj .no
    ldc state
    ldnl 13
    eqc 0x102
    ret
.no:
    ldc 0
    ret

# Probe three positions in every 4032-byte row. Require replacement
# of every probe and compare the same samples again before the writer.
# Explicit local accumulator avoids relying on C across a branch.
rows:
    ajw -6
    stl 0
    ldc frame
    stl 1
    ldc 1500
    stl 2
    ldc 5381
    stl 3
.row:
    ldl 0
    cj .seed
    ldl 1
    ldnl 0
    eqc 0xe59a71c3
    cj .mid
    j .stale
.mid:
    ldl 1
    ldnl 504
    eqc 0xb65dc40e
    cj .last
    j .stale
.last:
    ldl 1
    ldnl 1007
    eqc 0x93f26a5b
    cj .fold
    j .stale
.fold:
    ldl 3
    ldc 33
    mul
    ldl 1
    ldnl 0
    xor
    ldc 33
    mul
    ldl 1
    ldnl 504
    xor
    ldc 33
    mul
    ldl 1
    ldnl 1007
    xor
    stl 3
    j .more
.seed:
    ldc 0xe59a71c3
    ldl 1
    stnl 0
    ldc 0xb65dc40e
    ldl 1
    stnl 504
    ldc 0x93f26a5b
    ldl 1
    stnl 1007
.more:
    ldl 1
    adc 4032
    stl 1
    ldl 2
    adc -1
    stl 2
    ldl 2
    eqc 0
    cj .row
    ldl 3
    ldl 6
    ajw 6
    jab
.stale:
    ldc 0
    ldl 6
    ajw 6
    jab

# The normal recording task reaches this branch only for type 2.
# Never infer a fresh frame from job kind or byte count alone.
write_raw:
    ajw -8
    ldl 12
    stl 4
    ldc state
    stl 5
    ldl 5
    ldnl 1
    eqc 3
    cj .reject
    ldl 4
    ldnl 0
    ldl 5
    ldnl 2
    sub
    cj .row_ok
    j .reject
.row_ok:
    ldl 5
    ldnl 2
    ldl 30
    fcall object
    ldl 5
    ldnl 3
    sub
    cj .job_ok
    j .reject
.job_ok:
    ldl 5
    ldnl 2
    ldl 30
    fcall tag
    eqc 0x101
    cj .reject
    fcall owned
    cj .reject
    ldc 1
    fcall rows
    ldl 5
    ldnl 10
    sub
    cj .fresh
    j .reject
.fresh:
    ldl 5
    ldnl 26
    cj .write
    ldl 14
    cj .write
    j .reject
.write:
    ldc 4
    ldl 5
    stnl 1
    ldc 1
    fcall raw_metadata
    ldc 6048000
    stl 3
    ldl 4
    ldl 30
    fcall writer
    stl 6
    ldc 0
    fcall raw_metadata
    ldl 6
    ldl 5
    stnl 5
    ldl 6
    eqc 0
    cj .sent
    ldl 5
    ldnl 11
    adc 1
    ldl 5
    stnl 11
    ldl 5
    ldnl 26
    cj .sent
    # Only a successful RAW close with the row still held reaches here.
    # Convert in place, then tail-call the real JPEG worker with the
    # same request. It owns the sole release and final media response.
    fcall owned
    cj .reject
    fcall compact
    ldl 5
    ldnl 3
    stl 7
    ldc 0
    ldl 7
    ldnlp 1
    ssinc
    ldl 5
    ldnl 27
    ldl 7
    ldnlp 35
    ssinc
    ldl 5
    ldnl 28
    ldl 7
    adc 146
    ssinc
    ldl 4
    ldl 30
    ajw 8
    j jpeg_worker
.sent:
    ldl 6
    ldl 8
    ajw 8
    jab
.reject:
    ldc state
    ldnl 13
    eqc 0x102
    cj .return_error
    ldc 0x1f22
    ldc state
    stnl 5
    ldc 5
    ldc state
    stnl 1
.return_error:
    # Match the writer epilogue at 0x65fc0 even when no media request
    # was allowed. The worker's status reply alone frees no selectors.
    ldl 4
    ldnl 0
    stl 3
    ldc 0
    stl 4
    ldc 0x040000f0
    ldl 30
    fcall post_event
    ldc 0x1f22
    ldl 8
    ajw 8
    jab

# Both partial and full release paths pass W6 = row, B = original
# selector. Return the extra selector once, including capture failure.
release_row:
    ldl 6
    ldc state
    ldnl 2
    sub
    cj .possible
    j .stock
.possible:
    ldc state
    ldnl 13
    eqc 0x102
    cj .stock
    ldc 0
    ldc state
    stnl 26
    ldc 0
    ldc state
    stnl 13
    ajw -3
    ldc 0x102
    ldl 8
    fcall release
    ajw 3
    ldc 0
    ldc state
    stnl 2
    ldc 0
    ldc state
    stnl 3
    ldc 0
    ldc state
    stnl 1
.stock:
    ldl 3
    lsinc
    ldl 5
    j release

# Only defer the successful paired RAW release. Preserve the A/B
# arguments and the W3/W4 event data on every other path.
raw_complete:
    stl 1
    stl 2
    ldc state
    ldnl 26
    cj .post
    ldc state
    ldnl 1
    eqc 4
    cj .post
    ldl 7
    eqc 0
    cj .post
    ldl 3
    ldc state
    ldnl 2
    sub
    cj .defer
.post:
    ldl 2
    ldl 1
    j post_event
.defer:
    ldc 0
    ret

# Left-aligned LE10 to Bayer8. Map each full sample before overwriting
# earlier input. All 3,024,000 output bytes fit in selector 0x101.
compact:
    ajw -4
    ldc bayer8_lut
    stl 0
    ldc frame
    stl 1
    ldc frame
    stl 2
    ldc 189000
    stl 3
.block:
    ldl 1
adc 0
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 0
sbinc
ldl 1
adc 2
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 1
sbinc
ldl 1
adc 4
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 2
sbinc
ldl 1
adc 6
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 3
sbinc
ldl 1
adc 8
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 4
sbinc
ldl 1
adc 10
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 5
sbinc
ldl 1
adc 12
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 6
sbinc
ldl 1
adc 14
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 7
sbinc
ldl 1
adc 16
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 8
sbinc
ldl 1
adc 18
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 9
sbinc
ldl 1
adc 20
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 10
sbinc
ldl 1
adc 22
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 11
sbinc
ldl 1
adc 24
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 12
sbinc
ldl 1
adc 26
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 13
sbinc
ldl 1
adc 28
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 14
sbinc
ldl 1
adc 30
lsinc
ldc 6
shr
ldl 0
add
lbinc
ldl 2
adc 15
sbinc
    ldl 1
    adc 32
    stl 1
    ldl 2
    adc 16
    stl 2
    ldl 3
    adc -1
    stl 3
    ldl 3
    eqc 0
    cj .block
    ldl 4
    ajw 4
    jab
