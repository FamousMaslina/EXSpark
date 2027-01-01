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
    ldl 1
ldnl 0
cj .zero0
ldl 1
ldnl 0
ldl 2
adc 0
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok0
j .defer
.zero0:
ldc 1
stl 4
.ok0:
ldl 1
ldnl 1
cj .zero1
ldl 1
ldnl 1
ldl 2
adc 1
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok1
j .defer
.zero1:
ldc 1
stl 4
.ok1:
ldl 1
ldnl 2
cj .zero2
ldl 1
ldnl 2
ldl 2
adc 2
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok2
j .defer
.zero2:
ldc 1
stl 4
.ok2:
ldl 1
ldnl 3
cj .zero3
ldl 1
ldnl 3
ldl 2
adc 3
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok3
j .defer
.zero3:
ldc 1
stl 4
.ok3:
ldl 1
ldnl 4
cj .zero4
ldl 1
ldnl 4
ldl 2
adc 4
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok4
j .defer
.zero4:
ldc 1
stl 4
.ok4:
ldl 1
ldnl 5
cj .zero5
ldl 1
ldnl 5
ldl 2
adc 5
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok5
j .defer
.zero5:
ldc 1
stl 4
.ok5:
ldl 1
ldnl 6
cj .zero6
ldl 1
ldnl 6
ldl 2
adc 6
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok6
j .defer
.zero6:
ldc 1
stl 4
.ok6:
ldl 1
ldnl 7
cj .zero7
ldl 1
ldnl 7
ldl 2
adc 7
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok7
j .defer
.zero7:
ldc 1
stl 4
.ok7:
ldl 1
ldnl 8
cj .zero8
ldl 1
ldnl 8
ldl 2
adc 8
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok8
j .defer
.zero8:
ldc 1
stl 4
.ok8:
ldl 1
ldnl 9
cj .zero9
ldl 1
ldnl 9
ldl 2
adc 9
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok9
j .defer
.zero9:
ldc 1
stl 4
.ok9:
ldl 1
ldnl 10
cj .zero10
ldl 1
ldnl 10
ldl 2
adc 10
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok10
j .defer
.zero10:
ldc 1
stl 4
.ok10:
ldl 1
ldnl 11
cj .zero11
ldl 1
ldnl 11
ldl 2
adc 11
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok11
j .defer
.zero11:
ldc 1
stl 4
.ok11:
ldl 1
ldnl 12
cj .zero12
ldl 1
ldnl 12
ldl 2
adc 12
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok12
j .defer
.zero12:
ldc 1
stl 4
.ok12:
ldl 1
ldnl 13
cj .zero13
ldl 1
ldnl 13
ldl 2
adc 13
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok13
j .defer
.zero13:
ldc 1
stl 4
.ok13:
ldl 1
ldnl 14
cj .zero14
ldl 1
ldnl 14
ldl 2
adc 14
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok14
j .defer
.zero14:
ldc 1
stl 4
.ok14:
ldl 1
ldnl 15
cj .zero15
ldl 1
ldnl 15
ldl 2
adc 15
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok15
j .defer
.zero15:
ldc 1
stl 4
.ok15:
ldl 1
ldnl 16
cj .zero16
ldl 1
ldnl 16
ldl 2
adc 16
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok16
j .defer
.zero16:
ldc 1
stl 4
.ok16:
ldl 1
ldnl 17
cj .zero17
ldl 1
ldnl 17
ldl 2
adc 17
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok17
j .defer
.zero17:
ldc 1
stl 4
.ok17:
ldl 1
ldnl 18
cj .zero18
ldl 1
ldnl 18
ldl 2
adc 18
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok18
j .defer
.zero18:
ldc 1
stl 4
.ok18:
ldl 1
ldnl 19
cj .zero19
ldl 1
ldnl 19
ldl 2
adc 19
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok19
j .defer
.zero19:
ldc 1
stl 4
.ok19:
ldl 1
ldnl 20
cj .zero20
ldl 1
ldnl 20
ldl 2
adc 20
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok20
j .defer
.zero20:
ldc 1
stl 4
.ok20:
ldl 1
ldnl 21
cj .zero21
ldl 1
ldnl 21
ldl 2
adc 21
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok21
j .defer
.zero21:
ldc 1
stl 4
.ok21:
ldl 1
ldnl 22
cj .zero22
ldl 1
ldnl 22
ldl 2
adc 22
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok22
j .defer
.zero22:
ldc 1
stl 4
.ok22:
ldl 1
ldnl 23
cj .zero23
ldl 1
ldnl 23
ldl 2
adc 23
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok23
j .defer
.zero23:
ldc 1
stl 4
.ok23:
ldl 1
ldnl 24
cj .zero24
ldl 1
ldnl 24
ldl 2
adc 24
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok24
j .defer
.zero24:
ldc 1
stl 4
.ok24:
ldl 1
ldnl 25
cj .zero25
ldl 1
ldnl 25
ldl 2
adc 25
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok25
j .defer
.zero25:
ldc 1
stl 4
.ok25:
ldl 1
ldnl 26
cj .zero26
ldl 1
ldnl 26
ldl 2
adc 26
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok26
j .defer
.zero26:
ldc 1
stl 4
.ok26:
ldl 1
ldnl 27
cj .zero27
ldl 1
ldnl 27
ldl 2
adc 27
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok27
j .defer
.zero27:
ldc 1
stl 4
.ok27:
ldl 1
ldnl 28
cj .zero28
ldl 1
ldnl 28
ldl 2
adc 28
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok28
j .defer
.zero28:
ldc 1
stl 4
.ok28:
ldl 1
ldnl 29
cj .zero29
ldl 1
ldnl 29
ldl 2
adc 29
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok29
j .defer
.zero29:
ldc 1
stl 4
.ok29:
ldl 1
ldnl 30
cj .zero30
ldl 1
ldnl 30
ldl 2
adc 30
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok30
j .defer
.zero30:
ldc 1
stl 4
.ok30:
ldl 1
ldnl 31
cj .zero31
ldl 1
ldnl 31
ldl 2
adc 31
lbinc
ldc osd_lut
wsub
ldnl 0
sub
cj .ok31
j .defer
.zero31:
ldc 1
stl 4
.ok31:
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
    ldl 1
