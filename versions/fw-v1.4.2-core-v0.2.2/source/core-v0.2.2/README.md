# EXSpark Core V0.2.2

Core-only correction for inverted LEFT/RIGHT inside the navigator. Use with
the exact unchanged Firmware V1.4.2. **No firmware flash is needed.**

CORE.BIN SHA-256: `796618c3092f5d23f864e5d5463fcd096a4b873fd9b9dc150ee70b1a846e4a2d`.
Paired Firmware V1.4.2 SHA-256: `0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070`.

With the camera off, replace only `EXSPARK/CORE/CORE.BIN` on SmartMedia with
the file under this package's `card/` folder. Power cycle; the startup message
should show **CORE V0.2.2**. Keep the existing firmware, trigger and scripts.

RIGHT now moves SCRIPTS -> FEATURES -> EXIT -> SCRIPTS; LEFT moves in reverse.
Firmware V1.4.2's existing private event labels are opposite to the physical
horizontal buttons, as established by the camera inversion report. The Core
adapts that convention only in category navigation so the working firmware
can remain byte-identical. Future firmware must preserve this private convention
for this Core or explicitly introduce a new compatible binding.

The compiled difference from Core V0.2.1 is one comparison immediate, the version
label and the two required CRC fields: 10 changed file bytes in total. Relocations,
image size, memory size and ABI remain identical. `core-delta.json` records exact
file/image offsets and old/new hashes. No added executable functionality is included.

Menu content, font, categories, selections and FAT directory policy remain on
SmartMedia. Rendering yields every 16 rows and becomes idle after the scan.
Read callback result 2 means pending; the core retries the same request on a
later idle tick, after firmware has performed the read outside core frames.
The original 24-byte ABI-1 display contract remains intact.

The binary is 9,168 bytes; code/data/BSS use 19,800 bytes. No scripts/features
execute, no card preference files are written, and selections last until restart.

Offline checks pass with exact Firmware V1.4.2: physical-key category direction
and wrapping, all three playback paths, full framebuffer comparisons, scrolling,
toggles, empty/missing/fragmented directories, native receiver/foreground completion,
single DISPLAY exit, stock repaint and bounded idle/read behavior. Two independent
builds produce identical Core bytes. The paired firmware's original patch map and
updater validation are retained as unchanged-firmware evidence, not new camera tests.

The user confirmed V1.4.2 / V0.2.1 "works perfectly now" except inverted GUI
LEFT/RIGHT. This V0.2.2 correction has passed offline checks; its camera retest
is pending. No new measured uptime, mode-by-mode report or binary input capture
was supplied. Standard EXS-Harness V1.3 and Full V3.3 remain unchanged.
