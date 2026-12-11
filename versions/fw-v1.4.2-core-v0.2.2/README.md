# Firmware V1.4.2 + Core V0.2.2

The full-screen EXSpark navigator lists SCRIPTS, FEATURES and EXIT. The latest
Core corrects horizontal category direction while keeping Firmware V1.4.2 exact.
**Already on V1.4.2? Replace only `EXSPARK/CORE/CORE.BIN` with the camera off,
then restart. No firmware flash is needed.**

RIGHT advances SCRIPTS -> FEATURES -> EXIT -> SCRIPTS; LEFT reverses. UP/DOWN
select; OK/MENU toggles a checkmark, or closes on EXIT. DISPLAY closes with one
press. UP still hides/reopens the startup message, and OK/MENU opens the GUI
from that visible message. Files are listed only; no scripts or features execute.

## Exact components

| Component | Version | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| [Firmware](Firmware/firmware.bin) | V1.4.2 | 950,156 | `0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070` |
| [Core](card/EXSPARK/CORE/CORE.BIN) | V0.2.2 | 9,168 | `796618c3092f5d23f864e5d5463fcd096a4b873fd9b9dc150ee70b1a846e4a2d` |

Use the [install guide](../../docs/NAVIGATOR.md) for a first installation or
an upgrade from older firmware. The original Olympus updater, its dependencies
and original header fields are preserved. DPOF print-order saving is disabled.
Physical restoration and forced recovery remain unproven.

## Evidence and source

The owner reported Firmware V1.4.2 / Core V0.2.1 "works perfectly now" except
inverted GUI LEFT/RIGHT. [That camera observation](camera-observations/fw-v1.4.2-core-v0.2.1-observation-2026-12-10.json)
is separate from offline validation. On 11 December 2026 the owner confirmed
**Core V0.2.2 works perfectly and the GUI buttons are correct** with the same
firmware. [The acceptance report](camera-observations/fw-v1.4.2-core-v0.2.2-observation-2026-12-11.json)
records that result. Offline checks also pass. No new measured uptime, binary
key capture or mode-by-mode camera report was supplied.

Firmware V1.4.2 fixes the earlier hang by preserving successful MCU receive
status and consuming GUI buttons at the normal class-E dispatcher. The stock
completed-message services now run after those buttons. Core V0.2.2 adjusts one
category comparison for the accepted firmware's private horizontal event
convention. Its [exact Core delta](core-delta.json) is 10 file bytes including
the version label and CRCs; file/image/memory sizes and ABI 1 stay unchanged.

[The firmware patch map](patch-map.json) and offline results under `evidence/`
cover byte preservation, ELF/source identity, the native receiver/foreground
regression with the old failed binary as a negative control, 34 loader cases,
GUI navigation across three playback paths, seven catalogue cases, full-frame
comparisons, bounded work, single DISPLAY close, stock repaint/JPEG continuation
and modeled candidate programming/exact stock restoration.

Original component sources and build artifacts are copied byte-for-byte under
`source/` and `build/`; `provenance/copied-inputs.json` records their original
locations and hashes. Historical build metadata may identify the original
V1.4.2 / V0.2.1 pairing; this package's `release.json` identifies the newly tested
V1.4.2 / V0.2.2 pair. The new build adapter below reproduces that exact pair.

The [harness issues report](evidence/EXS-HARNESS-ISSUES-AND-LIMITATIONS.md)
describes the Standard V1.3 / Full V3.3 environment used for these original
checks, including test-fixture gaps. Those version labels describe the retained
historical evidence, rather than the newest separately maintained harness releases.
Mocks and 600 idle callbacks do not establish MCU firmware behavior, physical
scanout, NAND latency, a timed camera run or the earlier power-off mechanism.

## Verify and reproduce

From the repository root, verify this package without camera or emulator access:

```text
python -B versions/fw-v1.4.2-core-v0.2.2/tools/verify_package.py --release versions/fw-v1.4.2-core-v0.2.2
```

Reproduce the exact components with Python 3.10+ and the Windows Gaisler BCC2
2.3.1 SPARC toolchain (GCC 13.2.1). Obtain the compiler separately; it is not
bundled. Run from the repository root and choose a fresh directory under `work/`:

```text
python -B versions/fw-v1.4.2-core-v0.2.2/tools/rebuild.py --toolchain C:/path/to/sparc-bcc-2.3.1-gcc/bin --out work/navigator-rebuild
```

The adapter supplies repository paths/toolchain configuration to the retained
builders, checks exact firmware/Core hashes and writes a reproduction report.
Building does not constitute a new camera test. EXSpark source is GPL-2.0-only
with the included exception; Olympus portions retain separate rights.
