# EXSpark Firmware V1.4.2 + unchanged Core V0.2.1

This camera-test build corrects button-message completion in firmware.
**Offline checks pass; physical GUI responsiveness still needs a camera retest.**
The accepted V1.3.1 / V0.1.1 pair and both failed GUI baselines remain preserved.

| Component | Version | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| Firmware | V1.4.2 | 950,156 | `0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070` |
| CORE.BIN | V0.2.1, unchanged | 9,168 | `3f7cf662e6a09bd89bd4c80ac751a7ed3d717b4844ad5c2b79d4d5eff32a7bcd` |

## The correction

V1.4 and V1.4.1 consumed MENU/LEFT/RIGHT/DISPLAY inside the receiver wrapper,
returning zero even though a valid MCU message had arrived. The original main
loop interprets zero as no message and branches directly to its wait loop at
`0x9ad00`. That skips normal completed-message services at `0x9b36c` onward,
including `0x2bfc4` and `0x2a51c`. These services send stock MCU control packets.
This is a demonstrated control-flow defect and a plausible explanation for
the observed loss of all controls after opening the GUI. It does not establish
the camera's approximately 90-second power-off mechanism.

V1.4.2 preserves the original receiver's return status and packet contents.
Class-E button consumption moves to the existing normal class-E dispatch call
at `0x9afd4`. The stock completion path runs after a GUI-owned button just as it
does after other dispatched messages. Unowned buttons, hidden MENU and unsupported
modes still call the original `0xb6bc8` handler. UP/DOWN keep their existing hook.

This adds **one four-byte CALL hook** with its original NOP delay slot intact.
The existing UP/DOWN CALL is retargeted to its relocated, unchanged handler.
All added code stays in the already repurposed DPOF area. Bridge size is
**7,368 / 8,588 bytes**, **32 bytes more than V1.4.1**, leaving 1,220 bytes.
The 808-byte bridge state, allocations, ABI 1, stock updater and dependencies
remain unchanged. DPOF saving remains disabled; the stock DPOF reader is preserved.
The exact stock-relative patch map and independent byte audit are included.

## Install and test

Keep the existing Core V0.2.1 and HELLO.LUA for the first retest. Install
`Firmware/firmware.bin` through the original Olympus update procedure, remove
the update file after success, and power cycle. **A Core replacement alone
cannot apply this correction.** The package also supplies the identical Core
and trigger JPEG for reproducibility. Copying `card/` onto the card does not
require deleting an existing SCRIPTS folder or its files.

The trigger opens a black message; UP hides/reopens it. OK/MENU opens the GUI.
LEFT/RIGHT choose SCRIPTS, FEATURES or EXIT; UP/DOWN select; OK/MENU toggles a
checkmark. EXIT plus OK/MENU closes; DISPLAY closes with one press. Check HELLO's
toggle and DISPLAY immediately, then keep navigating/reopening beyond two minutes.
See [TESTING.md](TESTING.md) for the short test sequence.

The unchanged Core V0.2.1 renders at most 16 rows per idle callback and queues
one card read after callbacks unwind. It lists up to 32 regular short-name files
per category; FEATURES excludes CORE.BIN. Choices stay in RAM until power-off.
No scripts or features execute, and no card writes are added. No ISO, exposure,
OSD feature modules or public exsapi are implemented.

## Offline evidence and practical limits

The new input regression executes the original receiver and main-loop dispatch
through the completed-message path, with ready MCU bytes, interrupt helpers,
outgoing services and delays explicitly supplied by the fixture. The preserved
V1.4.1 binary reproduces the skipped completion in the same fixture. V1.4.2
completes MENU, HELLO toggle, category changes, EXIT and single DISPLAY, preserves
packet bytes, forwards unowned buttons, and keeps genuine receiver timeouts on
the original no-message branch. Poisoned resident pointers are not touched in
the unsupported/update mode fixture. This does not emulate MCU firmware.

The other gates pass: 34 loader cases; three GUI playback paths and seven
catalogue cases; exact full-frame comparisons; bounded rendering and 600 quiet
idle ticks; isolated native NAND/ECC reads; stock repaint and JPEG continuation;
identical repeat builds; independent ELF/patch audits; original parser acceptance,
checksum rejection, modeled candidate programming and exact stock restoration.
Every byte outside the declared spans matches the exact stock base.

The latest camera report is still a failure of **V1.4.1 / V0.2.1** with HELLO.LUA
listed and all controls unresponsive. One exceptional run briefly responded and
showed the trigger image over the GUI before hanging. Core V0.2.1's startup label
was confirmed; no binary input capture or new measured shutdown time was supplied.
**No V1.4.2 camera result exists yet.** The latest accepted pair remains
V1.3.1 / V0.1.1.

[EXS-HARNESS-ISSUES-AND-LIMITATIONS.md](EXS-HARNESS-ISSUES-AND-LIMITATIONS.md)
identifies Standard V1.3 / Full V3.3 and the project-local fixture gaps, including
the earlier incorrect receiver test oracle. Their frozen releases are unchanged.
Neither passing tests nor 600 idle callbacks demonstrate physical keys, scanout,
NAND latency, MCU timeouts, two minutes of camera uptime or forced recovery.

To rebuild, use the repository `.venv`, local BCC2 compiler and fresh paths:

```powershell
& .\.venv\Scripts\python.exe -B c2-exspark-loader/fw-v1.4.2/build.py --core c2-exspark-loader/core-v0.2.1/build/final/CORE.BIN --out tmp/fw-142-new
if ($LASTEXITCODE -ne 0) { throw 'Firmware build failed' }
& .\.venv\Scripts\python.exe -B c2-exspark-loader/fw-v1.4.2/candidate.py --build tmp/fw-142-new --out tmp/fw-142-candidate-new
if ($LASTEXITCODE -ne 0) { throw 'Candidate generation failed' }
```
