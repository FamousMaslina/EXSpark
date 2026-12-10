# Implementation and evidence

Base package SHA-256:
`9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8`.
All addresses below are Global virtual addresses. Update file offsets are
`VA - 0x10000 + 0x60`. Stock VER/DVR remain unchanged; use file hashes to
identify this release. The released patch map gives exact offsets and original
and modified span hashes, including header bookkeeping.

## NOR footprint and integration

The DPOF formatter occupies `[0x86d8c,0x88f20)`. Its first eight bytes become
the established failure stub; the bridge starts at `0x86d94`, with 8,588 bytes
available. The DPOF writer at `0x8ab34` receives its original failure stub.
The reader `[0x8a27c,0x8ab34)` and its callees, including `0x88f20`, remain stock.
Independent scans check direct calls/branches, aligned words and adjacent
address-materialization idioms before using the formatter space.

| CALL sites | Preserved original service | Bridge responsibility |
| --- | --- | --- |
| `0x4555c`, `0x45598` | `0xd159c` | Bounded APP15 scan followed by original metadata parsing |
| `0x9644c`, `0x98350`, `0x9b810` | `0x47cf4` | Arm only selected-image opens, hide panel before image change |
| `0x96458`, `0x9835c`, `0x9b81c` | `0x48b94` | Preserve close; reject late invalid images; defer all loading |
| `0x9add8` | `0x9c338` | Restore panel underlay before foreground playback redraw |
| `0x9ade8` | `0x9c6f8` | Run original idle work, then a bounded loader/core tick |
| `0x9adfc` | `0x29368` | Preserve receiver; uncover screen before event dispatch |
| `0x9b364` | `0xb6f60` | Translate supported class-7 UP/gesture-end events |

All delay slots remain stock NOPs. There are no changes to boot, settings,
calibration, the filesystem, storage drivers, update discovery, header/model/
version/checksum checks, confirmation UI, RAM workers or startup copy records.
The patch audit independently rejects any byte change outside the exact DPOF
spans and these twelve CALL words. This is a static byte/control-flow claim;
physical concurrency and recovery remain unmeasured.

## Persistent RAM ownership

The stock heap allocator is `0xd8ab4`, its free function `0xd8ad8`. The allocator
obtains memory through `0xdd06c`, whose pool is `[0x17f34a0,0x17faca0)`; it honors
existing allocations and failure. `allocator-disasm`, `heap-disasm` and targeted
Ghidra exports retain the original bytes. Native tests run the actual allocator,
preserve a preceding allocation, allocate another block after the core and
check non-overlap. This reserves RAM through the stock allocator rather than
inferring ownership from zero-filled capture bytes. Failed loads free their
block. A successful core stays allocated until power-off.

Only `0x17ef8d0`, private to the disabled DPOF writer, holds persistent bridge
state: a 32-byte-aligned heap pointer tagged with five low flag bits. **Adjacent
`0x17ef8d4` belongs to the retained reader and is untouched.** An early candidate
that used that adjacent word failed the preservation audit and was not released.
The unchanged startup BSS record clears the tag word; the audit executes the
original clear helper and verifies it. The heap block holds a 808-byte bridge
state, loaded header/image/relocations and core BSS, with alignment headroom.
The current core has roughly 12 KiB runtime code/state, including its 10,752-byte
screen underlay. Exact final sizes are in build.json and release.json.

The supplied 8 MiB capture's SHA-256 is
`bb09aa6758839f6b948ec1b00ffae7577e059f32b6f985b5ef6236e122cede90`.
It is a time-skewed 16-chunk capture, not an atomic snapshot. Inspection confirms
the heap break was zero in that capture. Its playback state was 1 with byte
`0x17f078c` set to 1; the guard therefore permits that byte and hooks the active
stock playback redraw. Zeroes alone were not used to select persistent RAM.

## CORE.BIN format and ABI 1

The 80-byte header and all integers are big-endian.

| Offset | Bytes | Meaning |
| ---: | ---: | --- |
| 0 | 8 | `EXSPK1` plus two NULs |
| 8 | 32 | Exact original Global package SHA-256, raw bytes |
| 40 | 4 | ABI version, 1 |
| 44 | 4 | Header size, 80 |
| 48 | 4 | Image bytes, aligned to 8, 8..8,192 |
| 52 | 4 | Total image+BSS bytes, aligned to 8, at most 20,480 |
| 56 | 4 | Four-byte-aligned entry offset within image |
| 60 | 4 | Relocation count, at most 256 |
| 64 | 4 | Exact file size: `80 + image + count*8` |
| 68 | 4 | CRC32 of unrelocated image and relocation records |
| 72 | 4 | CRC32 of header bytes 0..71 |
| 76 | 4 | Reserved flags, must be zero |

