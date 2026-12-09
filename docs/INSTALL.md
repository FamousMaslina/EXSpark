# Install EXSpark V0.1 and collect a dump

Run the PC commands from this repository's root. Python 3.10 or later is
required; the original environment used CPython 3.13.17. These host tools read
ordinary files. They do not open a camera, raw disk or Windows device.

## 1. Check the release

```powershell
python -B tools/verify_release.py
```

Use the camera-tested `release/Firmware/firmware.bin`. Its SHA-256 must be
`b50ab05a49c8beab48726b5d76e915703b2faa181e2129c800c102dabc79c9b2`.
The supported hardware observation is the owned Olympus C-2, SR973,
Global v973u-75. Other cameras/regions are not validated.

Keep photographs backed up. Use reliable power and a healthy card formatted by
the camera, with at least 4 MiB free for this experiment's files and allocation
overhead. This procedure is not a repair attempt for a damaged SmartMedia card.

## 2. Install firmware separately

1. Copy `release/Firmware/firmware.bin` to `P:\Firmware\firmware.bin`, replacing
   `P:` with the actual card drive. Keep trigger/output files off the card during
   installation.
2. Eject the card cleanly, insert it, and power on in playback with the lens
   cover closed. In the stock rewriting inquiry select YES, then OK.
3. Keep power uninterrupted and leave the keys alone during rewriting. When
   rewriting completes and the inquiry returns, select NO and power off.
4. Remove `P:\Firmware\firmware.bin` before the dumping attempt.

The on-camera version text remains v973u-75. It cannot distinguish this
modified build from the stock image; use the file hash before installation.

## 3. Prepare a fresh session

```powershell
python -B src/session.py prepare --build release/build --out work/attempt-001
```

Use a new output directory for each attempt. The generated `SDRAM.BIN`,
`PRESERVE.BIN` and `DUMP.LOG` are placeholders, not captured camera data.
Keep `session.json` on the PC; it is required to verify this exact attempt.

Copy the three placeholders to the card root. Copy the supplied marked JPEG
unchanged into an existing photograph directory. For example:

| PC file | Card destination |
| --- | --- |
| `work/attempt-001/SDRAM.BIN` | `P:\SDRAM.BIN` |
| `work/attempt-001/PRESERVE.BIN` | `P:\PRESERVE.BIN` |
| `work/attempt-001/DUMP.LOG` | `P:\DUMP.LOG` |
| `release/trigger/P7100009.JPG` | `P:\DCIM\100OLYMP\P7100009.JPG` |

Use the camera's existing numbered photo folder if its name differs. Preserve
any existing photograph with the same name; use another unused camera-style
8.3 JPEG name for the trigger if needed. The JPEG goes inside `100OLYMP`, not
directly inside `DCIM` and not in a card folder called `trigger`.

All three root files require contiguous, exclusive FAT12/16 allocations. All
FAT copies and target chains are checked by the dumper. Merely having enough
free bytes does not guarantee suitable allocation. If a saved logical card
image is available, check it read-only before insertion:

```powershell
python -B src/check_card.py --image work/card.img --session work/attempt-001/session.json --out work/card-preflight.json
```

That optional check accepts a saved file, not a physical disk/device path.

## 4. Trigger once

1. Eject cleanly, insert the prepared card, and power on in normal playback.
2. Select the marked JPEG and let the operation finish before powering off.

Expected software requests are red steady during work; red off plus two short
beeps on success; or red blinking plus five beeps on failure. Physical duration
and exact indicator cadence are not established. The completion record and PC
verification determine success.

One attempt is allowed per power cycle, including failures. Re-viewing cannot
retry in the same cycle. For a retry, archive all returned files, prepare a new
session and all three placeholders, correct the issue, then power-cycle.

Quick View triggering has not been validated. Starting directly in playback
is the documented V0.1 acquisition procedure.

## 5. Verify the returned files

After completion, power off and copy the three root files into a new PC folder,
for example `work/returned-001/`. Then run:

```powershell
python -B src/session.py inspect --data work/returned-001/SDRAM.BIN --preserve work/returned-001/PRESERVE.BIN --record work/returned-001/DUMP.LOG --session work/attempt-001/session.json --out work/returned-001/verification.json
```

Check `$LASTEXITCODE`: zero plus a verified completion record is success.
Verification requires matching session, final phase, zero status, 1,024 RAM
sectors and 192 NOR sectors, record CRC, and source/readback/file CRCs. Output
sizes alone never prove success because the placeholders had those sizes.

The record can remain pending after a preflight rejection or contain running,
failed or incomplete state after an interrupted/write-failed attempt. Preserve
those files for diagnosis rather than presenting them as valid dumps.

## NOR layout

| PRESERVE.BIN offsets, inclusive | CPU source, inclusive | Meaning |
| --- | --- | --- |
| `0x00000..0x0FFFF` | `0x00000..0x0FFFF` | Boot window, 64 KiB |
| `0x10000..0x11FFF` | `0xF8000..0xF9FFF` | Calibration, 8 KiB |
| `0x12000..0x13FFF` | `0xFA000..0xFBFFF` | Settings/identity, 8 KiB |
| `0x14000..0x17FFF` | `0xFC000..0xFFFFF` | Update-marker area, 16 KiB |

These are CPU-visible captures after installing the modification. The first
camera capture contained coherent boot code and valid calibration/settings
records. The file is not a complete NOR image or a demonstrated restoration
solution. RAM is live, not a coherent frozen instant.

## Normal photography and stock restoration

The owner reported normal photography with V0.1 installed and no supporting
files on the card. Remove the marked JPEG and the update file for ordinary use.
DPOF print-order saving remains disabled, and untested operations remain
experimental.

The exact original Global package is
`fw/OLYMPUS_C-2/C-2/Firmware v973u-75/Firmware.bin`, SHA-256
`9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8`.
For restoration through a functioning stock updater, prepare a separate card
update using that exact file at `Firmware/firmware.bin` and the stock procedure.
This restoration path was checked offline, not executed on the owned camera.
There is no established forced recovery if the normal updater cannot run.
