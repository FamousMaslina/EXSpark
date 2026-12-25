# C720UZ USER 1.030. The stock application task is the sole gesture
# writer. Words 16..19 hold persistent RAW, press state (1 waiting,
# 2 held), start count and initial dial position. No shared image RAM.
raw_get:
    ldc state
    ldnl 0
    ret

raw_set:
    stl 1
    ldc 2
    ldl 1
    gtu
    cj .refuse
    ldc state
    ldnl 1
    eqc 0
    cj .refuse
    ldl 1
    ldc state
    stnl 16
    ldl 1
    ldc state
    stnl 0
    ajw -3
    fcall paint
    ajw 3
    ldc 1
    ret
.refuse:
    ldc 0
    ret

# Test live/start-stop flags independently of the 1 MiB reservation.
# Dial 1 is My Mode (logical 19, parameter 86 == 3). Still positions
# 2..6 require 2. This matches both USER 44f64 and the physical trace.
# Reject Movie 0 and Play 7 before any custom action.
# Shutter contacts 12 and 13 released. Head down AND param 50 == 0.
idle_safe:
    ajw -3
    ldc state
    ldnl 1
    eqc 0
    cj .no
    ldc static_base
    ldnl 0x179e
    eqc 1
    cj .no
    ldc static_base
    ldnl 0x179d
    eqc 0
    cj .no
    ldc static_base
    ldnl 2402
    eqc 0
    cj .no
    ldc 6
    ldc static_base
    ldnl 2403
    adc -1
    gtu
    cj .no
    ldc key_matrix
    ldnl 0
    ldc 0x02003000
    and
    eqc 0x02003000
    cj .no
    ldc 86
    ldc static_base
    fcall param_get
    ldc static_base
    ldnl 2403
    eqc 1
    adc 2
    sub
    eqc 0
    cj .no
    ldc 50
    ldc static_base
    fcall param_get
    eqc 0
    j .checked
.no:
    ldc 0
.checked:
    ldl 3
    ajw 3
    jab

# Replace the ldl 9, ldl 8, fcall at 43669. W3 table and W4 event
# stay in the original dispatcher frame. Only consume recognized Core
# navigation. Preserve the stock flash handler (including its setup).
idle_event:
    ldl 3
    eqc idle_table
    cj .pass
    ajw -4
    ldl 8
    stl 3
    ldl 3
    eqc 0x02000103
    cj .release
    fcall idle_safe
    cj .cancel
    ldc state
    ldnl 17
    cj .start
    j .tick
.start:
    ldc timer_count
    ldnl 0
    ldc state
    stnl 18
    ldc static_base
    ldnl 2403
    ldc state
    stnl 19
    ldc 1
    ldc state
    stnl 17
    j .stock
.release:
    ldl 3
    eqc 0x02010103
    cj .buttons
    ldc state
    ldnl 17
    eqc 1
    cj .reset
    fcall still_here
    cj .cancel
    ldc key_matrix
    adc 3
    lbinc
    ldc 32
    and
    cj .reset
    fcall short_press
    cj .late
    ldc 1
    ldc state
    stnl 22
    ldl 3
    ldc 1
    fcall exs_input
    j .reset
.late:
    fcall hold_action
.reset:
    ldc 0
    ldc state
    stnl 17
    j .stock
.buttons:
    ldc 5
    ldl 3
    ldc 0x02000004
    sub
    gtu
    cj .other
    fcall idle_safe
    cj .cancel
    ldc 0
    ldc state
    stnl 17
    ldl 3
    ldc 0
    fcall exs_input
    cj .stock
    ajw 4
    ldc 0
    ret
.other:
    # A head change, another physical key press or shutter start cancels.
    # Stock timers, repeat reports and idle housekeeping are not releases.
    ldl 3
    ldc 0x0202010f
    sub
    cj .cancel
    ldl 3
    ldc 0x04000040
    sub
    cj .cancel
    ldl 3
    ldc 16
    shr
    ldc 0x0200
    sub
    cj .cancel
.tick:
    # Leave Wait_Event fully stock. Use the same elapsed-time decision on
    # ordinary events while down and on release if the queue stayed quiet.
    ldc state
    ldnl 17
    eqc 1
    cj .stock
    ldl 3
    ldc state
    stnl 20
    fcall still_here
    cj .cancel
    fcall short_press
    cj .elapsed
    j .stock
.elapsed:
    ldc key_matrix
    adc 3
    lbinc
    ldc 32
    and
    eqc 0
    cj .stock
    fcall hold_action
    j .stock
.cancel:
    ldl 3
    ldc state
    stnl 21
    ldl 3
    fcall gesture_cancel
.stock:
    ajw 4
.pass:
    ldl 9
    ldl 8
    j idle_dispatch

idle_exit:
    ajw -3
    ldl 7
    fcall gesture_cancel
    ajw 3
    ldl 9
    ldl 8
    j idle_cleanup

gesture_cancel:
    ldc 0
    ldc state
    stnl 17
    ldc 3
    j exs_input

still_here:
    ldc static_base
    ldnl 2403
    ldc state
    ldnl 19
    sub
    cj idle_safe
    ldc 0
    ret

# USER timer service 67930 advances the compare by 300000 counts per
# period. Use unsigned difference across wrap. No timer reprogramming.
short_press:
    ldc hold_ticks
    ldc timer_count
    ldnl 0
    ldc state
    ldnl 18
    sub
    gtu
    ret

hold_action:
    ldc 2
    ldc state
    stnl 22
    ldc 2
    ldc state
    stnl 17
    ldc 0x02000103
    ldc 2
    j exs_input