ldnl 0
cj .fill0
j .skip0
.fill0:
ldl 2
adc 0
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 0
.skip0:
ldl 1
ldnl 1
cj .fill1
j .skip1
.fill1:
ldl 2
adc 1
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 1
.skip1:
ldl 1
ldnl 2
cj .fill2
j .skip2
.fill2:
ldl 2
adc 2
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 2
.skip2:
ldl 1
ldnl 3
cj .fill3
j .skip3
.fill3:
ldl 2
adc 3
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 3
.skip3:
ldl 1
ldnl 4
cj .fill4
j .skip4
.fill4:
ldl 2
adc 4
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 4
.skip4:
ldl 1
ldnl 5
cj .fill5
j .skip5
.fill5:
ldl 2
adc 5
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 5
.skip5:
ldl 1
ldnl 6
cj .fill6
j .skip6
.fill6:
ldl 2
adc 6
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 6
.skip6:
ldl 1
ldnl 7
cj .fill7
j .skip7
.fill7:
ldl 2
adc 7
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 7
.skip7:
ldl 1
ldnl 8
cj .fill8
j .skip8
.fill8:
ldl 2
adc 8
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 8
.skip8:
ldl 1
ldnl 9
cj .fill9
j .skip9
.fill9:
ldl 2
adc 9
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 9
.skip9:
ldl 1
ldnl 10
cj .fill10
j .skip10
.fill10:
ldl 2
adc 10
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 10
.skip10:
ldl 1
ldnl 11
cj .fill11
j .skip11
.fill11:
ldl 2
adc 11
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 11
.skip11:
ldl 1
ldnl 12
cj .fill12
j .skip12
.fill12:
ldl 2
adc 12
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 12
.skip12:
ldl 1
ldnl 13
cj .fill13
j .skip13
.fill13:
ldl 2
adc 13
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 13
.skip13:
ldl 1
ldnl 14
cj .fill14
j .skip14
.fill14:
ldl 2
adc 14
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 14
.skip14:
ldl 1
ldnl 15
cj .fill15
j .skip15
.fill15:
ldl 2
adc 15
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 15
.skip15:
ldl 1
ldnl 16
cj .fill16
j .skip16
.fill16:
ldl 2
adc 16
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 16
.skip16:
ldl 1
ldnl 17
cj .fill17
j .skip17
.fill17:
ldl 2
adc 17
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 17
.skip17:
ldl 1
ldnl 18
cj .fill18
j .skip18
.fill18:
ldl 2
adc 18
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 18
.skip18:
ldl 1
ldnl 19
cj .fill19
j .skip19
.fill19:
ldl 2
adc 19
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 19
.skip19:
ldl 1
ldnl 20
cj .fill20
j .skip20
.fill20:
ldl 2
adc 20
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 20
.skip20:
ldl 1
ldnl 21
cj .fill21
j .skip21
.fill21:
ldl 2
adc 21
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 21
.skip21:
ldl 1
ldnl 22
cj .fill22
j .skip22
.fill22:
ldl 2
adc 22
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 22
.skip22:
ldl 1
ldnl 23
cj .fill23
j .skip23
.fill23:
ldl 2
adc 23
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 23
.skip23:
ldl 1
ldnl 24
cj .fill24
j .skip24
.fill24:
ldl 2
adc 24
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 24
.skip24:
ldl 1
ldnl 25
cj .fill25
j .skip25
.fill25:
ldl 2
adc 25
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 25
.skip25:
ldl 1
ldnl 26
cj .fill26
j .skip26
.fill26:
ldl 2
adc 26
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 26
.skip26:
ldl 1
ldnl 27
cj .fill27
j .skip27
.fill27:
ldl 2
adc 27
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 27
.skip27:
ldl 1
ldnl 28
cj .fill28
j .skip28
.fill28:
ldl 2
adc 28
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 28
.skip28:
ldl 1
ldnl 29
cj .fill29
j .skip29
.fill29:
ldl 2
adc 29
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 29
.skip29:
ldl 1
ldnl 30
cj .fill30
j .skip30
.fill30:
ldl 2
adc 30
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 30
.skip30:
ldl 1
ldnl 31
cj .fill31
j .skip31
.fill31:
ldl 2
adc 31
lbinc
ldc osd_lut
wsub
ldnl 0
ldl 1
stnl 31
.skip31:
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
    ldc 0xc01247ec
    ldnl 0
    or
    ldc 0xc01247f8
    ldnl 0
    or
    ldc 0xc01247fc
    ldnl 0
    or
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
