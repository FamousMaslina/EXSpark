# EXSpark Firmware V2.2 Build 1 + Core V0.8

**Camera tested · Olympus C-2 / SR973 Global v973u-75 · 14 December 2026**

- **10-bit CMYG RAW** saves both packed sensor fields to SmartMedia alongside the normal Olympus JPEG. RAW arms one shot at a time.
- **Exposure OSD** displays shutter speed, aperture and ISO while you half-press the shutter.

| Olympus JPEG | 10-bit CMYG RAW · grayscale preview |
| :---: | :---: |
| ![Camera JPEG of a laptop](preview/jpeg.png) | ![The same exposure decoded from the packed RAW fields](preview/raw.png) |

The same exposure produced a 1,600 × 1,200 JPEG and 1,944,048 packed ten-bit samples. The RAW view uses provisional A-first interleaving. The [camera report](evidence/camera.json) records the verified capture. Exact physical row order and crop remain open.

**Both settings reset to OFF when the camera restarts.**

**RAW to DNG** · [RAWSpark](https://github.com/FamousMaslina/RAWSpark) converts a local copy of `RAW0001.BIN` to grayscale or experimental color DNG. [Compare both examples](https://github.com/FamousMaslina/RAWSpark#one-exposure-two-dngs) from the camera test above.

## Installation

Download the [combined ZIP](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) and verify it against SHA256SUMS.txt. The camera must be an Olympus C-2 / SR973 running Global v973u-75. Other models and regions are untested. The displayed Olympus version stays the same after installation.

| Component | SHA-256 |
| --- | --- |
| Firmware V2.2 Build 1 | `c91a58cca18035b014dafd5fc1286c7283e453cfdf1e1c9ae9b00a7b09298326` |
| Core V0.8 | `73642f708ccc02b1ff1634e620cb29110a533843bea1262259c14c3e98ae0cd1` |

> [!WARNING]
> Use reliable power and a healthy, backed-up SmartMedia card. Never interrupt rewriting. A failed update can leave the camera unusable. DPOF print-order saving remains disabled.

1. **Install Firmware V2.2 Build 1 first.** Earlier firmware, including V2.2 Diag5, lacks the paired capture callback. If Build 1 is already installed, skip to step 3.
2. Place the supplied `Firmware/firmware.bin` at that path on the card. Safely eject and insert the card with the camera off. Start in playback with the lens cover closed. Follow the normal Olympus update procedure. After rewriting completes, decline a repeat, power off and remove the update file from the operating card.
3. With the camera off, copy the contents of `card/` to the root of the operating card. Back up any files with matching names first. Keep the launcher JPEG unchanged. The four paths are listed below.
4. For RAW, use a healthy FAT12 or FAT16 volume with two matching FATs and clusters of at least four 512-byte sectors. The empty slot needs 2,464,256 bytes in one contiguous chain. Leave space for the JPEG too. The camera checks the slot before writing and refuses a filled or fragmented one.

| Card path | Purpose |
| --- | --- |
| `EXSPARK/CORE/CORE.BIN` | Core V0.8 |
| `EXSPARK/BOOT.INI` | Startup configuration |
| `DCIM/100OLYMP/P7100009.JPG` | Playback launcher |
| `RAW0001.BIN` | Empty one-shot RAW slot |

### Preparing the card from a Git checkout

The combined release ZIP contains all four card files. The source checkout keeps only the Core and BOOT.INI in this version's card folder. For a checkout, use the [unchanged public launcher](https://github.com/FamousMaslina/EXSpark/raw/fw-v1.4.2-core-v0.2.2/versions/fw-v1.4.2-core-v0.2.2/trigger/P7100009.JPG) and run `python -B tools/raw.py blank RAW0001.BIN` in the version directory on the PC to create a fresh slot. Use the paths in the table above.

## Controls

Open P7100009.JPG in playback. Tap **UP** to show or hide the welcome panel. Confirm **CORE V0.8** and **CORE READY**. Press **OK/MENU** to enter the menu. Use **UP/DOWN** to select RAW or EXPOSURE and **OK** to toggle it. Press **DISPLAY** to close.

For one still, select **RAW → ONE SHOT**. Return to shooting, half-press to meter and take a single picture. RAW transfers before JPEG encoding, so the camera may pause. Leave the power and card in place until writing finishes. Check the JPEG in playback and the RAW status in EXSpark. RAW disarms after one attempt.

Copy the slot and the JPEG to a computer. [Verify and extract the RAW](RAW.md) before replacing the slot on the card with a fresh blank. Keep any interrupted file for inspection. The host tool creates two ten-bit PGM planes, the original packed fields and a grayscale preview.

## Validation and source

The physical test verified one RAW and JPEG pair, including both CRCs and matching exposure values. The Core matched its release hash. Installed firmware was not read back. The [metering tests](evidence/compat.json) exercised the Exposure OSD offline. The capture files alone cannot confirm what appeared on the LCD.

[Patch map](patch-map.json) · [Stock comparison](evidence/contract.json) · [Modeled update and rollback](evidence/updater/checks.json) · [RAW tests](evidence/raw-results.json) · [Source reproduction](evidence/reproduction.json)

The original updater remains available. Normal stock rollback was camera tested with an earlier setup. Forced recovery is unverified. Hybrid memory remains P0. This release requests 16,319 bytes from the original shared heap and uses no extra camera memory.

To rebuild from a full EXSpark checkout on Windows, use Python 3 and the Gaisler BCC2 2.3.1 SPARC toolchain. From the repository root, choose a new output directory under work/.

```powershell
python -B versions/fw-v2.2-build1-core-v0.8/tools/rebuild.py --toolchain C:\path\to\bcc\bin --out work\raw-build
```

[EXSpark source](source/) is covered by the [project license](LICENSE) and [exception](LICENSE-EXCEPTION). See [NOTICE](NOTICE) for third-party firmware.
