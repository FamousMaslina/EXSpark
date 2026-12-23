# EXSpark Firmware V3.2-RC2 and Core V1.2-RC2-B3

**Olympus C-2 / D-230 Global SR973 v973u-75 only.** [Downloads](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc2-core-v1.2-rc2-b3) · [Installation and checksums](RELEASE-NOTES.md#installing-the-pair) · [Full photography guide](../../README.md#photography-features)

Open the marked launcher photo in playback and press OK/MENU. Use Left/Right for tabs, Up/Down for rows and OK to select. Wait for SAVED before leaving. If the camera displays SESSION ONLY, restart and reselect the settings.

## AF Visualization

In RC2, enable **AF → AF Visualization**. It starts off. Half-press and hold the shutter through a successful autofocus scan. A small green outline indicates **Primary**, a larger one indicates **Combined**, and Stock can show either. Release to clear it.

The outline estimates the central check area. It cannot pinpoint the subject. It stays hidden during manual focus, Infinity, warnings, fallback decisions, or when a fresh result or space for the outline is unavailable. A quick full press can finish before the box becomes visible.

## White balance

The RC2-B3 menu runs **Features → AF → WB → Scripts → Misc**. Earlier RC2 builds kept white balance in Features.

| WB control | What it does |
| --- | --- |
| White Balance | **Stock** follows the Olympus setting. **Manual** recalls your EXSpark gains. |
| Red Gain and Blue Gain | Adjust each from 128 to 511. Press OK to edit, Left/Right for one step, Up/Down for ten and OK to apply. DISPLAY discards the edit and closes the menu. |
| Amber / Blue and Green / Magenta | Shift up to nine steps either way on each axis. Each step changes the relevant gains by four. |
| Load WB Preset | Select BASE or WB 1–5 with Left/Right and confirm with OK. Loading a preset clears both shifts. WB 5 is experimental. |
| White Paper | Take a one-shot reference from the centre of live view. |
| Reset WB | Return control to Olympus and clear EXSpark colour adjustments. |

Changing a gain or shift selects Manual. The gain rows show values before shifts. The camera can retain its original WB label in EXIF. EXSpark does not estimate colour temperature in Kelvin.

#### Set a white reference

1. Enable **White Paper** and return to still live view normally. Switch it off before use to cancel.
2. Fill the centre with evenly lit white paper under the same light as your subject. Avoid glare and deep shadows.
3. Press **OK** once at the cross and **[SET WB]**. Hold still during **READING**.
4. **WB SET** applies both gains immediately and clears both shifts. **WB FAILED** keeps the previous values. Either result disarms White Paper.
5. Return to playback and wait for **SAVED** to keep the result after power-off.

#### Reset WB

Choose **Reset WB**, press **OK**, then **Down → Yes → OK**. Wait for **SAVED**. The prompt defaults to No. Closing the menu or changing tabs cancels the reset.

Reset turns off White Paper, restores both inactive manual gains to 256 and clears the shifts. It preserves the Olympus WB selection, factory calibration, AF settings, scripts and RAW slots.

## Compatibility and checks

Use [RAWSpark V0.2.7 Build 0014](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.7-b0014) for B3 RAW files. To unpack a copy independently, run `python -B tools/raw.py extract RAW0001.BIN output-1` from this folder. [Lua guide](../fw-v3.0-core-v1.0/SCRIPTING.md) · [Script compiler](tools/prepare_card.py)

The firmware retains the 14,647-byte shared heap request and 512 KiB partition. B3 uses eight banks in an 8,704-byte active window. Safe startup ignores saved WB and focus overrides. [Offline checks](evidence/checks.json) include simulated storage and sensor input. Some inherited fixtures identify Full 3.5. The tests ran on EXS-Harness Full 3.6. B3 awaits camera testing. The installed camera firmware hash was never read back.

## Fresh card

Start with a backed-up card prepared for this camera. Use FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Leave space for Olympus JPEGs.

1. Get the [V3.0 release ZIP](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) for its [card resources](../fw-v3.0-core-v1.0/card). Use the marked launcher `DCIM/100OLYMP/P7100009.JPG`, `EXSPARK/BOOT.INI`, `EXS0.CFG`, `EXS1.CFG`, the four blank RAW files and any desired script pairs. Skip the older firmware and Core. Never replace existing captures with blank files.
2. Follow the [RC2 installation steps](RELEASE-NOTES.md#installing-the-pair). The four root files `RAW0001.BIN` through `RAW0004.BIN` must each be contiguous and 2,464,256 bytes long.
3. For battery percentage, copy both [BATTERY.LUA](examples/SCRIPTS/BATTERY.LUA) and [BATTERY.LBC](examples/SCRIPTS/BATTERY.LBC) into `SCRIPTS`. Enable Lua in FEATURES, select BATTERY in SCRIPTS and wait for SAVED.

## Rebuild

From the repository root on Windows, use Python 3 and the Gaisler SPARC BCC 2.3.1 GCC toolchain. Supply its bin directory and a fresh output folder under `work`. The build reads the repository's Global v973u-75 reference and rebuilds the legacy helper sections before the release Core.

~~~powershell
python -B versions/fw-v3.2-rc2-core-v1.2-rc2-b3/tools/rebuild.py --toolchain C:\tools\sparc-bcc-2.3.1-gcc\bin --out work\rebuild-v32-rc2
~~~

The [rebuild tool](tools/rebuild.py) checks the patch map and requires byte-identical firmware and Core files. The helper Core under `fixed` is an intermediate build. Use the release [CORE.BIN](card/EXSPARK/CORE/CORE.BIN) for the camera.

[Manifest](MANIFEST.json) · [Patch map](patch-map.json) · [License](LICENSE) · [Additional permission](LICENSE-EXCEPTION) · [Third-party notice](NOTICE)
