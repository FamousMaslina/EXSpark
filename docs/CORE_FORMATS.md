# EXSpark CORE.BIN formats 0–5

**[Format 5 · EXC5](../versions/core-v1.3/FORMAT.md)** is used by the C-2 from V3.2 and the C-720UZ from V0.2. [Core V1.4.1](../versions/c2-v3.3/README.md#shared-core) works with C-2 V3.3 and C-720UZ V2.0. C-720UZ V2.0 also accepts Core V1.4. Check for the four-byte EXC5 signature first. Its directory and section checksums replace the file-level header below. The SPBE section retains the native format 4 bank layout.

**Historical developer guide · Olympus C-2 / SR973 Global v973u-75**

A Core format tells the firmware **how to load the program** in `EXSPARK/CORE/CORE.BIN`. The Core version tells you **which release you have**. For example, public Core V1.1 uses format 4, runs on Firmware V3.1, and still uses loader ABI 1. Its on-camera label is `V1.1-BUILD3`.

[Firmware and Core compatibility](../README.md#latest-releases) · [Identify a file](#identify-a-core) · [Released builds](#released-builds) · [Header layout](#shared-80-byte-header)

## Historical formats 0–4 at a glance

| Format | How it works | Example Core | What changed |
| ---: | --- | --- | --- |
| [0](#format-0) | Load one program and adjust its addresses in RAM. | V0.1 to V0.2.2 | Original layout. Each address adjustment takes 8 bytes. |
| [1](#format-1) | Load one program with a smaller address table. | V0.3 through the V0.14 diagnostics | Each adjustment takes 4 bytes. More space is available for code. |
| [2](#format-2) | Put the program at one predetermined RAM address. | RC2-V1.0 trials a3 and a4 | Experimental fixed image. No address table. Never shipped as the V3.0 release. |
| [3](#format-3) | Keep a small program in RAM and call shared routines installed in firmware. | V1.0 and V1.0.1 | A 32-byte identifier ties the card program to the firmware routines it expects. |
| [4](#format-4) | Split a larger program into sections called banks. Load one bank at a time into the same RAM window. | V1.1, including Build 3, V1.2-RC1 and V1.2-RC2-B3 | The entire program no longer has to fit in the active code window. |

The original loader called the last header word reserved and required zero. This guide calls that layout **format 0**. Format 2 was a development branch. The public releases went directly from format 1 to format 3. The earlier V0.1 standalone dumper had **no card Core**. Core V0.1 came later with Firmware V1.3.

### Why the file sizes changed

The first two loaders kept the whole program in the shared camera heap. Format 2 tried a fixed location in the extended RAM partition. Format 3 moved shared routines into firmware, which made the card file smaller. Format 4 reuses one execution window as the camera switches tasks.

| Format | Program size limit | Address record | Example file |
| ---: | --- | ---: | ---: |
| 0 | 8 KiB image on the original loader | 8 bytes | V0.1 · 1,768 bytes |
| 1 | 21 KiB image, subject to the total file limit | 4 bytes | V0.11 · 15,108 bytes |
| 2 | 32 KiB file including header and padding | None | RC2 a4 · 27,648 bytes |
| 3 | 7 KiB image plus shared firmware routines | 4 bytes | V1.0.1 · 7,580 bytes |
| 4 | 8.5 KiB per bank, up to 204.5 KiB per file | 4 bytes | V1.1 · 39,588 bytes |

An image is the program code and data loaded together. The example file sizes also include the header and any directory, address records or helper identifier.

## Identify a Core

Check for the EXC5 signature first. On format 5 files, use the [Core V1.3 inspector](../versions/core-v1.3/tools/bundle.py) instead of the legacy offsets below.

Read the four bytes at **file offset 76** (hex `0x4C`) as one unsigned big-endian number. For example, `00 00 00 04` means format 4. Check the first eight bytes for `EXSPK1` followed by two zero bytes. The `1` in the magic does not select the format.

To check a local copy with Python 3, save this as `identify.py` and run `python identify.py CORE.BIN`. It reads the header and checks the lengths and CRCs without executing the program.

~~~python
from pathlib import Path
import hashlib
import struct
import sys
import zlib

data = Path(sys.argv[1]).read_bytes()
if len(data) < 80 or data[:8] != b"EXSPK1\0\0":
    sys.exit("Missing EXSpark Core header")
abi, header = struct.unpack_from(">2I", data, 40)
length, body_crc, header_crc, fmt = struct.unpack_from(">4I", data, 64)
if header != 80 or length != len(data):
    sys.exit("Unexpected header or file length")
if zlib.crc32(data[:72]) != header_crc or zlib.crc32(data[80:]) != body_crc:
    sys.exit("CRC mismatch")
print(f"Format {fmt}   ABI {abi}   {length:,} bytes   Body CRC {body_crc:08X}")
print(hashlib.sha256(data).hexdigest())
~~~

For the public V1.1 release, the first line reads `Format 4   ABI 1   39,588 bytes   Body CRC 56989334`. The loader also checks the stock reference and format-specific layout. Match the complete SHA-256 to a published file before choosing a Core.

| Question | Where to look |
| --- | --- |
| How is the file laid out? | Format word at offset 76. |
| Does the firmware understand the base interface? | ABI word at 40 and the specific firmware loader. All five layouts here use ABI 1. |
| Which exact build is this? | Compare the whole-file SHA-256 to the matching [release file](#released-builds). Format 4 also has a version word, but the three V1.1 builds share its value. |
| Which RAW converter recognizes the photos? | EXR1 stores the producing Core's body CRC in header word 15. For public V1.1 use [RAWSpark V0.2.5 Build 0011](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.5-b0011) or a compatible later reader. |

### Which firmware can load it?

The table describes the loader's file reader. Use the [compatibility chart](../README.md#latest-releases) to choose an actual pair. Two files can share a format while requiring different firmware services.

| Firmware | Formats its reader handles | Important limit |
| --- | --- | --- |
| V1.3 through V1.4.2 | 0 | Original size and relocation limits. |
| V1.5 through the V2.x line, including V2.7.1-Diag6, plus RC3.0 and RC3.1 | 0, 1 | The later reader understands both relocation widths. Some features, including RAW on V2.4, require an exact paired Core. |
| RC2 experimental a3 and a4 | 2 | Each trial has its own matching loader and header. |
| V3.0, released from RC2 | 3 | Pins the V1.0 header. V1.0.1 uses the same format but is refused. |
| V3.0.1 | 3 | Recognizes the V1.0 and V1.0.1 helper sets and checks the interface and layout. |
| V3.2-RC2 | 3, 4 | Adds WB and AF Visualization for V1.2-RC2-B3. |
| V3.2-RC1 | 3, 4 | Adds the optional focus controls for Core V1.2-RC1. |
| V3.1 | 3, 4 | Retains the format 3 reader. Format 4 requires the current helper set and supported EXSAPI. |

**Upgrading to Core V1.1** requires Firmware V3.1. Firmware V3.1 can also load public V1.0 and V1.0.1. Changing the format word cannot convert a file.

## Released builds

The table uses the files distributed with the corresponding releases. Core V0.1.1 was available as an update for V1.3 and shipped with V1.3.1. The earlier standalone dumper is excluded. Select a Core to see the file in the release tree.

| Core | Firmware at release | Format | File bytes | Body CRC |
| --- | --- | ---: | ---: | --- |
| [V0.1](../versions/v0.1.1/loader/card/EXSPARK/CORE/CORE.BIN) | V1.3 | 0 | 1,768 | `4C55332C` |
| [V0.1.1](../versions/fw-v1.3.1/loader/card/EXSPARK/CORE/CORE.BIN) | V1.3 and V1.3.1 | 0 | 3,808 | `EDD39C3F` |
| [V0.2.2](../versions/fw-v1.4.2-core-v0.2.2/card/EXSPARK/CORE/CORE.BIN) | V1.4.2 | 0 | 9,168 | `FA8C5722` |
| [V0.8](../versions/fw-v2.2-build1-core-v0.8/card/EXSPARK/CORE/CORE.BIN) | V2.2 Build 1 | 1 | 11,528 | `6DDA2F53` |
| [V0.10](../versions/fw-v2.3-build3-core-v0.10/card/EXSPARK/CORE/CORE.BIN) | V2.3 Build 3 | 1 | 14,868 | `A2369616` |
| [V0.11](../versions/fw-v2.4-core-v0.11/card/EXSPARK/CORE/CORE.BIN) | V2.4 | 1 | 15,108 | `656C5BC7` |
| [V1.0](../versions/fw-v3.0-core-v1.0/card/EXSPARK/CORE/CORE.BIN) | V3.0 | 3 | 7,416 | `3D4569EF` |
| [V1.0.1](../versions/fw-v3.0.1-core-v1.0.1/card/EXSPARK/CORE/CORE.BIN) | V3.0.1 | 3 | 7,580 | `DDFE7DA8` |
| [V1.1 (Build 3)](../versions/fw-v3.1-core-v1.1/card/EXSPARK/CORE/CORE.BIN) | V3.1 | 4 | 39,588 | `56989334` |
| [V1.2-RC1](../versions/fw-v3.2-rc1-core-v1.2-rc1/card/EXSPARK/CORE/CORE.BIN) | V3.2-RC1 | 4 | 42,960 | `26CBEA16` |
| [V1.2-RC2-B3](../versions/fw-v3.2-rc2-core-v1.2-rc2-b3/card/EXSPARK/CORE/CORE.BIN) | V3.2-RC2 | 4 | 50,784 | `C06DF66E` |

Core V1.2-RC1 uses seven banks and loader ABI 1. Its focus controls require V3.2-RC1. It also loaded on V3.1 in emulation with focus controls unavailable. [RAWSpark V0.2.6 Build 0013](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.6-b0013) recognizes this Core.

## Shared 80-byte header

All offsets are decimal bytes from the start of the file. All integers are unsigned and big-endian. The ranges below include both endpoints. The examples use CRC-32 as returned by Python's `zlib.crc32`.

| Offset | Bytes | Meaning |
| ---: | ---: | --- |
| 0–7 | 8 | Magic `45 58 53 50 4B 31 00 00`. |
| 8–39 | 32 | Raw SHA-256 bytes of the **original stock package**, including its update header. |
| 40–43 | 4 | Loader ABI, `1`. |
| 44–47 | 4 | Header size, `80`. |
| 48–51 | 4 | Image length `I`. For format 4, the largest bank image before its relocation records. |
| 52–55 | 4 | Memory length `M`. Its meaning varies by format. |
| 56–59 | 4 | Entry offset within the image, in bytes. Zero for format 4, which has per-bank entries. |
| 60–63 | 4 | Count `N`. Relocations in 0, 1 and 3, zero in 2, bank count in 4. |
| 64–67 | 4 | Exact file length, including this header. |
| 68–71 | 4 | CRC-32 of bytes 80 through end of file, before relocation. |
| 72–75 | 4 | CRC-32 of bytes 0–71, including the body CRC. |
| 76–79 | 4 | Format selector. Checked separately from both CRCs. |

The Global stock SHA-256 is `9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8`. A modified firmware download has its own SHA-256. A Core file has another. Use the stock hash for the field at offset 8 and the published file hashes when checking downloads.

A **relocation** is a record telling the loader where to adjust an address after selecting a RAM location. **BSS** means memory cleared to zero at load time. It takes space in RAM without storing those zeros in the file.

| Format | File length in bytes | Meaning of `M` |
| ---: | --- | --- |
| 0 | `80 + I + 8 × N` | Image plus BSS |
| 1 | `80 + I + 4 × N` | Image plus BSS |
| 2 | `80 + I` | Separate 13,600-byte working region |
| 3 | `80 + I + 4 × N + 32` | 6,432 working bytes plus 7,168 image bytes |
| 4 | `512 + sum(bank image bytes + 4 × bank relocation count)` | 4,896 working bytes, including the directory, plus an 8,704-byte bank window |

## Format 0

`[80-byte header] [one image] [8-byte relocation records]`

Each record contains two 32-bit words. The first carries a SPARC relocation type in the upper 8 bits and the byte offset of the word to adjust in the lower 24. The second holds the complete target offset. Supported types are 3 (32-bit word), 9 (HI22) and 12 (LO10).

The original reader requires positive `I` and `M` aligned to 8 bytes, `I ≤ M`, a 4-byte-aligned entry below `I`, and strictly increasing aligned relocation sites. Targets can point into BSS. It checks every record before applying changes and clears BSS afterward.

| Original loader limit | Bytes or count |
| --- | ---: |
| Image | 8,192 bytes |
| Image plus BSS | 20,480 bytes |
| Relocations | 256 |
| File | 10,320 bytes |

Core V0.1 is `80 + 1,280 + 51 × 8 = 1,768` bytes. Its memory requirement is 12,048 bytes.

[Original builder](../versions/v0.1.1/loader/source/build.py#L26) · [Header and loader](../versions/v0.1.1/loader/source/loader.c#L24) · [Original limits](../versions/v0.1.1/loader/source/bridge.h#L14)

## Format 1

`[80-byte header] [one image] [4-byte relocation records]`

The loader reads each adjustment from one 32-bit word. For a relocation word `r`, bits 31–30 encode the kind, bits 29–15 hold the site in units of four bytes, and bits 14–0 hold the target offset in bytes.

| Kind | Meaning |
| --- | --- |
| 0 | 32-bit absolute word |
| 1 | Upper 22 address bits, HI22 |
| 2 | Lower 10 address bits, LO10 |
| 3 | Invalid in format 1. Formats 3 and 4 use this value for a firmware call. |

The site is `((r >> 15) & 0x7FFF) × 4`. The target is `r & 0x7FFF`. The alignment, BSS and ordering rules follow format 0. The V1.5 and V2.4 loaders allow images up to 21,504 bytes, memory up to 25,288 bytes, 1,024 records and at most 25,368 bytes per file. All limits apply together. Loading needs space for the larger of the on-card file and the header plus resident image and BSS, alongside the loader state.

Core V0.11 is `80 + 13,848 + 295 × 4 = 15,108` bytes. Its 295 records save 1,180 bytes compared with the original record width. The later RC1.0 and RC1.1 memory diagnostics still use format 1.

[V2.4 compact writer](../versions/fw-v2.4-core-v0.11/source/fw-v2.4/build.py#L53) · [V2.4 reader](../versions/fw-v2.4-core-v0.11/source/fw-v2.4/loader.c#L92) · [Limits](../versions/fw-v2.4-core-v0.11/source/fw-v2.4/bridge.h#L24)

## Format 2

`[80-byte paired header] [fixed-address image including padding]`

The RC2 a3 and a4 experiments linked the program for one fixed location. Their file starts at `0x0172E000` and the image at `0x0172E050`. The entry remains relative to that image. No relocation trailer is needed. The a4 linker rejects writable data and BSS in the image. Mutable state has a separate 13,600-byte allocation, so `I` can exceed `M`.

The builder requires a file length divisible by 1,024, from 1,024 to 32,768 bytes. Both preserved trials contain a 27,568-byte image in a 27,648-byte file. Their entry offsets and CRCs differ.

| Unreleased RC2 trial | Entry offset | Body CRC |
| --- | ---: | --- |
| a3 | 15,068 | `2DFD48BB` |
| a4 | 16,236 | `95637257` |

The archived a4 loader compares the full header with its paired header, checks the body CRC and creates two reference copies. The primary word must match at least one reference when checked. This is historical documentation only. The final V3.0 loader uses format 3. Neither trial belongs on a public V3.0 or V3.1 card.

## Format 3

`[80-byte header] [one card image] [4-byte relocations] [32-byte helper digest]`

The card image shares work with six fixed code sections installed in firmware. Its executable area is 7,168 bytes. The preceding 6,432 bytes hold working state. The image and entry are aligned to four bytes. Internal relocation targets must be inside the image. Up to 1,024 compact records are supported by the V3.0.1 and V3.1 readers.

Kinds 0–2 use the format 1 bit layout. Kind 3 identifies a SPARC call to an installed routine. Its target field is zero. The original call instruction supplies the destination. V3.0.1 and V3.1 check that destination against the allowed function entries before adjusting the call.

The final 32 bytes are SHA-256 over the six sections in ascending address order. Each section contributes its big-endian 32-bit address, big-endian 32-bit byte length and exact bytes. This digest is included in the body CRC.

| Released Core | Calculation | Body CRC |
| --- | --- | --- |
| V1.0 | `80 + 6,872 + 108 × 4 + 32 = 7,416` | `3D4569EF` |
| V1.0.1 | `80 + 7,008 + 115 × 4 + 32 = 7,580` | `DDFE7DA8` |

V3.0 accepts its pinned V1.0 header. V3.0.1 and V3.1 recognize both helper sets below while still checking size, CRCs, relocation operands and call destinations.

| Helper set | SHA-256 stored in the Core |
| --- | --- |
| V1.0 | `01d46689e47c848d273fed9191ad40b4bbd4438e412b10bee9c7be6aff2b07ee` |
| V1.0.1 | `f6e84e67dea2c42e17e5943522d2a6bb56576532b06c8cd97bff1dacc7aedd8e` |

[Format 3 writer](../versions/fw-v3.0-core-v1.0/source/fw-rc2-v3.0/build.py#L27) · [V3.0 pinned header](../versions/fw-v3.0-core-v1.0/source/fw-rc2-v3.0/loader.c#L88) · [V3.0.1 reader](../versions/fw-v3.0.1-core-v1.0.1/source/fw-v3.0.1/loader.c#L92) · [Helper digest](../versions/fw-v3.1-core-v1.1/source/fw-v3.1/build.py#L88)

## Format 4

`[80-byte header] [432-byte directory] [bank 0 + relocations] … [last bank + relocations]`

A **bank** is a self-contained section of Core code and data. For example, the menu and RAW capture code can use the same execution window at different times. This lets a 39,588-byte Core run with an 8,704-byte active bank window. The program still uses one `CORE.BIN`. This mechanism does not install independent applications or increase the Lua script limits.

### First sector

| Offset | Bytes | Meaning |
| ---: | ---: | --- |
| 0–79 | 80 | Common header. Entry zero, largest bank image at 48, bank count at 60. |
| 80–83 | 4 | Machine tag `SPBE` (`0x53504245`). |
| 84–87 | 4 | EXSAPI interface word `0x00010000` for V1.0. |
| 88–91 | 4 | Core version word. All V1.1 engineering and release builds here use `0x00010001`. |
| 92–95 | 4 | Flags, zero. |
| 96–127 | 32 | Fixed helper digest. V3.1 requires the V1.0.1 helper set here. |
| 128–511 | 384 | Up to 24 consecutive 16-byte descriptors. The builder zero-pads unused entries. |

The body CRC starts at byte 80, so it covers the directory, padding, bank images and all relocation records. The version word is descriptive. The V3.1 reader checks the machine tag, API, flags, helper digest and layout.

### Bank descriptor

Descriptor `i` starts at `128 + 16 × i`. Bank numbers start at zero.

| Relative offset | Bytes | Meaning |
| ---: | ---: | --- |
| 0 | 2 | Image bytes |
| 2 | 2 | Relocation count |
| 4 | 2 | Entry offset within this bank |
| 6 | 2 | BSS bytes to clear on activation |
| 8 | 4 | CRC-32 of this bank's image and relocation records |
| 12 | 4 | Absolute file offset of the image |

There must be **2–24 banks**. The first starts at 512, the next starts immediately after the previous relocation records, and the final record or image ends at EOF. Image sizes and entries are four-byte aligned. Entries lie inside their image. The same window must accommodate the stored and running forms of each bank.

- `image bytes + 4 × relocations ≤ 8,704` while stored.
- `image bytes + BSS bytes ≤ 8,704` while running.

The file ceiling is `512 + 24 × 8,704 = 209,408 bytes` (204.5 KiB). Internal relocations can target the bank image or its BSS. The records use the format 3 encoding.

### Worked example — public V1.1 Build 3

| Bank | Role | File offset | Image bytes | Relocations | Entry | BSS | Stored bytes | Bank CRC |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 0 | UI and dispatch | 512 | 8,072 | 86 | 6,808 | 0 | 8,416 | `E2C33E84` |
| 1 | RAW capture | 8,928 | 6,720 | 86 | 5,228 | 0 | 7,064 | `10C90E87` |
| 2 | App services | 15,992 | 7,384 | 34 | 860 | 0 | 7,520 | `866DA9A0` |
| 3 | Script catalogue and storage | 23,512 | 6,800 | 37 | 5,080 | 0 | 6,948 | `A1356EFC` |
| 4 | Graphics and processing | 30,460 | 5,000 | 10 | 0 | 0 | 5,040 | `65C47470` |
| 5 | Native services and console | 35,500 | 3,880 | 52 | 640 | 0 | 4,088 | `0F2ADB4E` |

The six stored sizes total 39,076 bytes. The first sector adds 512 bytes. The largest image is 8,072 bytes. The complete file occupies 39 KiB after rounding its backing reservation up to a KiB within the 512 KiB partition.

V3.1 keeps the header, directory and working state resident. It copies one bank into the execution window, verifies its CRC, applies the relocations and clears its BSS. An active bank may be reused. Normal dispatch starts in bank 0 and the RAW event starts in bank 1. A callback can request a successor, which runs after the callback returns. Each event allows at most four dispatches. A failed activation stops EXSpark for that session and clears RAW arming.

[Build 3 packer](../versions/fw-v3.1-core-v1.1/source/core-v1.1-build3/build_core.py#L75) · [Firmware layout](../versions/fw-v3.1-core-v1.1/source/fw-v3.1/bridge.h#L23) · [Directory validation and activation](../versions/fw-v3.1-core-v1.1/source/fw-v3.1/loader.c#L355) · [Loader tests](../versions/fw-v3.1-core-v1.1/evidence/banks.json)

## What changes for developers?

A bank is part of the compiled Core. The firmware keeps the bank directory and working state in RAM while replacing the active code. Keep persistent state outside a bank and recreate any bank-local pointers when it is activated again. In the V1.1 release, the 39 KiB backing reservation, 100 KiB of display storage and 32 KiB monitor area leave 341 KiB free before application allocations in [emulation](../versions/fw-v3.1-core-v1.1/evidence/api.json). Adding banks uses more of that same 512 KiB partition.

For a native C feature, start with the [EXSAPI headers](../versions/fw-v3.1-core-v1.1/source/core-v1.1-build3/sdk), the [panel example](../versions/fw-v3.1-core-v1.1/source/core-v1.1-build3/examples/panel.c) and the [rebuild guide](../versions/fw-v3.1-core-v1.1/README.md#rebuild). For an existing Lua script, keep the same [source and cache workflow](../versions/fw-v3.0-core-v1.0/SCRIPTING.md#prepare-a-script). The Core format is independent of the Lua cache format.
