# EXSpark Firmware V2.4 + Core V0.11

**Firmware V2.4 + Core V0.11** brings aperture priority, shutter priority and full manual control to the Olympus C-2. Save 10-bit RAW alongside the Olympus JPEG, choose ISO in every mode and check exposure at half-press.

[**Download Firmware V2.4 + Core V0.11**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.4-core-v0.11) · [Installation](#installation) · [RAWSpark V0.1.2 for Windows](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.1.2-b0004)

## 10-bit CMYG RAW

Turn RAW on once to save up to **four RAW + JPEG pairs**. A small badge shows the next file. For example, `RAW:2` means the next capture goes to `RAW0002.BIN`. EXSpark skips filled slots and is designed to switch RAW off after the last available slot.

> [!WARNING]
> **Taking another photo after RAW slot 4 may overwrite a RAW file.** Stop at slot 4 and back up all four BIN files and their JPEGs before shooting again. This is a precaution. The offline fifth-shot test made no RAW writes.

**FLUSH RAW SLOTS** makes all completed slots available for reuse. The confirmation starts at **NO**. After verifying your backups, select **YES** with DOWN and press OK. Wait for **SLOTS FLUSHED** before enabling RAW again.

## New in V2.4 · AUTO, A, S and M

**All four standard shooting modes are fully camera-tested on the Olympus C-2.** Press **UP** in live still view to cycle through them. The current mode appears in the upper-right corner.

| Mode | What you control |
| --- | --- |
| **AUTO** · Olympus automatic | Keep the usual automatic exposure, Macro, Flash and menu controls. |
| **A** · Aperture priority | Choose f/2.8, f/5.6 or f/9.1 with LEFT/RIGHT. Olympus sets the shutter speed. |
| **S** · Shutter priority | Choose a shutter speed with LEFT/RIGHT. EXSpark selects an aperture from the meter reading. |
| **M** · Manual | Select the aperture or shutter panel with LEFT/RIGHT. Press OK to edit, adjust with LEFT/RIGHT and press OK again to apply. Double-press OK for the Olympus menu. |

Changes in A and S apply immediately. Half-press hides the adjustment panels. In M, the **EV meter** shows how your setting compares with the camera reading, even with Exposure OSD off. A reading of +1.0 EV means twice the recommended exposure time at the current aperture and ISO.

| Manual controls | Half-press in M with Exposure on |
| :---: | :---: |
| <img src="evidence/manual.png" alt="Manual mode with the aperture panel selected and shutter at 1/80 s" width="360"> | <img src="evidence/ev-1-2.png" alt="Manual EV meter at plus one stop above the exposure readout" width="360"> |

*Screen previews rendered from the Core in emulation.*

**Only the experimental shutter speeds are untested on camera.** The **Experimental Shutter Speeds** option starts **OFF**. The standard list has 33 settings from 2 s to 1/800 s. Turning it on adds 2.5 s, 3.2 s, 4 s and 1/1000 s, marked with `!`. Actual timing can differ. The simulated 1/1000 s request produced a late 1/800 s label. Leave the option off for normal shooting.

## Manual ISO and Exposure OSD

Press **DOWN** in any shooting mode, choose Auto, 100, 141, 200, 283 or 400 with **UP/DOWN** and confirm with **OK**. While the ISO window is open, UP only moves the highlight. Half-press cancels unconfirmed changes.

Enable **Exposure** in playback to see shutter, aperture and current ISO at half-press. RAW and Exposure start off. ISO MAPPING starts on and disabling it restores automatic ISO. Shooting digital zoom remains disabled. Playback magnification keeps its Olympus controls.

## Installation

> [!WARNING]
> Use only an **Olympus C-2 / SR973 with Global v973u-75**. Back up the entire SmartMedia card and use reliable power. An interrupted update can leave the camera unusable. DPOF print-order saving is disabled.

1. Download the combined ZIP and verify it against `SHA256SUMS.txt`. Install the matched pair even if you have an earlier EXSpark version. The Olympus version string stays unchanged.
2. Place `Firmware/firmware.bin` at that path on the card. Safely eject it, insert it with the camera off and start in playback with the lens cover closed. Follow the normal Olympus update prompts. Leave power and card in place until writing completes. Decline a repeat, power off and remove the update folder from the card.
3. Copy the new `card/EXSPARK/` folder to the card root and add the supplied launcher if missing. Preserve existing captures. Copy only missing blank BIN files. Keep `DCIM/100OLYMP/P7100009.JPG` unchanged. The matched Core and startup file are `EXSPARK/CORE/CORE.BIN` and `EXSPARK/BOOT.INI`.
4. Each of the four files from `RAW0001.BIN` to `RAW0004.BIN` needs 2,464,256 bytes in one contiguous chain. Use FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Leave room for JPEGs.
5. Open the launcher photo in playback. Tap **UP** to show EXSpark. Confirm **CORE V0.11** and **CORE READY**, then press **OK/MENU**. Use **UP/DOWN** and **OK** to change options. Wait for the RAW slot check to finish. **DISPLAY** closes the panel.

RAW transfers before JPEG encoding. Wait for saving to finish before taking another photo, powering down or removing the card. Stop on any error and preserve the files. A partial flush can leave some slots already released.

The stock updater remains available. Normal rollback worked on a physical C-2 with an earlier release. V2.4 passed modeled stock restoration. Forced recovery remains unverified.

Select single still photography with the monitor on. Set flash off in AUTO before switching to A, S or M. Flash and special sequence settings can change how Olympus handles exposure. Restart restores AUTO, automatic ISO, f/2.8 and 1/60 s as the initial manual values.

## Camera results

All four standard shooting modes were tested on the C-2. Eight new 1600 × 1200 JPEGs decoded successfully. Two EXIF readers agreed on the exposure values. All eight had flash off. The nominal f/9.1 stop appears as f/9.0 in the files.

| JPEG | Aperture | Shutter | ISO |
| --- | ---: | ---: | ---: |
| P1010010.JPG | f/9.0 | 1/5 s | 400 |
| P1010011.JPG | f/9.0 | 1/2 s | 400 |
| P1010012.JPG | f/5.6 | 1/10 s | 400 |
| P1010013.JPG | f/2.8 | 1/40 s | 400 |
| P1010014.JPG | f/2.8 | 1/250 s | 400 |
| P1010015.JPG | f/2.8 | 1/500 s | 400 |
| P1010016.JPG | f/9.0 | 1 s | 100 |
| P1010017.JPG | f/5.6 | 1/2 s | 100 |

The last frame was shot in M. The JPEG program field stays at the Olympus default across modes. The table shows recorded settings. Physical shutter durations were not independently measured. The card Core matched the release hash. Installed firmware was not read back.

[Camera results](evidence/camera.json) · [RAW extraction](RAW.md) · [Patch map](patch-map.json) · [Shooting controls](evidence/modes.json) · [Timing replay](evidence/timing.json) · [Slot tests](evidence/slots.json) · [Source reproduction](evidence/reproduction.json)

## Build identity

| Component | SHA-256 |
| --- | --- |
| Firmware V2.4 | `ae81dfd30106fbbfa2503ebb6a45fc7461cb43d8ad7462b41f8abf4cfd15000d` |
| Core V0.11 | `d01e4b7beb62dbc4a7d681c990b46edf4616ff00f69fec41cacdc69ba44044e4` |

Rebuild from the complete EXSpark checkout on Windows with Python 3 and Gaisler BCC2 2.3.1. Choose a new directory under work/.

```powershell
python -B versions/fw-v2.4-core-v0.11/tools/rebuild.py --toolchain C:\path\to\bcc\bin --out work\modes11-build
```
