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
    ldc 0xc0123480
    ldnl 0
    cj .flash
    ldl 3
    fcall mf_key
    cj .flash
    fcall drop_pending
    ajw 4
    ldc 0
    ret
.flash:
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
    fcall check_pending
    ldc state
    ldnl 24
    cj .begin
    j .reset
.begin:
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
    fcall drop_pending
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
    fcall check_pending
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
    ldc state
    ldnl 24
    cj .ordinary
    ldl 13
    ldl 12
    fcall native_ok
    stl 3
    ldc 0
    ldc state
    stnl 24
    ldl 3
    ldl 4
    ajw 4
    jab
.ordinary:
    ajw 4
.pass:
    ldl 9
    ldl 8
    j idle_dispatch

idle_exit:
    ajw -3
    fcall mf_exit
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
    ajw -3
    ldc 0x02000103
    ldc 2
    fcall exs_input
    eqc 2
    cj .done
    j .defer
.done:
    ldc 2
    ldc state
    stnl 17
.defer:
    ldl 3
    ajw 3
    jab

# M.waiting and M.second live in the padding before the sector request.
drop_pending:
    ldc 0
    ldc 0xc0122328
    stnl 25
    ldc 0
    ldc 0xc0122328
    stnl 27
    ret

check_pending:
    ldc 0xc0122328
    ldnl 25
    cj .end
    ajw -3
    fcall still_here
    cj .drop
    ldl 6
    eqc 0x02000103
    fcall pending_tap
    j .back
.drop:
    fcall drop_pending
.back:
    ldl 3
    ajw 3
    jab
.end:
    ret

# Native app 71 has set up the top menu. Use its normal UP shortcut
# branch once with ID 10, leaving the user's four Olympus slots intact.
iso_entry:
    ldl 6
    eqc 0
    cj menu_event
    ldc state
    ldnl 24
    cj .wait
    ldc 0
    ldc state
    stnl 24
    ldc 0x02000005
    stl 6
    ldl 6
    ldl 12
    stnl 0
    ldl 18
    stl 3
    ldc 10
    stl 4
    j shortcut_entry
.wait:
    ldl 16
    j menu_wait
