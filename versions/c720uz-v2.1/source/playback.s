# Full JPEG playback only, 0x40063D68. The stock header and card reads
# have succeeded. W7 = file bytes, W6 = read descriptor. Check before
# the decoder can reuse the storage. Commit the arm only after success.
decode_full:
    ajw -9
    stl 10
    stl 11
    ldc 0
    stl 5
    ldl 16
    eqc 634744
    cj .decode
    ldl 15
    ldnl 2
    eqc 1240
    cj .decode
    ldl 15
    ldnl 3
    stl 6
    ldl 6
    ldc 0xc0144800
    sub
    ldc 13376904
    rev
    gtu
    cj .decode
    ldl 6
    ldc 3
    and
    cj .aligned
    j .decode
.aligned:
    ldl 6
    ldnl 0
    eqc 0xe1ffd8ff
    cj .decode
    ldl 6
    ldnl 1
    eqc 0x78456a35
    cj .decode
    ldl 6
    ldnl 2
    eqc 0x6669
    cj .decode
    ldc 0
    stl 7
.match:
    ldl 7
    ldl 6
    wsub
    ldnl 3408
    ldl 7
    ldc marker
    wsub
    ldnl 0
    sub
    cj .next
    j .decode
.next:
    ldl 7
    adc 1
    stl 7
    ldl 7
    eqc 4
    cj .match
    ldc 1
    stl 5
.decode:
    ldl 12
    stl 3
    ldl 13
    stl 4
    ldl 11
    ldl 10
    fcall service
    stl 8
    ldl 8
    eqc 0
    cj .exit
    ldl 5
    cj .exit
    ldc state
    ldnl 1
    eqc 0
    cj .exit
    ldc state
    ldnl 9
    adc 1
    ldc state
    stnl 9
    ldc 1
    ldc state
    stnl 0
    fcall paint
.exit:
    ldl 8
    ldl 9
    ajw 9
    jab

# Refresh after UI changes, before the next event wait. Preserve the
# original LDPI target and workspace. Do not write during the USB task.
wait_event:
    stl 1
    ajw -20
    ldc 0x40026c5c
    stl 7
    ldc state
    ldnl 0
    ldc state
    ldnl 29
    or
    cj .no_paint
    fcall paint
.no_paint:
    # Only rec_idle's application wait owns the menu. Nested waiters,
    # playback and USB never repaint this panel. W20 is the original link.
    ldl 20
    eqc 0x40043661
    cj .resume
    ldc 0xc0122328
    ldnl 1
    cj .resume
    fcall still_here
    fcall exs_redraw
.resume:
    j wait_resume

paint:
    ajw -4
    ldc 0xc0fec500
    fcall plane
    ldc 0xc0ff6280
    fcall plane
    ldl 4
    ajw 4
    jab

# x=104 y=132. Draw only on a blank rectangle. On disarm remove
# only an intact badge, never erase a subsequent Olympus message.
plane:
    ajw -8
    adc 21172
    stl 1
    ldc state
    ldnl 0
    stl 2
    ldc 0
    stl 0
.restart:
    ldc 0
    stl 3
.pass:
    ldl 1
    stl 4
    ldl 0
    cj .regular
    ldc bulb_bitmap
    j .bitmap
.regular:
    ldc state
    ldnl 25
    cj .raw
    ldc pair_bitmap
    j .bitmap
.raw:
    ldc bitmap
.bitmap:
    stl 5
    ldc 18
    stl 6
.line:
    ldc 14
    stl 7
.word:
    ldl 3
    cj .compare
    ldl 2
    cj .erase
    ldl 5
    ldnl 0
    j .store
.erase:
    ldc 0
.store:
    ldl 4
    stnl 0
    j .advance
.compare:
    ldl 2
    cj .old
    ldl 4
    ldnl 0
    cj .advance
    j .done
.old:
    ldl 4
    ldnl 0
    ldl 5
    ldnl 0
    sub
    cj .advance
    j .done
.advance:
    ldl 5
    adc 4
    stl 5
    ldl 4
    adc 4
    stl 4
    ldl 7
    adc -1
    stl 7
    ldl 7
    eqc 0
    cj .word
    ldl 4
    adc 104
    stl 4
    # Each stored scanline produces two identical display rows.
    ldl 6
    ldc 1
    and
    cj .repeat_row
    j .next_row
.repeat_row:
    ldl 5
    adc -56
    stl 5
.next_row:
    ldl 6
    adc -1
    stl 6
    ldl 6
    eqc 0
    cj .line
    ldl 3
    cj .commit
    j .done
.commit:
    ldc 1
    stl 3
    j .pass
.done:
    ldl 0
    cj .bulb
    ldl 8
    ajw 8
    jab

.bulb:
    ldc 1
    stl 0
    ldl 1
    adc -64
    stl 1
    ldc state
    ldnl 29
    stl 2
    j .restart
