**Manual focus for the Olympus C-2 / D-230** · This prerelease adds an AF tab, manual lens steps in A, S and M, and Center and Spot AF experiments. **Both RC1 files are required.** Camera testing covered 41 lens positions with zero reported crashes. Stability was described as comparable to stock Olympus firmware.

## Macro at MF140

Manual focus resolved the ribbon weave at about **7.7 cm**, roughly **2 cm inside** the [documented 10 cm Macro autofocus limit](https://upload.cyfrowe.pl/cyfrowe/instrukcje/aparaty/olympus/instrukcja_olympus_c2_en.pdf#page=14). The front ribbon is sharper at 9.8 cm. Both photographs use existing Olympus lens travel. The exact nearest usable distance remains unverified.

| [7.7 cm · 1/20 s](samples/MF140-7.7cm.JPG) | [9.8 cm · 1/15 s](samples/MF140-9.8cm.JPG) |
| :---: | :---: |
| ![Closer view of the woven ribbon](samples/MF140-7.7cm.JPG) | ![Sharper ribbon threads at 9.8 cm](samples/MF140-9.8cm.JPG) |

Original 1600 × 1200 camera JPEGs, f/2.8 and ISO 100. Distances are approximate and measured to the ribbon.

## Using the AF tab

- **Manual Focus** starts off. Enable it and use Left and Right to select aperture, shutter or MF as available. Press OK to edit, adjust with Left and Right, then press OK to commit. The step takes effect at half-press or a direct shutter press. AUTO retains autofocus. Olympus Infinity stays fixed.
- **Stock** keeps the original autofocus decision. **Combined** tests a wider central response for Center AF. **Primary** tests a narrower response for Spot AF. The actual boundaries are still unknown. One four-shot comparison gave 112 in both ranges for Combined and 111 in both for Primary.
- Wait for **SAVED** before leaving playback. Interrupting settings verification can leave subsequent changes at **SESSION ONLY**. Restart, reselect the settings and wait for confirmation.
- [RAWSpark V0.2.6 Build 0013](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.6-b0013) reads RC1 RAW files with producer CRC `26CBEA16`. RAW validation for this pair used emulated captures. Back up completed BIN files and matching JPEGs before flushing or reusing slots.

## Installing the pair

**Global SR973 v973u-75 only.** Back up the entire SmartMedia card and use reliable power. Interrupted programming can leave a camera unusable. Normal stock rollback worked on an earlier build. Forced recovery remains unverified.

1. If V3.2-RC1 is already installed, skip the firmware update. Otherwise place `firmware.bin` at `Firmware/firmware.bin` on the card. Safely eject it, insert it with the camera off, and start in playback with the lens cover closed. Follow the normal Olympus update prompts. Leave the card and power in place until writing completes. Decline any repeat update and power down. Remove the update file if it remains.
2. With the camera off, put `CORE.BIN` at `EXSPARK/CORE/CORE.BIN`. Preserve existing settings, launcher, scripts, photos and RAW files. For an empty card, follow the [fresh card instructions](README.md#fresh-card).
3. Open the marked launcher in playback and press **OK/MENU**. The tab order is **Features · AF · Scripts · Misc**.

DPOF print-order writing, shooting digital zoom, burst, Movie recording and playback, Panorama and 2 in 1 remain disabled.

[Controls and rebuild guide](README.md) · [Patch map](patch-map.json) · [Stable V3.1 and V1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1)

## SHA-256

| Download | SHA-256 |
| --- | --- |
| Firmware V3.2-RC1 · `firmware.bin` | `d40ca995facaceadb7b01aab3c2cf18bfb9b7f1d2b336cd32167ee794d2fa4d0` |
| Core V1.2-RC1 · `CORE.BIN` | `f4aa490a4482e5a95fbb0e25332fdd7e15728a2dc661ad4b285486103ce1d345` |
