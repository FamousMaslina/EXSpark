# Redirect only a private, double-tagged value packet. Other messages
# resume the native dispatch at the original stack depth.
mf_receive:
    ldl 12
    eqc 0x4d464331
    cj .stock
    ldl 10
    eqc 0x4d464331
    cj .stock
    ldl 13
    ldl 11
    fcall mf_worker
    j lens_loop
.stock:
    ldl 12
    stl 3
    ldc 4
    ldl 3
    gt
    j lens_resume

# Preserve the third (W3) wait argument and native return value.
mf_wait:
    ajw -5
    ldl 8
    stl 3
    fcall lens_wait
    stl 4
    ldl 4
    fcall mf_waited
    ldl 4
    ldl 5
    ajw 5
    jab

mf_choose:
    ldl 7
    stl 3
    ldc 3
    ldl 5
    fcall mf_release
    j release_continue

mf_crop:
    fcall mf_scale
    stl 3
    ldl 3
    eqc 100
    eqc 0
    j crop_resume

# Original ldl 5, ldnl 1408, eqc 15. Only a matched PRESET can use
# the manual predicate. The following stock CJ and vetoes stay in place.
mf_ready:
    ldc 0xc0123480
    ldnl 23
    cj .ordinary
    ajw -3
    ldl 8
    fcall mf_can_capture
    ajw 3
    j check_continue
.ordinary:
    ldl 5
    ldnl 1408
    eqc 15
    j check_continue
