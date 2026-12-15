# EXSpark Firmware V2.3 Build 3 + Core V0.10

**Tested on a physical Olympus C-2 / SR973 with Firmware V2.3 Build 3 and Core V0.10.** Four 10-bit RAW captures passed checksum checks and matched four Olympus JPEGs. Manual ISO and the Exposure OSD were used together during the camera test.

## 10-bit CMYG RAW

Turn RAW on once to save up to **four RAW + JPEG pairs**. A small badge shows the next file. For example, `RAW:2` means the next capture goes to `RAW0002.BIN`. EXSpark skips filled slots and is designed to switch RAW off after the last available slot.

> [!WARNING]
> **Taking another photo after RAW slot 4 may overwrite a RAW file.** Stop at slot 4 and back up all four BIN files and their JPEGs before shooting again. This is a precaution. The offline fifth-shot test made no RAW writes.

**FLUSH RAW SLOTS** makes all completed slots available for reuse. The confirmation starts at **NO**. After verifying your backups, select **YES** with DOWN and press OK. Wait for **SLOTS FLUSHED** before enabling RAW again.

## Manual ISO

In live still shooting, press **DOWN** to open the selector. Use **UP/DOWN** to choose **Auto, 100, 141, 200, 283 or 400**. Press **OK** to apply. A shutter press discards an unconfirmed change. ISO MAPPING starts on. Switching it off restores Auto. Shooting digital zoom is disabled. Playback magnification keeps its existing controls.

## Exposure OSD

Half-press the shutter to see shutter speed, aperture and ISO. Build 3 reads the current metered ISO, correcting the previous one-shot display delay. RAW and Exposure start off at power-on.

[Download the matched firmware, Core, launcher and four slots](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.3-build3-core-v0.10)

## One exposure, four views

An Olympus C-2 photographed a Fujifilm FinePix, a box of instax mini film and a Canon PowerShot A620 at **ISO 400, 1/25 s, f/2.8**, flash off. The JPEG is `P1010012.JPG`. The two unedited previews come directly from the [RAWSpark V0.1.1](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.1.1-b0003) DNGs made from `RAW0003.BIN`. The final image is the color conversion edited in Lightroom Classic 12.3.

| 1. Olympus JPEG | 2. Grayscale RAW, unedited |
| :---: | :---: |
| <img src="preview/P1010012.JPG" alt="Olympus JPEG of the FinePix, instax box and PowerShot" width="360"> | <img src="preview/RAW0003-grayscale.png" alt="Unedited grayscale DNG preview of the same exposure" width="360"> |
| **3. Color RAW, unedited** | **4. Color RAW, edited in Lightroom** |
| <img src="preview/RAW0003-color.png" alt="Unedited color DNG preview" width="360"> | <img src="preview/RAW0003-lightroom.jpg" alt="Lightroom edit of the color DNG" width="360"> |

Download the original conversions to compare at full resolution. [Grayscale DNG](https://github.com/FamousMaslina/RAWSpark/releases/download/V0.1.1-b0003/RAW0003-grayscale.dng) | [Color DNG](https://github.com/FamousMaslina/RAWSpark/releases/download/V0.1.1-b0003/RAW0003-color.dng)

## Installation

> [!WARNING]
> Use only an **Olympus C-2 / SR973 with Global v973u-75**. Back up the entire SmartMedia card and use reliable power. An interrupted update can leave the camera unusable. DPOF print-order saving is disabled.

1. Download the combined ZIP and verify it against `SHA256SUMS.txt`. Install the matched pair even if you have an earlier EXSpark version. The Olympus version string stays unchanged.
2. Place `Firmware/firmware.bin` at that path on the card. Safely eject it, insert it with the camera off and start in playback with the lens cover closed. Follow the normal Olympus update prompts. Leave power and card in place until writing completes. Decline a repeat, power off and remove the update folder from the card.
3. Copy the contents of `card/` to the card root. Preserve any filled slots. Copy only missing blank BIN files. Keep `DCIM/100OLYMP/P7100009.JPG` unchanged. The matched Core and startup file are `EXSPARK/CORE/CORE.BIN` and `EXSPARK/BOOT.INI`.
4. Each of the four files from `RAW0001.BIN` to `RAW0004.BIN` needs 2,464,256 bytes in one contiguous chain. Use FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Leave room for JPEGs.
5. Open the launcher photo in playback. Tap **UP** to show EXSpark. Confirm **CORE V0.10** and **CORE READY**, then press **OK/MENU**. Use **UP/DOWN** and **OK** to change options. Wait for the RAW slot check to finish. **DISPLAY** closes the panel.

RAW transfers before JPEG encoding. Wait for saving to finish before taking another photo, powering down or removing the card. Stop on any error and preserve the files. A partial flush can leave some slots already released.

The stock updater remains available. Normal rollback worked on a physical C-2 with an earlier release. Build 3 passed modeled stock restoration. Forced recovery remains unverified.

## Camera results

| RAW | Olympus JPEG | ISO from EXIF | Shutter |
| --- | --- | ---: | ---: |
| RAW0001.BIN | P1010010.JPG | 100 | 1/6 s |
| RAW0002.BIN | P1010011.JPG | 200 | 1/13 s |
| RAW0003.BIN | P1010012.JPG | 400 | 1/25 s |
| RAW0004.BIN | P1010013.JPG | 100 | 1/5 s |

All four exposures used f/2.8 with flash off. Each RAW contains 1,944,048 ten-bit samples. Shutter and aperture agree with its JPEG. The EXR1 header has no ISO field. A fifth JPEG-only shot was reported. The card inspection recovered four pairs. Installed firmware was not read back.

[Camera evidence](evidence/camera.json) | [RAW extraction](RAW.md) | [Patch map](patch-map.json) | [Slot tests](evidence/slots.json) | [Metering replay](evidence/meter.json) | [Source reproduction](evidence/reproduction.json)

## Build identity

| Component | SHA-256 |
| --- | --- |
| Firmware V2.3 Build 3 | `95156a8011110310663c668923d7d369f7e8f8a40d8043e5c287cb9774e81e5a` |
| Core V0.10 | `1bff7529fc05b9026ce1400dd004db828f0d9cda12955078895134408a55fe3a` |

Rebuild from the complete EXSpark checkout on Windows with Python 3 and Gaisler BCC2 2.3.1. Choose a new directory under work/.

```powershell
python -B versions/fw-v2.3-build3-core-v0.10/tools/rebuild.py --toolchain C:\path\to\bcc\bin --out work\raw10-build
```
