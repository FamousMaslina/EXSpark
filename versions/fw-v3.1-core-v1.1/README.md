# EXSpark Firmware V3.1 and Core V1.1

**Tested together on an Olympus C-2. The pair was solid in camera use.** Core V1.1 displays `V1.1-BUILD3`. Both files match the tested release build.

[Download the pair](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) · [Installation and checksums](RELEASE-NOTES.md) · [Compatibility chart](../../README.md#firmware-and-core-compatibility) · [RAWSpark for Windows](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.5-b0011)

## Shooting

Use **UP** in live view for AUTO, A, S or M and **DOWN** for manual ISO. Half-press to read exposure information. The manual EV meter, normal single shooting, self-timer, stock JPEGs, playback, Lua overlays and saved preferences continue from V3.0.x. Turn on RAW in FEATURES for a second, 10-bit file alongside each JPEG.

| MISC | RAW Histogram |
| :---: | :---: |
| <img src="evidence/misc.png" width="420" alt="MISC with four controls"> | <img src="evidence/histogram.png" width="420" alt="Four sample distributions from a simulated RAW capture"> |

*Screen previews from emulation. The right panel uses synthetic sensor samples.*

**RAW Histogram** shows the last verified RAW capture of the session in playback. Each graph counts values from one phase of the four-filter mosaic. Dark samples are on the left and bright samples on the right. The graphs use sensor codes, so the right edge alone cannot establish calibrated highlight clipping. **Debug Console** uses the same display area and takes precedence. A still publication message alone does not confirm a RAW save.

The badge shows the next candidate. If the contents of a released slot no longer match its header, Core skips it before writing and checks another candidate. Back up captures before **FLUSH RAW SLOTS**. Flush releases completed files and cannot repair interrupted data. This build saves the original RAW only.

## Fresh card

Start with a backed-up card prepared for this camera. Use FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Leave space for Olympus JPEGs.

1. Get the [V3.0 release ZIP](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) for its [card resources](../fw-v3.0-core-v1.0/card). Use the marked launcher `DCIM/100OLYMP/P7100009.JPG`, `EXSPARK/BOOT.INI`, `EXS0.CFG`, `EXS1.CFG`, the four blank RAW files and any desired script pairs. Skip the older firmware and Core. Never replace existing captures with blank files.
2. Follow the [V3.1 installation steps](RELEASE-NOTES.md#installing-the-pair). The four root files `RAW0001.BIN` through `RAW0004.BIN` must each be contiguous and 2,464,256 bytes long.
3. For battery percentage, copy both [BATTERY.LUA](examples/SCRIPTS/BATTERY.LUA) and [BATTERY.LBC](examples/SCRIPTS/BATTERY.LBC) into `SCRIPTS`. Enable Lua in FEATURES, select BATTERY in SCRIPTS and wait for SAVED.

## For developers

Firmware V3.1 supports the existing format 3 and the new format 4. A format 4 Core can contain up to 24 sections. The firmware validates the selected section and loads it into an 8,704-byte execution window. Core V1.1 has six sections. The original Olympus updater and the 14,647-byte shared heap request remain unchanged.

The 512 KiB partition holds 39 KiB for the Core file, 100 KiB for display storage and 32 KiB for optional memory checks. The [allocator exercise](evidence/api.json) measured 341 KiB free before application allocations in emulation. Physical timing and continuous isolation from camera hardware remain unverified.

- [EXSAPI V1.0 headers](source/core-v1.1-build3/sdk) provide native C interfaces. See the [panel example](source/core-v1.1-build3/examples/panel.c) and [sequence example](source/core-v1.1-build3/examples/sequence.c). Check capabilities at runtime. Native applications currently compile into Core.
- Existing Lua scripts keep the same language, 384-byte source and compiled limits, and 40-instruction limit. Use [prepare_card.py](tools/prepare_card.py) on a local card layout after editing a script. Copy the matching source and compiled cache together.
- The [EXR1 extractor](tools/raw.py) reads completed files from this release. Run `python -B tools/raw.py extract RAW0001.BIN output-1` on a local copy. RAWSpark supports multiple Core versions.
- The [direct-write test](evidence/direct.json) checked both standard RAW and Histogram with the same original samples preserved in each capture. [Slot tests](evidence/slots.json), [loader](evidence/banks.json), [settings](evidence/apps.json) and [battery checks](evidence/battery.json) used emulation. They are separate from the camera stability report.

## Rebuild

From the repository root on Windows, use Python 3 and the Gaisler SPARC BCC 2.3.1 GCC toolchain. Supply its bin directory and a fresh output folder under `work`. The build reads the repository's Global v973u-75 reference and rebuilds the legacy helper sections before the release Core.

~~~powershell
python -B versions/fw-v3.1-core-v1.1/tools/rebuild.py --toolchain C:\tools\sparc-bcc-2.3.1-gcc\bin --out work\rebuild-v31
~~~

The [rebuild tool](tools/rebuild.py) checks the patch map and requires byte-identical firmware and Core files. The helper Core under `fixed` is an intermediate build. Use the release [CORE.BIN](card/EXSPARK/CORE/CORE.BIN) for the camera.

[Manifest](MANIFEST.json) · [Patch map](patch-map.json) · [License](LICENSE) · [Additional permission](LICENSE-EXCEPTION) · [Third-party notice](NOTICE)
