# Exspark loader V1.1 — UP routing correction

This test build corrects UP handling in the firmware bridge and uses the exact
frozen **Core v0.1.1**. It requires a firmware update. Replacing only CORE.BIN
cannot correct the old bridge's event translation. The panel still says
`CORE V0.1.1`; its pixels, text, compositor and native core bytes are unchanged.

The V1 bridge forwarded class-7 subtype `0x0f` through its generic leave path.
That hid the panel immediately after an UP reopen. It also mistook `0x00`, the
other stock zoom completion, for the UP end. V1.1 pairs the reserved UP start
`0x0a` with `0x0f`, sends one `EXS_UP` per gesture and consumes its completion
without hiding. Repeated start messages while held are ignored. DOWN `0x0b/0x00`
continues to the stock dispatcher. An owned UP completion clears the latch even
during a temporary busy state or mode transition.

The gesture latch uses the old reserved word at offset 212 in the allocated
808-byte bridge state. There is no additional persistent RAM allocation, RAM
global, hook site, API change or menu code in firmware. All menu drawing stays
in SmartMedia `EXSPARK/CORE/CORE.BIN`. `exsapi` remains a future project goal.

The bridge is **6,496 of 8,588 bytes** in the existing DPOF formatter space,
64 bytes larger than V1. The same twelve CALL sites and two DPOF failure stubs
are used. DPOF saving remains disabled; the reader and complete original updater
and its dependencies retain their stock bytes. The exact stock-relative patch
map is included. VER/DVR remain stock, so identify builds by SHA-256:

| File | SHA-256 |
| --- | --- |
| V1.1 `Firmware/firmware.bin` | `c43604364ed73779f7e7a4f0d00491ef797e554652930e34798b0010afa280bb` |
| Unchanged Core v0.1.1 | `eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29` |

Offline validation reproduces the old bridge's hide-on-end failure, then checks
ten tap/release cycles and twelve repeated notifications per hold through each
of three native playback entry paths. The actual main class-7 branch, patched
CALL and return execute too. Busy/mode-transition releases, stock DOWN and
navigation, stable idle display, redraw preservation, resident reuse and the
adjacent DPOF reader word are checked. The loader's 34-case matrix passes,
including missing/incompatible files, FAT12/FAT16, fragmentation and allocation
failure. Independent byte/ELF audits, a repeat build, native candidate acceptance
and modeled exact-stock restoration pass. Full V3.3 and Standard V1.3 are unchanged.

MCU messages in these tests are explicit fixtures. The stock key branches and
their gesture flag were separately executed without helper substitutions, but
physical event delivery is not captured. **V1.1 still needs a camera test**, in
direct playback first and then quick view. Existing v0.1.1 camera observations
establish panel stability, not this new bridge's behavior. See [TESTING.md](TESTING.md).

The unchanged compositor cannot detect stock writes identical to an overlaid
pixel. Offline restoration uses the original RAM worker on modeled NOR; it does
not establish physical flash recovery when the camera cannot reach its updater.

All preceding releases and dumper trees remain preserved. The complete v0.1.1
development/release freeze is checked with `preserve_core011.py`. New work lives
only in `c2-exspark-loader/bridge-v1.1/` and its separate release package.

Rebuild from the original workspace into a fresh output directory:

```powershell
& .\.venv\Scripts\python.exe -B c2-exspark-loader/bridge-v1.1/build.py --out tmp/exspark-bridge-11
```

The package's `source/bridge-v1.1/` preserves the implementation, tests and build
tools. Rebuilding requires the workspace's pinned stock firmware, frozen Full
V3.3 helpers, frozen v0.1.1 card core and BCC2 compiler. `V1-ENGINEERING.md` retains
the original loader/ABI description; its old input pairing and old core display
description are superseded by this document and the unchanged v0.1.1 source.
