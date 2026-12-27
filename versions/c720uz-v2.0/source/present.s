# Display_TFT submission at 40037a8d. Preserve the link and all parameters
# including W3 (overlay enable), W4 (image), W5 (overlay) and W6 (mode).
# The stock callee owns W1/W2. No waits, MMIO or selector changes. Only an AF signature triggers a bounded local call.
present:
    stl 1
    stl 2
    ldc 0xc0122328
    ldnl 1
    cj .mf
    ldl 1
    eqc static_base
    cj .stock
    ldl 3
    eqc 1
    cj .stock
    ldc 0xc0124228
    ldnl 0
    eqc 0
    cj .stock
    ldc 0xc0122328
    ldnl 0
    eqc 1
    cj .stock
    ldc state
    ldnl 1
    eqc 0
    cj .stock
    ldc static_base
    ldnl 0x179e
    eqc 1
    cj .stock
    ldc static_base
    ldnl 0x179d
    eqc 0
    cj .stock
    ldc static_base
    ldnl 2402
    eqc 0
    cj .stock
    ldc static_base
    ldnl 2403
    ldc state
    ldnl 19
    sub
    eqc 0
    cj .stock
    ldc key_matrix
    ldnl 0
    ldc 0x02003000
    and
    eqc 0x02003000
    cj .stock
    ldl 5
    eqc 0x501
    cj .second
    ldc 0xc0fed910
    j .plane
.second:
    ldl 5
    eqc 0x502
    cj .stock
    ldc 0xc0ff7690
.plane:
    # M.aim is always 0 or 1. Do not carry the base under a taken CJ.
    ldc 0xc0122328
    ldnl 28
    ldc 6720
    mul
    add
    ajw -6
    stl 5
    # Screen (62,86) is 0x10 in the measured brackets. This value is
    # outside the menu palette. Revalidate the whole target in C before
    # changing any pixels. W11 is the original overlay selector.
    ldl 5
    ldc 0xc0122328
    ldnl 28
    ldc 6720
    mul
    sub
    adc 8686
    lbinc
    eqc 16
    cj .uncovered
    ldl 11
    adc -1281
    fcall cover_focus
.uncovered:
    ldc 0xc012421c
    ldnl 0
    adc 1
    ldc 0xc012421c
    stnl 0
    ldl 5
    stl 1
    ldc 0xc0122800
    stl 2
    ldc 100
    ldc 0xc0122328
    ldnl 28
    ldc 42
    mul
    sub
    stl 3
    ldc 0
    stl 4
.check:
    @CHECK@
    ldl 1
    adc 160
    stl 1
    ldl 2
    adc 32
    stl 2
    ldl 3
    adc -1
    stl 3
    ldl 3
    cj .checked
    j .check
.defer:
    # Mixed word or stock graphics. Let the guarded foreground pass
    # distinguish a partial erase from a real warning.
    ldc 0xc0124224
    ldnl 0
    adc 1
    ldc 0xc0124224
    stnl 0
    j .done
.checked:
    ldl 4
    cj .done
    ldl 5
    stl 1
    ldc 0xc0122800
    stl 2
    ldc 100
    ldc 0xc0122328
    ldnl 28
    ldc 42
    mul
    sub
    stl 3
.fill:
    @FILL@
    ldl 1
    adc 160
    stl 1
    ldl 2
    adc 32
    stl 2
    ldl 3
    adc -1
    stl 3
    ldl 3
    cj .filled
    j .fill
.filled:
    ldc 0xc0124220
    ldnl 0
    adc 1
    ldc 0xc0124220
    stnl 0
.done:
    ajw 6
.stock:
    ldl 2
    ldl 1
    j display_submit
.mf:
    ldc 0xc0123480
    ldnl 33
    cj .stock
    ldl 1
    eqc static_base
    cj .stock
    ldl 3
    eqc 1
    cj .stock
    ajw -3
    ldl 8
    fcall mf_present
    ajw 3
    j .stock
