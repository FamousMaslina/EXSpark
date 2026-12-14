<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

[![camerafirmwarehacks: released](https://camerafirmwarehacks.com/badge/exspark.svg)](https://camerafirmwarehacks.com/projects/exspark)

# EXSpark - Custom Firmware for modding old Olympus cameras

**Real Physical Camera tested on the Olympus C-2 / SR973**

[**Download Firmware V2.2 Build 1 + Core V0.8**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) · [Installation and controls](versions/fw-v2.2-build1-core-v0.8/README.md) · [RAW extraction](versions/fw-v2.2-build1-core-v0.8/RAW.md)

## 10-bit CMYG RAW and Exposure OSD

EXSpark adds **10-bit CMYG RAW capture** and an **Exposure OSD** to the Olympus C-2. You can enable either feature on its own or use both together.

- **10-bit CMYG RAW** saves both packed sensor fields to SmartMedia alongside the normal Olympus JPEG. RAW arms one shot at a time.
- **Exposure OSD** displays shutter speed, aperture and ISO while you half-press the shutter.

| Olympus JPEG | 10-bit CMYG RAW · grayscale preview |
| :---: | :---: |
| ![Camera JPEG of a laptop](versions/fw-v2.2-build1-core-v0.8/preview/jpeg.png) | ![The same exposure decoded from the packed RAW fields](versions/fw-v2.2-build1-core-v0.8/preview/raw.png) |

One shutter press produced the two images above. The [camera test](versions/fw-v2.2-build1-core-v0.8/evidence/camera.json) recovered **1,944,048 ten-bit samples** across 1,616 columns and 1,203 field rows. The JPEG measures 1,600 × 1,200. Both files agree on 1/2 s at f/2.8.

CMYG stands for cyan, magenta, yellow and green. The preview shows the individual sample intensities in grayscale. The [included extractor](versions/fw-v2.2-build1-core-v0.8/tools/raw.py) preserves the two original fields and writes a ten-bit PGM for each.

**Both settings reset to OFF when the camera restarts.**

**RAW to DNG** · [RAWSpark](https://github.com/FamousMaslina/RAWSpark) converts a local copy of `RAW0001.BIN` to grayscale or experimental color DNG. [Compare both examples](https://github.com/FamousMaslina/RAWSpark#one-exposure-two-dngs) from the camera test above.

## Get started

> [!WARNING]
> **Core V0.8 requires Firmware V2.2 Build 1.** Use this build only on an Olympus C-2 / SR973 with Global v973u-75. Back up the card and use reliable power. An interrupted update can leave the camera unusable. DPOF print-order saving remains disabled.

1. Follow the [installation guide](versions/fw-v2.2-build1-core-v0.8/README.md#installation) for the matched firmware, Core, launcher and empty `RAW0001.BIN` slot.
2. Open the launcher photo in playback. Tap **UP** to show or hide EXSpark and **OK/MENU** to enter the menu.
3. Select **RAW** or **EXPOSURE** with **UP/DOWN**. Press **OK** to toggle either option and **DISPLAY** to close the menu.
4. For RAW, take one still and let the camera finish writing both files. Archive the filled slot and JPEG before supplying another blank slot.

The original Olympus updater is preserved. Returning to [stock Global v973u-75](<fw/OLYMPUS_C-2/C-2/Firmware v973u-75/Firmware.bin>) worked on a C-2 with an earlier build. This requires a working updater. Forced recovery remains unverified.

## Research roadmap

- **P0 · Hybrid memory** remains the top priority. The current build uses the shared Olympus heap and reserves no additional photo-buffer memory.
- Confirm the exact CMYG row order and crop for color reconstruction.
- Explore manual exposure, bracketing and persistent preferences.

## Update log

| Date | Release |
| --- | --- |
| 14 Dec 2026 | [Firmware V2.2 Build 1 / Core V0.8](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) · Camera-tested 10-bit CMYG RAW capture and an optional Exposure OSD |
| 11 Dec 2026 | [Firmware V1.4.2 / Core V0.2.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2) - navigator and Core-only direction correction |
| 10 Dec 2026 | [Firmware V1.3.1 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) |
| 10 Dec 2026 | [Firmware V1.3 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) |
| 9 Dec 2026 | [RAM + NOR Dumper V0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) |

## How RAW fits on the Olympus C-2

**NOR flash.** Firmware V2.2 Build 1 fits the EXSpark bridge into two areas previously used for DPOF print-order saving. Only **746 bytes remain** across those [two regions](versions/fw-v2.2-build1-core-v0.8/source/fw-v2.2-build1/bridge.ld), split between 514 bytes in the formatter and 232 in the writer. The menu, Exposure OSD and RAW extraction logic live in the Core on SmartMedia.

**RAM.** EXSpark shares a **30 KiB heap** with Olympus. The loader requests 16,319 bytes, and the stock JPEG encoder needs another 4,096 bytes during capture. A single RAW payload is 2,463,744 bytes. To avoid a second full-frame copy, [Core V0.8](versions/fw-v2.2-build1-core-v0.8/source/core-v0.8/raw.c) streams the two fields directly to the card and verifies the data before JPEG encoding begins.

### What went wrong in V1.5.x and early V2.0 builds

**V1.5.x exposed a playback problem.** In V1.5, enabling the Exposure OSD could freeze the camera when returning to playback after a single shot. The overlay itself was invisible. V1.5.1 fixed a display bug that treated the distance between screen rows as a memory address. Exposure readings became visible, but Quick View could still show `CARD ERROR`. In V1.5.2, one playback hang lasted about 90 seconds even with the OSD switched off.

**V2.0 added automatic startup in shooting mode.** The overlay could return after playback, but card errors and shutdown problems persisted. Build 2 could hang while loading a photo. Build 3 passed offline checks, then produced a black LCD and 14 beeps after a shutter press. The card contained no new JPEG.

**Why 48 bytes mattered.** Build 3 requested just 48 more bytes of RAM than Build 2. In two simulated low-memory cases, that difference was enough for the Olympus JPEG encoder's 4,096-byte allocation to fail. The cause of the camera failure remains unconfirmed. The next five builds traced memory use, capture and saving on the C-2 itself.

### Five unreleased diagnostic builds

| Build | What it revealed |
| --- | --- |
| Diag1 | Measured heap use during still capture and mapped SDRAM in playback and shooting modes. |
| Diag2 | Tracked 97 candidate memory pages across mode changes. Even pages that stayed unchanged could still belong to Olympus. |
| Diag3 | Confirmed a circular JPEG staging buffer with 1 KiB alignment and asynchronous saving. Traced metering and ruled out the first RAW sample location for brightness testing. |
| Diag4 | Found two packed ten-bit fields whose samples changed with scene brightness. |
| Diag5 | Developed and tested a hybrid allocator in emulation. Found overlapping uses of the photo buffer in Olympus firmware. Red, green and blue shots also revealed the likely CMYG order at the sampled positions. |

**Diag3 caught the buffer wrapping around.** In a 12-shot camera test, Olympus queued 11 JPEGs before the first file closed. After two files closed, shot 12 reused the first address, `0x0130C800`, while the third file was still open. All 12 JPEGs were verified.

### EXS-Harness behind the discoveries

**EXS-Harness Standard V1.3** provided the SPARC execution and firmware analysis tools that became the foundation for **EXS-Harness Full V3.4**. Full made it possible to replay camera traces against original Olympus code and test memory allocation, SmartMedia access and firmware updates on a partial model of the C-2.

**Diag5 showed why an empty queue is no guarantee of free RAM.** The hybrid allocator successfully reserved and released 64 KiB and 32 KiB of simulated memory. In a separate replay, Olympus movie code wrote a 264-byte header inside both proposed regions at the end of the photo buffer, even with no stills queued. EXSpark continues to use the shared heap until it can reserve and release extra memory exclusively on the camera.

## Other potential EXSpark candidates

EXSpark's next target is the **Minolta DiMAGE X (model 2776)**. Its SPARC-based
architecture, AD9848 imaging front end, similar update screens and DscCalDi
service-tool family make it a promising relative of the C-2. Photographs from
both cameras also share the same layout for 43 standard EXIF entries and other
distinctive metadata and thumbnail conventions. These findings support a
shared software lineage, but DiMAGE X executable firmware has not yet been
compared and EXSpark has not been tested on it.

The **Nikon COOLPIX 2500 and 4500** are also strong candidates. Their examined
firmware shares the C-2's SPARC architecture and update-container conventions,
related GUI routines, and a 536-byte metadata writer that matches after
address normalization. Native display routines have been exercised offline.
This is direct evidence of shared code in the examined firmware revisions,
although it does not establish that the complete firmware is the same.

Other leads need more investigation:

- **Minolta DiMAGE Xi:** its repair guide calls for an adaptation of the
  original X adjustment program; shared firmware remains unconfirmed.
- **Nikon COOLPIX 995 and 4300:** diagnostic RAW and service similarities are
  promising; the 995 also has a documented SPARC-based architecture.
- **Nikon COOLPIX 2100, 700, 800, 880, 900, 950, 990, 3200, 3500, 3700,
  4100 and S6:** diagnostic RAW listings or service-protocol similarities
  provide early leads, with different evidence for each model.
- **Agfa ePhoto 780, 1280 and 1680; Epson PhotoPC, 500, 550 and 600;
  Olympus C-400L, C-400Z, C-410L, C-820L, C-840L, C-900 Zoom, C-1000L,
  C-1400L, C-700 Ultra Zoom, C-2100 Ultra Zoom, D-220L, D-320L, D-340L,
  D-400 Zoom, D-500L, D-600L, D-600 Zoom and E-100RS; Sanyo DSC-X300,
  VPC-G200, VPC-G200EX, VPC-G210 and IDC-1000ZE/ZEX/ZU; and Toshiba
  PDR-2:** early service-tool or serial-protocol leads that need individual
  hardware and firmware comparisons.

Together, the matching code, image output, service tools and hardware make a
shared codebase with model-specific branches a useful research hypothesis.
Each camera still needs its own display, input, storage and hardware bindings,
as well as independent validation. **These models are research candidates, not
confirmed EXSpark installations; the C-2 firmware is not interchangeable with
their firmware.**

## License and credits

EXSpark-authored code and tools use **GPL-2.0-only** with the
[Olympus firmware combination exception](LICENSE-EXCEPTION). Olympus firmware
remains separate third-party material; see [LICENSE](LICENSE), [NOTICE](NOTICE)
and [COPYRIGHT](COPYRIGHT).

Created by **[FamousMaslina](https://github.com/FamousMaslina)**.  
Vibecoded with GPT 6.1 Sol (Xhigh) and amazing Astra 6.3 (High). See [credits](CREDITS.md).

> **Technical note:** Checksums, patch maps and validation reports are in the
> [release files](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8)
> and [technical package](versions/fw-v2.2-build1-core-v0.8/). Earlier
> [NOR research](docs/NOR_FINDINGS.md) is documented separately. Firmware is
> experimental; DPOF saving is disabled and forced recovery is not established.
