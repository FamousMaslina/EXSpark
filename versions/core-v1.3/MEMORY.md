# RAM and NOR code space

These are build-specific limits for [Core V1.3 and the two release images](README.md#release-files). RAM figures describe reserved capacity in the named region. Actual free memory depends on the camera state. NOR figures measure remaining room inside the existing application patch spans. They exclude unrelated stock areas.

## C-2 / D-230 · Firmware V3.2

The camera has 8 MiB of SDRAM. The [partition](source/fw-v3.2-rc4/partition.h) reserves 512 KiB. The [Core initialisation](source/core-v1.3-rc1/apps.c) uses these amounts before any app allocations.

| Partition use | KiB |
| --- | ---: |
| C2SP section, 55,160 bytes rounded to the next KiB | 54 |
| Display cache | 100 |
| Monitor | 32 |
| **Remaining before application allocations** | **326** |

The separate 30 KiB Olympus heap supplies a 14,647-byte request for the loader, working state and active bank. The arithmetic remainder is 16,073 bytes before allocator overhead and other camera allocations. The loader also tests for a 4,096-byte allocation before activating. Fragmentation and prior requests can cause a refusal.

The active execution window is 8,704 bytes. The largest stored bank is the catalogue at 8,636 bytes including relocation records, leaving 68 bytes in that bank. The UI bank uses 8,612 bytes. Adding another bank also requires addressing how the nine-bank directory shares space with FILM state.

### NOR · 1 MiB total

The [linker](source/fw-v3.2-rc4/bridge.ld), [build limits](source/fw-v3.2-rc4/build.py) and [patch map](patch-map.json) give these byte counts. End addresses are exclusive. Unused tails may contain retired Olympus bytes. Filling them can require relinking, alignment and another control-flow review.

| Region | Start | End | Capacity | Used | Remaining |
| --- | --- | --- | ---: | ---: | ---: |
| DPOF | `0x86D94` | `0x88F20` | 8,588 | 8,380 | 208 |
| DPOF | `0x8AB3C` | `0x8B600` | 2,756 | 2,472 | 284 |
| Fixed helper | `0x94610` | `0x95AC8` | 5,304 | 4,992 | 312 |
| Fixed helper | `0xB9878` | `0xB9E14` | 1,436 | 1,176 | 260 |
| Bridge | `0xB9E1C` | `0xB9FC8` | 428 | 272 | 156 |
| Bridge | `0xBA1E0` | `0xBA438` | 600 | 360 | 240 |
| Bridge | `0xBA440` | `0xBA6F8` | 696 | 656 | 40 |
| Bridge | `0xBA700` | `0xBABD8` | 1,240 | 964 | 276 |
| Bridge | `0xBABE0` | `0xBAD5C` | 380 | 160 | 220 |
| Bridge | `0xBAD64` | `0xBAF4C` | 488 | 424 | 64 |
| Bridge | `0xBB21C` | `0xBB770` | 1,364 | 1,300 | 64 |
| Bridge | `0xC406C` | `0xC4508` | 1,180 | 844 | 336 |
| Bridge | `0xC4B6C` | `0xC4F4C` | 992 | 812 | 180 |
| Bridge | `0xC72A8` | `0xC7654` | 940 | 788 | 152 |
| Fixed helper | `0xC7660` | `0xC87D4` | 4,468 | 4,380 | 88 |
| Fixed helper | `0xC89E8` | `0xC98C0` | 3,800 | 3,800 | 0 |
| Fixed helper | `0xC98C8` | `0xCA16C` | 2,212 | 1,996 | 216 |
| Fixed helper | `0xCA178` | `0xCBD24` | 7,084 | 6,688 | 396 |
| **Total** | | | **43,956** | **40,464** | **3,492** |

The largest contiguous tail is 396 bytes. The combined 3,492 bytes consist of 492 in the two DPOF regions, 1,728 in the bridge regions and 1,272 in the helper regions. One helper reaches its limit exactly. Boot, updater dependencies and calibration are outside these budgets.

## C-720 Ultra Zoom · Firmware V0.2

The camera has 16 MiB of SDRAM. The [USER record](c720uz/source/runtime.c) spans `0xC01222A8` up to the FAT at `0xC0124800`. Of 9,560 reserved bytes, 128 precede the GUI state and 9,412 are occupied by its structure, including alignment, internal padding, staging, the display shadow and program cache. That leaves **20 trailing bytes**. This figure says nothing about total free system RAM.

The 1,344-byte GUI cache starts at `0xC01242AC`. Its 906-byte program leaves **438 bytes for menu data** inside the structure. That is separate from the trailing 20 bytes. A larger layout must still satisfy the page and row limits.

The [live shooting reservation](c720uz/source/partition.s) covers 1 MiB at `0xC0900000–0xC09FFFFF` only during eligible shooting intervals. It yields to conflicting stock activity and is released for review and playback. The release keeps critical state and GUI writes outside this range. Physical tests cannot prove exclusive ownership across every DMA transfer. No part of it is counted as persistent free RAM.

### NOR · 2 MiB total

The [USER extension](c720uz/patch-map.json) starts at `0x400B0000`. The build confines it to the 65,536 bytes before `0x400C0000`. Code, tables and the embedded build label occupy 13,253 bytes. The remaining **52,283 bytes** form one contiguous run of `FF` bytes from `0x400B33C5`. This is the current extension budget and excludes the other hook sites, BOOT, stock update path, calibration and reserved diagnostic sector.
