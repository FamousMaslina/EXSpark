# EXSpark Firmware V3.0 + Core V1.0

**Tested on a physical Olympus C-2.** Run Lua scripts from SmartMedia, arrange live readouts and save RAW + JPEG with manual controls. Dedicated RAM keeps the overlay caches and the memory monitor available across live view and playback.

[Download the matched pair](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) · [Lua guide](SCRIPTING.md) · [RAW files](RAW.md) · [Memory map](MEMORY.md) · [RAWSpark](https://github.com/FamousMaslina/RAWSpark/releases/latest)

*The camera labels these versions RC2-V3.0 and RC2-V1.0.*

## Installation

> [!WARNING]
> Use only an **Olympus C-2 / SR973 with Global v973u-75**. Back up the entire SmartMedia card and use reliable power. An interrupted update can leave the camera unusable. Preserve every existing photo and RAW slot. DPOF writing, shooting digital zoom, Movie recording and playback, burst, Panorama and 2 in 1 are disabled.

1. Download `EXSpark-Firmware-V3.0-Core-V1.0.zip` and check its SHA-256 against `SHA256SUMS.txt`. Extract it locally. Use both components together. Earlier loaders and Core files cannot be mixed with this pair.
2. Place `Firmware/firmware.bin` at that path on the card. Safely eject it, insert it with the camera off and start in playback with the lens cover closed. Follow the normal Olympus update prompts. Leave power and card in place until writing completes. Decline a repeat update, power down, then remove the update file if it remains.
3. With the camera off, copy the contents of `card/` to the card root. Replace the previous `EXSPARK/CORE/CORE.BIN` with the matched file. The supplied `EXSPARK/BOOT.INI` enables live autostart. Keep the marked `DCIM/100OLYMP/P7100009.JPG` intact. Preserve other files, including all existing settings, user scripts and captured RAW files. Copy only missing EXS0.CFG, EXS1.CFG and RAW slots. The ZIP provides four blank slots and fresh default preferences.
4. Use FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. RAW needs four contiguous files of 2,464,256 bytes each. Leave room for JPEGs. Avoid overwriting a source or cache with the same name when adding the included scripts.
5. Open the marked launcher in playback. UP shows or hides the welcome panel. Press OK/MENU to enter FEATURES. Use LEFT/RIGHT for the two tabs, UP/DOWN to move and OK to select. Wait for SAVED before leaving a changed setting. DISPLAY closes the panel.

The normal Olympus updater remains available. Normal rollback worked on a physical C-2 with an earlier release. V3.0 passed modeled stock restoration. Forced recovery remains unverified.

## Shoot and customize

- **Live preview.** UP cycles AUTO, A, S and M. DOWN opens Auto, ISO 100, 141, 200, 283 or 400. Confirm with OK. LEFT/RIGHT adjusts A or S. In M choose a field, enter edit mode with OK, adjust and commit with OK. Double OK passes to the Olympus menu. Each boot starts with AUTO and automatic ISO.
- **Meter.** Half-press to read exposure and working ISO. M has a separate EV meter. Start with flash off in AUTO before using manual controls. Experimental shutter speeds are off by default and have only been tested offline.
- **Scripts.** Enable Lua Scripting in FEATURES. In SCRIPTS select COUNTER and wait for SAVED. Select the same row again to stop. One script runs at a time. With the supplied startup file, the selected script returns automatically. See [the language and OSD API](SCRIPTING.md).
- **Memory.** The ninth FEATURES row enables the monitor for this session. Hiding it leaves checking active. The 416 KiB pattern excludes 96 KiB of graphics caches. C counts completed scans, including the baseline. E counts differing bytes. Wait for INTACT. Stop on CORRUPT, PRIOR FAIL, POOL FAULT or an unexpected camera warning. Record the first address before shutdown.
- **RAW.** Check the next-slot badge. A RAW request can persist across startup. Wait for saving to finish before the next shot, power-off or card removal. Copy all files to a computer and verify them before using Flush RAW Slots. The confirmation starts at NO and a confirmed flush releases all completed slots.

> [!WARNING]
> Taking another photo after RAW slot 4 may overwrite a RAW file. As a precaution, stop at slot 4 and back up your files. The offline fifth-shot test made no RAW writes.

## Camera results

A live counter ran alongside Manual mode, the Exposure OSD and custom EV display on a physical C-2. AUTO, A, S, M, manual ISO, settings changes during use and script autostart with RAW on and off worked in camera testing. Two completed RAW files passed header, layout and payload checks. Five new or replaced 1600 × 1200 JPEGs decoded at ISO 400 and f/2.8, two at 1/25 s and three at 1/60 s. The returned Core matched its release hash. Installed firmware was identified by pairing and behavior without a physical NOR readback.

[Camera observations](evidence/camera.json) · [Offline validation](TESTING.md) · [Exact changes](patch-map.json) · [Release metadata](release.json)

## Build identity

| Component | SHA-256 |
| --- | --- |
| Firmware V3.0 | `f34c2b8a117a173ef0f7259e090377cb1000353a078173c61561f5381ecf1223` |
| Core V1.0 | `7ea8c468836ee62713f3078a80b779dc7188796098650e7db6cc7c9737df36e9` |

To reproduce both files use Python 3 and Gaisler BCC2 2.3.1 on Windows from the complete EXSpark checkout. The command needs the repository's original Global update and support modules. Choose a fresh directory under work/.

```powershell
python -B versions/fw-v3.0-core-v1.0/tools/rebuild.py --toolchain C:\path\to\bcc\bin --out work\verify-v30
```
