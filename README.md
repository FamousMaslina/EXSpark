<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

# EXSpark - Custom Firmware for modding old Olympus cameras

Custom firmware for classic Olympus cameras, with a native core loaded from
SmartMedia. The current build targets the **Olympus C-2 / SR973 with Global
v973u-75**.

## Current versions

| Component | Version |
| --- | --- |
| EXSpark Firmware | **V1.4.2** |
| EXSpark Core | **V0.2.2** |

**[Download Firmware V1.4.2 + Core V0.2.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2)**

Firmware V1.4.2 with Core V0.2.2 is camera-confirmed working. The owner
reports that the Core works perfectly and the GUI buttons are correct.
Offline regression and exact source reproduction also pass. Firmware and Core are versioned
independently. See [exact hashes and validation](versions/fw-v1.4.2-core-v0.2.2/README.md).

## How it works

A small firmware bridge connects the camera to EXSpark on the card. Open the
launcher JPEG in playback: after the image finishes loading, the bridge loads
`EXSPARK/CORE/CORE.BIN` into RAM and opens the black EXSpark message.

Tap **UP** to hide or reopen the message. **OK/MENU** opens the full-screen
navigator when the message is visible.

| Button | Navigator action |
| --- | --- |
| RIGHT / LEFT | Move between SCRIPTS, FEATURES and EXIT, with wrapping |
| UP / DOWN | Select a file in the current category |
| OK/MENU | Toggle a checkmark; close when EXIT is selected |
| DISPLAY | Close the GUI with one press |

SCRIPTS lists regular files under `EXSPARK/SCRIPTS`; FEATURES lists regular
files under `EXSPARK/CORE`, excluding CORE.BIN. Up to 32 short-name entries per
category are supported. Checkmarks stay in RAM until power-off. **Scripts and
features are listed only; they are not executed.**

The menu's text, layout and display behavior live in the card core. Compatible
core updates need only a replacement `CORE.BIN` and a restart. Firmware and core
versions are tracked independently.

## Get started

> [!WARNING]
> **First installation or upgrading older firmware requires Firmware V1.4.2.**
> Returning to the original Olympus Global v973u-75 firmware **has been tested
> successfully on the owner's physical C-2** (12 December 2026).

To return to stock, use the
[original Olympus Global v973u-75 firmware](<fw/OLYMPUS_C-2/C-2/Firmware v973u-75/Firmware.bin>)
with the camera's normal updater. This hardware-tested rollback requires a camera
that can reach the updater; forced recovery remains unverified.

If Firmware V1.4.2 is already installed, switch the camera off, replace only
`EXSPARK/CORE/CORE.BIN` and restart. **No firmware flash is needed for this Core update.**

For a new installation, use the [current install guide](docs/NAVIGATOR.md).
For everyday use, the card needs:

- `EXSPARK/CORE/CORE.BIN`
- The supplied launcher JPEG in a normal camera photo directory
- `EXSPARK/SCRIPTS/` when adding files for the SCRIPTS list

The menu, rendering and directory policy live on SmartMedia. The firmware
supplies loading and stock services. The original Olympus updater is preserved;
DPOF print-order saving remains disabled.

## Research roadmap

- Custom menus and exposure OSD with the future `exsapi` interface
- Manual ISO/gain, shutter and supported aperture controls
- Manual and priority exposure modes, plus bracketing
- RAW capture to SmartMedia
- Lua automation and persistent preferences

These are research goals; hardware support and implementation are still being
explored.

## Update log

| Date | Release |
| --- | --- |
| 11 Dec 2026 | [Firmware V1.4.2 / Core V0.2.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2) - navigator and Core-only direction correction |
| 10 Dec 2026 | [Firmware V1.3.1 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) |
| 10 Dec 2026 | [Firmware V1.3 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) |
| 9 Dec 2026 | [RAM + NOR Dumper V0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) |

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
Vibecoded with GPT 6.1 Sol (Xhigh). See [credits](CREDITS.md).

> **Technical note:** Checksums, patch maps and validation reports are in the
> [release files](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2)
> and [technical package](versions/fw-v1.4.2-core-v0.2.2/). Earlier
> [NOR research](docs/NOR_FINDINGS.md) is documented separately. Firmware is
> experimental; DPOF saving is disabled and forced recovery is not established.
