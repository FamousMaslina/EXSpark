<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

# EXSpark - Custom Firmware for modding old Olympus cameras

Custom firmware for classic Olympus cameras, with a native core loaded from
SmartMedia. The current build targets the **Olympus C-2 / SR973 with Global
v973u-75**.

## Current versions

| Component | Version |
| --- | --- |
| EXSpark Firmware | **V1.3.1** |
| EXSpark Core | **V0.1.1** |

**[Download the latest release](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1)**

## How it works

A small firmware bridge connects the camera to EXSpark on the card. Open the
launcher JPEG in playback: after the image finishes loading, the bridge loads
`EXSPARK/CORE/CORE.BIN` into RAM and opens the EXSpark panel.

Tap **UP** to hide or reopen the panel. Holding the button produces one toggle.
The core stays resident until power-off while ordinary playback remains
available.

The menu's text, layout and display behavior live in the card core. Compatible
core updates need only a replacement `CORE.BIN` and a restart. Firmware and core
versions are tracked independently.

## Get started

> [!WARNING]
> **Installing EXSpark requires a full firmware update.**
> Reversibility (restoring the original firmware) **has not been tested on real hardware**.

Install the firmware using the [release instructions](versions/fw-v1.3.1/README.md).
For everyday use, the card needs:

- `EXSPARK/CORE/CORE.BIN`
- The supplied launcher JPEG in a normal camera photo directory

The current core provides a basic EXSpark panel with its version, load status
and UP-button control.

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
| 10 Dec 2026 | [Firmware V1.3.1 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) |
| 10 Dec 2026 | [Firmware V1.3 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) |
| 9 Dec 2026 | [RAM + NOR Dumper V0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) |

## License and credits

EXSpark-authored code and tools use **GPL-2.0-only** with the
[Olympus firmware combination exception](LICENSE-EXCEPTION). Olympus firmware
remains separate third-party material; see [LICENSE](LICENSE), [NOTICE](NOTICE)
and [COPYRIGHT](COPYRIGHT).

Created by **[FamousMaslina](https://github.com/FamousMaslina)**.  
Vibecoded with GPT 6.1 Sol (Xhigh). See [credits](CREDITS.md).

> **Technical note:** Checksums, patch maps and validation reports are in the
> [release files](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1)
> and [technical package](versions/fw-v1.3.1/loader/). Earlier
> [NOR research](docs/NOR_FINDINGS.md) is documented separately. Firmware is
> experimental; DPOF saving is disabled and forced recovery is not established.