Each relocation has two words: type in the upper byte plus 24-bit image offset,
then the complete link-time target offset. Supported ELF types are R_SPARC_32
(3), HI22 (9) and LO10 (12). Offsets must strictly increase; targets must lie in
the core memory allocation. The loader validates all records and original
instruction operands before applying any fixup, then clears BSS and invokes the
unchanged stock data/instruction cache helpers `0x11e30`, `0x11e08`. Relative
branches/calls remain relative. The build rejects undefined/external symbols
and unsupported relocations. CRC32 checks accidental integrity, not authorship.
The loaded header must equal the discovery header, preventing a second read
from increasing the allocation's memory requirement.

`abi.h` passes the versioned structure, packed OSD framebuffer, stride, rows and
slot count. `exspark_main` receives INIT, OPEN, UP, RELEASE, IDLE, LEAVE and
PREPARE events and returns promptly. PREPARE uncovers the display before stock
work; IDLE recomposes it from the updated stock screen. Menu geometry, independent
bitmap font, text, underlay, desired visibility and repeat latch are in the core.
The stock packed plane is 240 rows x 184 bytes, five three-bit slots per halfword
(bits 14..0), with horizontal duplication for the core's logical pixels. The
native preview uses a synthetic palette; it does not establish physical colors.

The provisionally translated UP is class 7 subtype 10. Subtype zero terminates
the stock zoom gesture (`0x17f081b` set/clear in `0xa6878`); repeated subtype 10
is latched in the core. Physical UP correspondence and complete MCU event
delivery are **not verified by the RAM dump or synthetic event tests**.

## Filesystem and execution limits

The bridge reads FAT12/FAT16 directly through unchanged raw sector wrappers.
It does not open a second stock filesystem file, change its directory/cursor,
create files or write FAT/directories. It supports a superfloppy or the first
primary FAT partition, 512-byte sectors, 8.3 paths, matching FAT copies and
fragmented core chains. FAT32, long filenames and arbitrary large directories
are outside V1. Directory traversal and total discovery I/O are bounded; payload
reading is one sector per subsequent idle callback. Discovery can perform up
to 256 synchronous reads in its first tick; hardware latency is unmeasured.
Ordinary files reject cleanly when absent, incompatible, oversized, changed
between reads, corrupt or in an invalid FAT chain. No retry occurs until reboot.
Native core bugs/traps are not isolated or recovered by the bridge.

## Validation and honest boundaries

Final release gates include native integration/error cases, all three selected
image paths, a different heap placement, deferred JPEG-launch continuation,
independent ELF/byte/state audit, full host JPEG pixel equality, repeat builds,
stock update acceptance/checksum controls, modeled candidate programming and
exact-stock restoration, plus all frozen inventories. The native menu preview
is visually inspected. Release.json pins every gating report.

These experiments use unchanged EXS-Harness Full V3.3, the repository Python 3
environment and explicit NativeBlocks execution without instruction hooks or
instruction counting. File bytes, NAND dispatch, MCU receiver input, stock
display work and the two cache-ASIs are host fixtures. Successful parser, raw
sector wrapper, allocator, loaded core and return instructions execute natively.
The errno-pointer helper `0xdcf08` is substituted with its independently
native-verified `0x17f0608` result only when reached on allocator failure. The
deeper original error path exceeded the emulator's usable register windows;
the initial failure and timeout logs remain evidence. No physical register-
window trap handling is established. Earlier payload probes also failed with
and without memory-write tracing; inlining small sector/FAT helpers reduced
call depth and passed the final native checks. Frozen harness code was not
changed to accommodate this experiment.

Offline modeled NOR programming is not physical flashing; a JPEG-launch
boundary is not complete image display. Camera boot, actual panel refresh,
UP press/hold/release, continued navigation, memory lifetime during real camera
operations, latency and stock restoration still need camera observation.

Rebuild from the workspace root, with fresh output paths:

```powershell
& .\.venv\Scripts\python.exe -B c2-exspark-loader/build.py --out tmp/exspark-v1-rebuild
if ($LASTEXITCODE -ne 0) { throw 'Build failed' }
& .\.venv\Scripts\python.exe -B c2-exspark-loader/candidate.py --build tmp/exspark-v1-rebuild --out tmp/exspark-v1-candidate
if ($LASTEXITCODE -ne 0) { throw 'Candidate failed' }
```

This requires the workspace's pinned stock firmware, frozen Full V3.3 helpers
and BCC2 compiler. Archived source is a copy of this tree's source, not a
standalone replacement for those tools. Use fresh external output directories;
never rebuild in any frozen firmware or harness folder.
