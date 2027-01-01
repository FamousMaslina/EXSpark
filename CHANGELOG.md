# Changelog

## [Olympus C-720 Ultra Zoom V3.0 and Core V1.6](versions/c720uz-v3.0/RELEASE-NOTES.md) · 1 January 2027

- Run EXSLUA3 scripts from SmartMedia with the new Scripts tab and 81 HAL V1.3 calls. Includes a Python compiler and three examples for arithmetic, interval shooting and ISO bracketing.
- Tested Core V1.6 on the C-720UZ with V3.0 and V2.1, the C-2 with V3.3 and the DiMAGE Z2 with V1.1. Z2 V1.0 passed in emulation.

## [Olympus C-720 Ultra Zoom V2.1 and Core V1.5.1](versions/c720uz-v2.1/RELEASE-NOTES.md) · 1 January 2027

- Added ISO 80, Auto ISO limits, RAW exposure metadata, Flash shortcuts and Windows USB preview and control.
- Verified Core V1.5.1 on all three supported camera models.

## [Konica Minolta DiMAGE Z2 V1.1 and Core V1.5](versions/z2-v1.1/README.md) · 30 December 2026

- Restored EXSGUI, Quick ISO and live meter updates in the electronic viewfinder.
- Added independent ISO, autofocus and battery switches to the Display tab. The [AF label guide](README.md#what-the-z2-af-labels-mean) explains the standard and compact readouts.
- Kept Core V1.5 and existing SD card preferences. The new firmware was tested on a DiMAGE Z2.

## [Konica Minolta DiMAGE Z2 V1.0 and Core V1.5](versions/z2-v1.0/README.md) · 30 December 2026

- Open five EXSGUI tabs in live view on the rear LCD. Save standalone 12-bit RAW or RAW+JPEG with optional RAW exposure metadata.
- Select ISO 50–800, assign Quick ISO to Flash, set Auto ISO limits and use the Manual EV meter. The electronic viewfinder has a known display and control limitation.
- Core V1.5 also works with the Olympus C-720 Ultra Zoom V2.0 and C-2 V3.3.

## [C-2 / D-230 V3.3 and Core V1.4.1](versions/c2-v3.3/README.md) · 28 December 2026

- Unlock ISO 1600 on the C-2, up from the stock ISO 400 limit. Enable High ISO in EXSGUI to add six settings to the manual ISO picker.
- See the selected ISO on the exposure readout and in JPEG Exif. The EV meter responds to ISO changes in M.
- Share Core V1.4.1 with the C-720UZ running V2.0. That firmware also works with Core V1.4.

## [C-720 Ultra Zoom V2.0 and Core V1.4](versions/c720uz-v2.0/README.md) · 27 December 2026

- Select ISO 100–1600 or H-ISO 1800. Use the native manual exposure meter and keep the JPEG alongside the RAW.
- Adjust focus with fine or coarse steps, magnify the preview and highlight edges in red or white.
- Experimental JPEG Quality lets you request a starting quality for HQ or SHQ. Auto retains Olympus adaptive compression.
- Shared Core V1.4 works on the C-720UZ and C-2. C-2 firmware remains V3.2.

## [C-720 Ultra Zoom V1.0 and Core V1.3.1](versions/c720uz-v1.0/README.md) · 27 December 2026

- Save 10-bit RAW and JPEG from one exposure or keep RAW only. Set white balance from paper or seven Kelvin presets. Hold the shutter for BULB exposures up to 60 seconds.
- Assign tap, double tap and hold separately, including the Olympus ISO page. The live menu now fits eight rows.
- C-2 V3.2 uses the same Core file and retains its original program and V1.3-RC1 label.

## [Core V1.3 · C-2 V3.2 · C-720 Ultra Zoom V0.2](versions/core-v1.3/README.md) · 25 December 2026

- Both cameras use one EXC5 card file. HAL V1.1 exposes model-specific services.
- C-2 V3.2 adds manual focus, experimental AF choices and visualisation, custom WB and experimental FILM recipes to the stable line.
- C-720UZ V0.2 adds a live four-tab menu and a remappable rear Flash gesture. RAW remains enabled across shots until disabled or restarted.
- The [Windows USB monitor](tools/c720uz-usb/README.md) reads status and Flash contacts and supports rolling captures on C-720UZ V0.2.
- Release labels correspond to the camera-tested V3.2-RC4, V0.2-RC1 and V1.3-RC1 binaries. No reinstall is needed for those exact builds.

## [C-720 Ultra Zoom Firmware V0.1](versions/c720uz-fw-v0.1/README.md) · Prerelease · 24 December 2026

- EXSpark adds a second camera with independent firmware numbering. The C-720UZ runs V0.1 without a separate Core.
- Open the [leaf trigger](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.1) in playback to arm the next shot. The camera writes a 6,048,000-byte RAW to SmartMedia.
- The leaf trigger worked on a physical C-720UZ. The resulting RAW converted to DNG with all 3,024,000 samples intact.
- Convert the full 10-bit mosaic in [RAWSpark V0.3](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.3-b0015).
- Read the [compatibility and USB privacy warning](versions/c720uz-fw-v0.1/RELEASE-NOTES.md) before installation. The existing C-2 releases are unchanged.

## [Firmware V3.2-RC2 / Core V1.2-RC2-B3](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/README.md) · Prerelease · 23 December 2026

- Set white balance from paper, choose a preset or adjust gains and colour shifts in the new WB tab.
- Display the estimated autofocus check region during half-press.
- Use [RAWSpark V0.2.7 Build 0014](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.7-b0014) for RC2-B3 RAW files.
- White Paper worked on camera in B2. B3 adds Reset WB and the separate tab. Both builds were tested on a physical C-2.

## [Firmware V3.2-RC1 / Core V1.2-RC1](versions/fw-v3.2-rc1-core-v1.2-rc1/README.md) · Prerelease · 21 December 2026

- Choose a manual lens step in A, S and M. AUTO keeps autofocus. Olympus Infinity keeps its fixed position.
- Test Combined and Primary for Center and Spot AF research. Stock stays available and selected by default.
- Compare [two original MF140 Macro photographs](versions/fw-v3.2-rc1-core-v1.2-rc1/README.md#macro-samples) at approximately 7.7 and 9.8 cm.
- Convert RC1 RAW captures with [RAWSpark V0.2.6 Build 0013](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.6-b0013). Wait for SAVED before leaving playback to avoid the known SESSION ONLY issue.

## [Firmware V3.1 / Core V1.1](versions/fw-v3.1-core-v1.1/README.md) - 20 December 2026

- Tested together on the Olympus C-2 with solid results. The release Core displays V1.1-BUILD3.
- Check four sensor distributions after capture with RAW Histogram. Standard and Histogram saves preserve the original RAW samples.
- Keep existing scripts and settings. MISC contains Experimental Shutter Speeds, Memory Monitor, RAW Histogram and Debug Console.
- Load larger Cores in sections from SmartMedia. EXSAPI V1.0 provides a native C interface for graphics, controls, events, image processing and memory allocation.
- V3.1 also runs V1.0.1 and V1.0. Install V3.1 before using V1.1.

## [Firmware V3.0.1 / Core V1.0.1](versions/fw-v3.0.1-core-v1.0.1/RELEASE-NOTES.md) - 19 December 2026

- Load compatible format 3 Core updates from SmartMedia. Select experimental shutter speeds and memory monitoring in MISC.
- Show a battery percentage from Lua. The C-2 remained stable during photography with and without EXSpark features enabled.

## [Firmware V3.0 / Core V1.0](versions/fw-v3.0-core-v1.0/README.md) - 19 December 2026

- Run user-written Lua scripts in live view with fixed slots, a right column or custom coordinates.
- Save the selected script and feature settings, then load them automatically at startup.
- Reserve 512 KiB across shooting and playback. Use 96 KiB for graphics caches and optionally show the 416 KiB integrity check above other overlays.
- Shoot RAW + JPEG with AUTO, A, S, M, manual ISO, Exposure OSD and manual EV. Tested on a physical Olympus C-2.
- Keep single shots and the self-timer. Movie, Panorama, 2 in 1 and burst remain disabled.

## [Firmware V2.4 / Core V0.11](versions/fw-v2.4-core-v0.11/README.md) - 16 December 2026

- Switch between AUTO, A, S and M with UP. All four standard modes are fully camera-tested on an Olympus C-2.
- Choose ISO in every mode. Use the M-only half-press EV meter independently of the Exposure OSD.
- Add an optional Experimental Shutter Speeds setting. The extra speeds are off by default and have only been tested offline.
- Convert V0.11 RAW slots with [RAWSpark V0.1.2 Build 0004](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.1.2-b0004).

## [Firmware V2.3 Build 3 / Core V0.10](versions/fw-v2.3-build3-core-v0.10/README.md) - 15 December 2026

- Save up to four 10-bit CMYG RAW files alongside the Olympus JPEGs. The live badge shows the next slot. Confirm FLUSH RAW SLOTS only after backing up all captures.
- Select Auto, 100, 141, 200, 283 or 400 with DOWN in live still photography. ISO MAPPING starts on. Shooting digital zoom is disabled.
- Show current metered ISO in the Exposure OSD. Manual ISO and the display were used together on a physical C-2.
- Verify four camera pairs and compare the ISO 400 scene in the Olympus JPEG, two unedited RAWSpark DNG previews and a Lightroom edit.

## [Firmware V2.2 Build 1 / Core V0.8](versions/fw-v2.2-build1-core-v0.8/README.md) - 14 December 2026

- Add one-shot 10-bit CMYG RAW alongside the Olympus JPEG. A physical C-2 capture passed header and payload CRC checks and yielded 1,944,048 samples.
- Add an optional Exposure OSD for shutter speed, aperture and ISO during metering. Both menu settings reset to OFF on restart.
- Include a blank RAW slot and a host extractor for the original fields, ten-bit PGM files and grayscale preview. [RAWSpark](https://github.com/FamousMaslina/RAWSpark) converts the completed BIN to grayscale and experimental color DNGs.
- Require the matched firmware and Core. The stock update path stays intact. DPOF print-order saving remains disabled.

## Firmware V1.4.2 / Core V0.2.2 - 11 December 2026

- Add the black message and full-screen SCRIPTS / FEATURES / EXIT navigator.
- Keep menu layout, rendering and file-list policy in the SmartMedia Core; checkmarks are RAM-only and do not execute scripts or features.
- Firmware V1.4.2 preserves successful MCU receive status and completes the stock message path after GUI-owned buttons, correcting the earlier GUI input hang.
- Core V0.2.2 corrects physical LEFT/RIGHT category navigation without another firmware flash. Its compiled delta from V0.2.1 is 10 bytes including the label and CRC fields.
- Camera observation: on 11 December 2026 the owner confirmed Core V0.2.2 works perfectly and its GUI buttons are correct with Firmware V1.4.2. Exact timing, mode-by-mode traces and physical restoration are not claimed.
- Preserve stock updater/dependencies, DPOF reader, original header fields and ABI 1. DPOF saving remains disabled.
- Include exact component hashes, source, patch maps, reproduction tools, offline results and separate camera observations. Historical release folders remain unchanged.

## Firmware V1.3.1 / Core V0.1.1 - 10 December 2026

- Correct UP-end routing in the firmware bridge, so releasing UP does not close a reopened panel.
- Emit one toggle per UP gesture; ignore repeated start notifications during a hold.
- Keep Core V0.1.1 and its stable panel byte-for-byte unchanged. No new core version.
- Reuse the existing state word and hook sites; DPOF bridge grows by 64 bytes.
- Native input checks, 34 loader cases, patch audits, repeat build and modeled stock restoration pass.
- Owner feedback: “its perfect.”; detailed mode-by-mode traces and physical restoration are not claimed.
- Preserve the original C2-EXSPARK-LOADER-V1.1 package and publish it under the canonical independent Firmware V1.3.1 label.

## V0.1.1 - 10 December 2026

- Add the C-2 loader firmware, matching launcher JPEG and SmartMedia Core V0.1.1.
- The loader firmware was developed for Core V0.1 and supports the ABI-compatible V0.1.1 core.
- Camera test: the panel is stable and opens automatically; UP hides it, but reopening requires holding UP.
- Preserve the stock updater path; DPOF print-order saving remains disabled.
- Keep the V0.1 dumper and its camera evidence as a separate historical release.

## V0.1 - 9 December 2026

- First working C-2 SR973 Global v973u-75 RAM + NOR preservation firmware.
- One marked JPEG triggers a live 512 KiB RAM dump and 96 KiB NOR preservation.
- Preallocated FAT12/16 files, checked allocations, per-sector readback and CRC32s.
- A unique prepared session and completion record distinguish success from placeholders.
- Once-per-power-cycle attempt, deferred until the selected JPEG closes.
- DPOF print-order saving disabled; stock updater and shared driver bytes retained.
- Successful dump and ordinary photography reported by the project owner.
- Standalone source/build/usage repository; exact camera-tested image retained.

Full 8 MiB RAM dumping and the later card-loaded EXSpark core are outside the V0.1 dumper.
