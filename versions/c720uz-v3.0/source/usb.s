# EXSpark C-720UZ V0.1, E0031030 only.
# No globals or heap allocation. A is the Olympus static base.
# The four check_usb_connect paths all sample the same active-low input.
cable:
    ajw -4
    stl 5
    ldl 5
    fcall switch_read
    cj .attached
    j .camera
.attached:
    ldl 5
    fcall start_usb
.camera:
    ldc 1
    ldl 4
    ajw 4
    jab

# Preserve the switch read in the earlier mode selection too.
camera_route:
    ajw -3
    fcall switch_read
    ldc 1
    ldl 3
    ajw 3
    jab

# Replaces ldl 5 / ldl 21 / fcall filter in the common input loop.
# Tail dispatch everything except a cable change with the original W.
event:
    ldl 5
    eqc 0x02020400
    cj .ordinary
    ajw -4
    ldc 0x02020400
    ldl 25
    fcall switch_read
    cj .plug
    fcall pc_cancel
    ldl 25
    ldnl 93590
    eqc 1
    cj .done
    ldc 0
    stl 3
    ldc 0
    ldl 25
    fcall usb_control
    j .done
.plug:
    ldl 25
    fcall start_usb
.done:
    ldc 0
    ldl 4
    ajw 4
    jab
.ordinary:
    ldc pc_link
    ldnl 0
    ldc 0xc01224b8
    ldnl 0
    or
    cj .filter
    ajw -3
    ldl 8
    fcall pc_local
    ajw 3
.filter:
    ldl 5
    ldl 21
    j filter

# USER 96830 initializes 2. 96848 publishes 1 after successful start.
# Queue operation 1 through the regular USB manager. The manager builds
# its own descriptors. Do not enter the PC UI or enable storage.
start_usb:
    ajw -4
    stl 5
    ldl 5
    ldnl 93590
    eqc 2
    cj .skip
    ldc 0
    stl 3
    ldc 0
    ldl 5
    fcall no_medium
    ldc 0
    stl 3
    ldc 1
    ldl 5
    fcall usb_control
.skip:
    ldl 4
    ajw 4
    jab

# SCSI task entry for a received CDB. Pass only INQUIRY and REQUEST
# SENSE to the stock dispatcher. All other ordinary opcodes, including
# READ, WRITE, FORMAT and START STOP, see medium absent (02/3A00).
command:
    ajw -5
    stl 6
    stl 7
    ldl 7
    lbinc
    stl 3
    ldl 3
    eqc 0x12
    cj .sense
.stock:
    ldl 6
    j resume
.sense:
    ldl 3
    eqc 3
    cj .test
    j .stock
.test:
    ldl 3
    eqc 0xd7
    cj .absent
    ldl 7
    ldl 6
    fcall diagnostic
    j .return
.absent:
    ldc 0
    stl 3
    ldc 0x1301
    ldl 6
    fcall status
.return:
    ldl 5
    ajw 5
    jab

# D7 00 'EXS' 01 kind 00 index_le32. Fixed windows, no write direction,
# no raw pointers in requests. Validate CBW direction, LUN and CDB length.
# W3..4 outgoing, 5 index, 6..9 unused,
# 10..25 response. Command and response buffers belong to this task.
diagnostic:
    ajw -26
    stl 27
    stl 28
    ldl 27
    ldnlp 31868
    ldnlp 3
    lbinc
    eqc 128
    cj .bad
    ldl 27
    ldnlp 31868
    adc 13
    lbinc
    cj .lun0
    j .bad
.lun0:
    ldl 27
    ldnlp 31868
    adc 14
    lbinc
    eqc 12
    cj .bad
    ldl 28
    ldnl 0
    eqc 0x584500d7
    cj .bad
    ldl 28
    ldnl 2
    stl 5
    ldl 28
    ldnl 1
    eqc 0x00020153
    cj .small
    ldl 27
    ldnl 31870
    eqc 8192
    cj .bad
    ldc 2048
    ldl 5
    gtu
    cj .bad
    ldc 8192
    stl 3
    ldl 5
    ldc 13
    shl
    ldc 0xc0000000
    add
    stl 4
    j .send
.small:
    ldl 27
    ldnl 31870
    eqc 64
    cj .bad
    ldc 64
    stl 3
    ldlp 10
    stl 4
.hello:
    ldl 28
    ldnl 1
    ldc 0xffffff
    and
    eqc 0x00030153
    cj .legacy
    ldl 28
    adc 7
    lbinc
    stl 3
    ldlp 10
    ldl 5
    fcall pc_command
    ldc 64
    stl 3
    j .send
.legacy:
    ldl 28
    ldnl 1
    eqc 0x153
    cj .bad
    ldl 5
    cj .info
    j .bad
.info:
    ldc 0x37535845
    stl 10
    ldc 0x31574152
    stl 11
    ldc 0x4001fffc
    ldnl 0
    stl 12
    ldc 0x40020004
    ldnl 0
    stl 13
    ldc 0x400ffff0
    ldnl 0
    stl 14
    ldc 0xc0000000
    stl 15
    ldc 0x1000000
    stl 16
    ldc 8192
    stl 17
    ldc arena
    stl 18
    ldc 0x100000
    stl 19
    ldc state
    ldnl 6
    stl 20
    ldlp 31
    stl 21
    ldl 27
    ldnl 93590
    stl 22
    ldc state
    ldnl 0
    stl 23
    ldc state
    ldnl 1
    stl 24
    ldc state
    ldnl 7
    stl 25
.send:
    ldc 3
    ldl 27
    fcall transfer
    cj .ok
.bad:
    ldc 0x2b01
    j .status
.ok:
    ldc 0
.status:
    ldc 0
    stl 3
    ldl 27
    fcall status
    ldl 26
    ajw 26
    jab
