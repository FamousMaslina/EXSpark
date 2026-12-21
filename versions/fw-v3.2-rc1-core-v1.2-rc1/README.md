# EXSpark Firmware V3.2-RC1 and Core V1.2-RC1

**Prerelease for the Olympus C-2 / D-230, Global SR973 v973u-75 only.** Both files are required for focus control. [Download RC1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc1-core-v1.2-rc1) · [Installation and hashes](RELEASE-NOTES.md#installing-the-pair) · [Stable V3.1 + V1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1)

## Focus controls

Open the marked launcher in playback, then press **OK/MENU**. The tab order is **Features · AF · Scripts · Misc**. Use Left and Right for tabs, Up and Down for rows and OK to select. Wait for **SAVED** before leaving playback.

| AF tab | M mode with MF selected |
| :---: | :---: |
| ![AF score and Manual Focus choices](evidence/af.png) | ![Manual exposure with MF116 highlighted](evidence/m-edit.png) |

*Screen previews from emulation.*

### Manual focus

Switch **Manual Focus** on in the AF tab. In live view, use Up to cycle modes. Left and Right select a field. Press OK to edit, adjust with Left and Right, then press OK to commit. A rapid double OK retains the Olympus shortcut and undoes the tentative change. Down opens the ISO selector.

| EXSpark mode | Fields with MF enabled |
| --- | --- |
| AUTO | AF only |
| A | Aperture and MF |
| S | Shutter and MF |
| M | Aperture, shutter and MF |

The committed step takes effect at half-press or a direct shutter press. Changing the number alone leaves the lens still. Release before trying another setting. Turn MF off to restore the previous controls. Olympus Infinity always stays fixed.

**MF140 is a motor step.** The tested camera gives MF100–116 in normal focus and MF108–140 in Macro. Steps increase toward close focus and depend on factory calibration. The two ranges remember separate positions during the session and start at their midpoints after restart. With MF active, R1–R4 identifies the armed RAW slot.

## Macro samples

| About 7.7 cm · 1/20 s | About 9.8 cm · 1/15 s |
| :---: | :---: |
| [![MF140 at 7.7 cm, showing the woven ribbon](samples/MF140-7.7cm.JPG)](samples/MF140-7.7cm.JPG) | [![MF140 at 9.8 cm, showing sharper ribbon threads](samples/MF140-9.8cm.JPG)](samples/MF140-9.8cm.JPG) |

Both are original Olympus C-2 JPEGs at MF140, f/2.8 and ISO 100. Distances are approximate and measured to the ribbon. Open either image for the full 1600 × 1200 frame.

The closer photo shows usable weave about **2 cm inside** the [10 cm Macro AF specification](https://upload.cyfrowe.pl/cyfrowe/instrukcje/aparaty/olympus/instrukcja_olympus_c2_en.pdf#page=14). The yellow-to-blue edge on the front ribbon measures about 4.4 pixels at 7.7 cm and 2.6 pixels at 9.8 cm. Smaller means crisper. The 9.8 cm shot still has the sharper edge after accounting for magnification. This was a curved subject and both shots used MF. The experiment establishes neither a new autofocus limit nor additional mechanical travel.

## Center and Spot AF testing

Choose one score policy. The MF switch is independent.

| Menu choice | What changes |
| --- | --- |
| Stock | Original Olympus selection, the default |
| Combined | Center AF experiment. Skips early primary selection and evaluates the combined contrast score. |
| Primary | Spot AF experiment. Uses the first score alone. A rejected peak follows the native fallback without widening to Combined. |

The combined score includes the primary contribution. The optical areas remain unverified. No new box, crosshair or focus confirmation is drawn. A score code alone cannot establish which subject was sharp.

A [camera test](evidence/camera.json) covered 41 distinct manual positions. Across four final shots, Combined selected 112 in Macro and Auto. Primary selected 111 in Auto and Macro. No crashes were reported, and stability was described as comparable to the original Olympus firmware. The installed firmware was identified by the staged package, without a flash readback.

## Known limitations

- **SESSION ONLY** can appear if a settings write is interrupted before verification. Further changes can work until shutdown without being saved. Restart and reselect the settings, then wait for **SAVED**. This sequence reproduced the symptom in emulation. Two later settings saves were verified from camera files.
- Keep existing scripts, settings and RAW slots. Back up captures before flushing or reusing slots. Use [RAWSpark V0.2.6 Build 0013](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.6-b0013) for RC1 producer `26CBEA16`. Standard and Histogram saves were tested with emulated RC1 inputs. Physical RC1 RAW verification remains open.
- DPOF print-order writing, shooting digital zoom, burst, Movie recording and playback, Panorama and 2 in 1 remain disabled. The optional experimental 4 s setting is a request. Timing on the camera is unverified.

## Fresh card

Start with a backed-up card prepared for this camera. Use FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Leave space for Olympus JPEGs.

1. Get the [V3.0 release ZIP](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) for its [card resources](../fw-v3.0-core-v1.0/card). Use the marked launcher `DCIM/100OLYMP/P7100009.JPG`, `EXSPARK/BOOT.INI`, `EXS0.CFG`, `EXS1.CFG`, the four blank RAW files and any desired script pairs. Skip the older firmware and Core. Never replace existing captures with blank files.
2. Follow the [RC1 installation steps](RELEASE-NOTES.md#installing-the-pair). The four root files `RAW0001.BIN` through `RAW0004.BIN` must each be contiguous and 2,464,256 bytes long.
3. For battery percentage, copy both [BATTERY.LUA](examples/SCRIPTS/BATTERY.LUA) and [BATTERY.LBC](examples/SCRIPTS/BATTERY.LBC) into `SCRIPTS`. Enable Lua in FEATURES, select BATTERY in SCRIPTS and wait for SAVED.

## Implementation and offline checks

The [scan gates](source/fw-v3.2-rc1/raw.S) preserve the Olympus calibration and motor sequence. Five new instruction sites at `0x52ED8`, `0x5F998`, `0x5D1EC`, `0x5D7F4` and `0x5D97C` route the still request, latch the selected score and control early, final and rejected decisions. MF returns through the existing fixed-position writer. The optional AF1 service uses the previously cleared loader header. The seven Core banks retain the 8,704-byte active window and the 14,647-byte heap request.

The [offline regression](evidence/regression.json) passed 22 groups. [Focus fixtures](evidence/focus.json) covered 113 cases with synthetic measurements. [Loader checks](evidence/banks.json) included both format 3 Cores and public V1.1 Build3. The [patch audit](evidence/audit.json) checked 141 spans and the [update model](evidence/updater.json) exercised installation and exact stock restoration. No model guarantees physical recovery.

- [Core input](source/core-v1.2-rc1/core.c) · [Menu rendering](source/core-v1.2-rc1/menu.c) · [EXSAPI headers](source/core-v1.2-rc1/sdk)
- [Lua guide](../fw-v3.0-core-v1.0/SCRIPTING.md) · [Script compiler](tools/prepare_card.py)
- Use the [matching EXR1 extractor](tools/raw.py) with a local copy. Run `python -B tools/raw.py extract RAW0001.BIN output-1` from this folder.

## Rebuild

From the repository root on Windows, use Python 3 and the Gaisler SPARC BCC 2.3.1 GCC toolchain. Supply its bin directory and a fresh output folder under `work`. The build reads the repository's Global v973u-75 reference and rebuilds the legacy helper sections before the release Core.

~~~powershell
python -B versions/fw-v3.2-rc1-core-v1.2-rc1/tools/rebuild.py --toolchain C:\tools\sparc-bcc-2.3.1-gcc\bin --out work\rebuild-v32-rc1
~~~

The [rebuild tool](tools/rebuild.py) checks the patch map and requires byte-identical firmware and Core files. The helper Core under `fixed` is an intermediate build. Use the release [CORE.BIN](card/EXSPARK/CORE/CORE.BIN) for the camera.

[Manifest](MANIFEST.json) · [Patch map](patch-map.json) · [License](LICENSE) · [Additional permission](LICENSE-EXCEPTION) · [Third-party notice](NOTICE)
