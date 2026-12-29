# EXSpark V2.0 · Olympus CAMEDIA C-720 Ultra Zoom

[Installation](INSTALL.md) · [Release notes and downloads](RELEASE-NOTES.md) · [ISO 1800 comparison](../../README.md#iso-1800-from-one-shutter-press) · [USB monitor](usb/README.md)

## Fixed-exposure test

Four RAW+JPEG exposures on a C-720UZ used **1/10 s, f/2.8, 6.4 mm and flash off**. Changes in RAW signal tracked the selected ISO. The camera recorded ISO 1800 in the matching JPEG, and the native manual exposure meter responded to the high ISO settings.

| ISO | Expected relative to 400 | Measured RAW green signal | Samples at the 10-bit ceiling |
| ---: | ---: | ---: | ---: |
| 400 | 1.00× | 1.00× | 0.003% |
| 1000 | 2.50× | 2.52× | 0.013% |
| 1600 | 4.00× | 3.99× | 0.62% |
| 1800 | 4.50× | 4.51× | 2.11% |

The comparison used 242 matched, relatively uniform regions with room below clipping. Differences between regions cancel a constant black offset. The median contrast ratio for 1800 versus 1600 was 1.13×, about 0.18 stop. Clipping percentages cover the full suggested crop and depend on the scene. The test used one frame at each ISO and cannot separate analogue gain from digital processing.

The **1/25 s** [showcase](../../README.md#iso-1800-from-one-shutter-press) is a separate exposure. Its RAW and JPEG were matched by fine image detail. The JPEG contains the ISO and exposure information. The headerless RAW contains the sensor samples. RAWSpark preserved all 3,024,000 samples in the DNG. The camera JPEG retains its original pixels with the serial field cleared.

## Focus and peaking

| Manual focus controls | Connected peaking at 75% |
| :---: | :---: |
| ![Manual focus, magnification and peaking controls](screens/mf-options.png) | ![Red high-area peaking with 75 percent density](screens/density-3.png) |

*Emulated screens.* Use single-shot still mode with optical zoom and the flash head down. In **MF**, switch **Manual** on. Close the menu, half-press to autofocus and release completely. Tap **Drive** and wait for the focus readout. A double tap from AF opens the Olympus Drive page.

| Control | Effect |
| --- | --- |
| Left / Right | Move by one motor count in Fine or five in Coarse. Wait for movement to finish. |
| OK | Save the current position for this session and optical zoom. |
| Drive | Return to AF to adjust exposure. Tap again at the saved zoom to recall focus. |
| Magnify | Off, 1.5×, 2× or 3× in live view. |
| Peaking and colour | Off, Low or High sensitivity. Red or white outlines. |
| Area | Low covers 64 × 48 in the centre. Med covers 240 × 144. High covers the 320 × 210 overlay. |
| Density | Default dots or connected outlines at 20%, 50%, 75% or 100%. |

**AF FIRST** means the lens needs a fresh autofocus reference. For **MF UNAVAILABLE**, check the mode and zoom. For **MF ERROR RESTART**, stop stepping, let any writes finish and restart. Peaking marks contrast, so check the intended subject with magnification. The larger-area flicker correction was confirmed on camera during V1.1 Build 5 testing and is included in V2.0.

## Experimental JPEG Quality

Choose **HQ** or **SHQ** in the Olympus record menu. Then set **Image → JPEG Qual**. This applies to the primary single-shot JPEG, including the JPEG in RAW+JPEG. Auto uses the Olympus algorithm. Manual positions request an initial scale. Lower numbers give finer quantization. The camera can increase compression on retry.

| Setting | Initial scale |
| --- | ---: |
| Auto | Olympus adaptive |
| Small | 80 |
| Normal | 64 |
| Fine | 43 |
| Best | 24 |

| ISO 400 camera comparison | File size | Final scale |
| --- | ---: | ---: |
| HQ Auto | 593,079 bytes | 95 |
| HQ Fine | 657,058 bytes | 76 |
| SHQ Auto | 1,911,982 bytes | 12 |
| SHQ Best | 1,318,827 bytes | 24 |

These are two separate comparisons. The JPEG quantization tables establish the final scales. The files do not record how many retries occurred. Exposure and framing varied slightly. In the SHQ comparison, Best saved 31% in file size while Auto used finer quantization in 127 of 128 table entries. Both TIFF captures remained uncompressed 8-bit RGB, including the one taken with Best selected. The selector leaves RAW and TIFF data alone.

## Shared Core

Firmware V2.0 supports **Core V1.4, V1.4.1 and [V1.5](../z2-v1.0/card/EXSPARK/CORE/CORE.BIN)**. To upgrade an existing card, back up and replace only `EXSPARK/CORE/CORE.BIN`. Keep the C720 preference files. If you also use the card on a C-2 running V3.3, choose V1.4.1 or V1.5.

The C-720 Ultra Zoom reads the six-tab `C7IQ` menu through **HAL V1.1**. [Core V1.5](../z2-v1.0/README.md#core-v15-and-hal-v12) adds a separate DiMAGE Z2 menu for ARM HAL V1.2. The Olympus firmware and controls stay the same. The original V2.0 release package includes Core V1.4.

## Memory

The 49,678-byte USER extension leaves 15,858 bytes in its 64 KiB region. The 1,334-byte menu program leaves 10 bytes in its cache. The existing 9,560-byte allocation and live-only 1 MiB reservation remain unchanged. BOOT, calibration and the updater are unchanged. Installation, upgrade from V1.1 Build 5 and restoration to stock passed on copied NOR. Physical recovery remains unverified.

## Lightroom settings

[Download the comparison, both JPEGs and preset](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-V2.0-ISO1800-showcase.zip). Extract the ZIP and open `compare.html` locally. Keep the samples folder beside it.

RAWSpark V0.4 Build 0016 converted the RAW to native Bayer DNG. In Lightroom Classic 12.3, the edit used **AI Denoise at 60**. Apply that step separately, then apply the EXSpark preset to the enhanced DNG. The preset follows As Shot white balance, which resolved to 3650 K and tint +20 for this frame.

| Adjustment | Final export |
|---|---|
| Profile and tone curve | Embedded · Linear |
| Exposure and contrast | −0.98 EV · +12 |
| Highlights and shadows | −100 · +18 |
| Whites and blacks | +2 · −22 |
| Texture, clarity and dehaze | 0 · 0 · +42 |
| Vibrance and saturation | +20 · +4 |
| Sharpening | Amount 40 · Radius 1.0 · Detail 25 · Masking 0 |
| Additional luminance and color noise reduction | 0 · 0 |

The preset was reconstructed from the final export metadata. Import and visual reproduction in Lightroom remain untested.
