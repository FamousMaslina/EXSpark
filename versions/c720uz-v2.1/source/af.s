# All jumps rejoin at an instruction boundary with the original W.
af_dispatch:
    ldl 6
    fcall af_begin
.search:
    ldl 6
    ldl 5
    fcall af_native
    fcall af_finish
    stl 0
    ldc 0xc0122328
    ldnl 50
    cj af_done
    j .search

# Do not clear an asynchronous cancellation between the two attempts.
af_cancel_init:
    ldc 0xc0122328
    ldnl 50
    cj .clear
    j .keep
.clear:
    ldc 0
    ldl 8
    stnl 0
.keep:
    ldc 0
    stl 6
    j af_alloc

af_midpoint:
    ajw -3
    ldl 6
    fcall af_start
    ajw 3
    ldl 3
    ldnlp 132
    lsxinc
    j af_refs

af_prime:
    ldl 5
    ldnl 0
    fcall af_bounds
    ldc 0
    ldl 5
    ldnl 0
    ldnlp 130
    ssinc
    j af_prime_next

af_metric:
    ajw -7
    stl 8
    ldl 8
    ldnl 32507
    fcall af_sample
    ldl 8
    ldnlp 32507
    j af_compare

af_wait:
    ajw -4
    ldl 7
    stl 3
    fcall lens_wait
    fcall af_wait_result
    ldl 4
    ajw 4
    jab

af_release_done:
    ldl 4
    fcall af_ready
    ldc 0
    stl 3
    ldc af_ready_token
    ldnl 0
    j af_notify

# The stock cancellation branch drains the last native move and frees
# the worker. Never synthesize a shutter release or write its cancel word.
af_budget:
    ldl 8
    ldnl 0
    eqc 1
    eqc 0
    cj af_drain
    ldc 0xc0122580
    ldnl 0
    cj af_step
    j af_drain

af_clock:
    ldc 2
    ldl 5
    stnl 0
    fcall timing_reset
    ldl 4
    eqc 0
    j af_prep

# W3 is unused here until the sender sets the queue parameters.
exp_clock:
    ldc 0
    ldl 20
    fcall timing_exchange
    ldlp 10
    stl 5
    ldc 16
    stl 6
    j exp_send
exp_end:
    ldc 1
    ldl 20
    fcall timing_exchange
    ldlp 14
    lsinc
    ajw 17
    ldl 0
    jab
