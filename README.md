<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

# EXSpark

<!-- cfh-qKEX86OWAAqMFGjA020KKmb94xQ3NqrH -->

[![Camera Firmware Hacks — released](https://camerafirmwarehacks.com/badge/exspark.svg)](https://camerafirmwarehacks.com/projects/exspark)

Custom firmware for the Olympus CAMEDIA **C-720 Ultra Zoom** and **C-2 / D-230**.

**Every EXSpark Firmware and Core release are tested on a physical camera before publishing it on GitHub.**
As of 24 December 2026, FW V3.1/Core V1.1 and FW V3.2-RC2/Core V1.2-RC2 for the Olympus C-2 were tested on a physical camera. FW V0.1 for the Olympus C-720 UZ was also physically tested on a camera
## New camera · Olympus C-720 Ultra Zoom

**EXSpark C-720UZ Firmware V0.1 enables 10-bit RAW.** Open the leaf picture in playback, look for **RAW ARMED** and take the next shot. The camera saves a 2,016 × 1,500 sensor mosaic to SmartMedia. Open the `.RAW` in [RAWSpark V0.3](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.3-b0015) for a native Bayer DNG.

[**Get the C-720UZ firmware and leaf trigger**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.1) · [Installation and checksums](versions/c720uz-fw-v0.1/RELEASE-NOTES.md) · [Camera results and source](versions/c720uz-fw-v0.1/README.md)

> [!IMPORTANT]
> **Choose the release for your camera.** C-720UZ V0.1 has its own version sequence and runs without a Core. It targets BOOT 1.000 / USER 1.030 only. This experimental build replaces normal USB card browsing with diagnostic RAM reads. Use a card reader for files and connect the camera only to trusted computers.

| Camera | Firmware | Core | RAW capture |
| --- | --- | --- | --- |
| **C-720 Ultra Zoom** | [**V0.1** prerelease](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.1) | None | One-shot 10-bit `.RAW` |
| **C-2 / D-230** | [V3.1 stable](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) | V1.1 | RAW + JPEG |
| **C-2 / D-230** | [V3.2-RC2 prerelease](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc2-core-v1.2-rc2-b3) | V1.2-RC2-B3 | RAW + JPEG |

## Olympus CAMEDIA C-2 / D-230

**10-bit RAW · Manual Exposure · Manual Focus · Custom White Balance · Lua Scripting**

### C-2 releases

| Feature | 🟢 Stable | 🟠 RC2 prerelease |
| :--- | :---: | :---: |
| Firmware | **V3.1** | **V3.2-RC2** |
| Core | **V1.1** | **V1.2-RC2-B3** |
| RAW + JPEG | ✅ | ✅ |
| Manual exposure | ✅ | ✅ |
| Extended shutter speeds | ✅ | ✅ |
| Manual ISO | ✅ | ✅ |
| RAW histogram | ✅ | ✅ |
| Lua scripting | ✅ | ✅ |
| Manual focus | — | ✅ |
| Center & Spot AF · Experimental | — | ✅ |
| AF Visualization | — | ✅ |
| Manual white balance | — | ✅ |
| One-touch custom WB | — | ✅ |
| Colour shift | — | ✅ |
| WB presets & reset | — | ✅ |
| | [**Download Stable**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) | [**Download RC2**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc2-core-v1.2-rc2-b3) |

<details>
<summary><strong>What's new in RC2?</strong></summary>

**Firmware V3.2-RC2 · Core V1.2-RC2-B3**
23 December 2026 · Prerelease

**Set white balance from a sheet of paper and see an estimate of the autofocus area.** RC2 adds a live white reference, independent red and blue gains, two colour shift controls and an optional green AF outline. Manual focus and the experimental Center and Spot modes carry over from RC1.

- **[White balance](#white-balance)** has its own tab beside AF in B3. Start with a preset, take a reading under the subject lighting or dial in the gains yourself.
- **[AF Visualization](#af-visualization)** shows the estimated central region behind a successful focus decision while you hold the shutter halfway.
- **[Indoor comparison](#photography-showcase)** shows the White Paper result on a physical C-2 with Core B2.

[Install RC2](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/RELEASE-NOTES.md#installing-the-pair) · [Download RAWSpark V0.2.7 Build 0014](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.7-b0014)

<details>
<summary><strong>RC2 build history, compatibility and test results</strong></summary>

| Core | Changes | Validation |
| --- | --- | --- |
| V1.2-RC2 | Manual WB, colour shifts, presets, White Paper and AF Visualization | WB and the AF display worked on camera. The original White Paper routine froze during use. Avoid that routine. |
| V1.2-RC2-B2 | Replaced automatic mode changes with a one-shot live prompt. Settings save on return to playback. | Nine offline test groups passed. White Paper worked on the C-2. |
| V1.2-RC2-B3 | Dedicated WB tab, white divider and Reset WB with confirmation | Tested on a physical C-2 before release. Ten offline test groups, two RAW extractions and a byte-for-byte Core rebuild also passed. |

RC2 features require **Firmware V3.2-RC2**. B2 and B3 update only the Core. On an existing RC2 installation, replace only `EXSPARK/CORE/CORE.BIN`. Keep the launcher, startup files, saved settings, scripts and RAW slots. Safe startup ignores saved focus overrides, AF Visualization and WB overrides.

**Release files · SHA-256**

```text
Firmware V3.2-RC2
8ab3617aefe0255f821388f38ce9f28186081884d223213e0e53489d52694606
Core V1.2-RC2-B3
6ccefcb699031dce392429eb6f9e948ae81fe8e38db0859fc4640de675fea47e
```

These hashes identify the downloads. The installed camera firmware hash remains unverified.

</details>

</details>

## Unlocking the Olympus C-2

The C-2 already has three apertures and a lens that can focus closer than its published Macro limit. EXSpark puts both under your control.

| Feature | [Original Olympus](https://upload.cyfrowe.pl/cyfrowe/instrukcje/aparaty/olympus/instrukcja_olympus_c2_en.pdf#page=30) | EXSpark |
| --- | --- | --- |
| Exposure | Program auto | AUTO, aperture priority, shutter priority and manual |
| Shutter | Automatic · 2 s–1/800 s | 33 standard settings, **4 s–1/1000 s** with extended speeds |
| Aperture | Camera selects f/2.8, f/5.6 or f/9.1 | Choose any of the three in A or M |
| Sensitivity | Auto ISO 100–400 | Auto, 100, 141, 200, 283 or 400 |
| Exposure display | Olympus shooting indicators | Shutter, aperture and ISO at half-press, plus a live EV meter in M |
| Still files | JPEG | JPEG or JPEG + 10-bit CMYG RAW |
| Exposure review | JPEG playback | RAW histogram in playback |
| Focus | Autofocus and fixed infinity | Manual lens steps in A, S and M · RC1+ |
| AF selection | Olympus AF | Stock, Combined or Primary · RC1+ |
| Macro | AF from 10 cm | Detail recorded at about **7.7 cm** with MF140 · RC1+ |
| White balance | Auto and lighting presets | Manual red and blue gains, presets and a white reference · RC2 |
| Colour shift | No independent axes | Amber–blue and green–magenta, ±9 steps · RC2 |
| Custom display | Built-in overlays | Lua widgets, RAW slot indicator and memory monitor |
| Startup | Olympus settings | Saved EXSpark preferences and script autostart |
| Drive and playback | Single, timer, burst and movie modes | Single shots, self-timer and still playback |
| Other functions | Digital zoom, Panorama, 2 in 1 and DPOF | Shooting zoom, Panorama, 2 in 1 and print-order saving disabled |

## Photography showcase

| Original Olympus JPEG | EXSpark RAW · Developed |
| :---: | :---: |
| ![Olympus JPEG of two cameras and an instax box](versions/fw-v2.3-build3-core-v0.10/preview/P1010012.JPG) | ![The same exposure developed in Lightroom](versions/fw-v2.3-build3-core-v0.10/preview/RAW0003-lightroom.jpg) |

*One shutter press. The C-2 produced the JPEG on the left. The right-hand image comes from the matching RAW file, converted to DNG and developed in Lightroom.*

| Olympus Auto WB | EXSpark Custom WB |
| :---: | :---: |
| ![Warm indoor wall before white balance adjustment](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/samples/auto-wb.JPG) | ![Nearly neutral wall after a white paper reading](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/samples/white-paper.JPG) |

*For the photo on the right, we set custom white balance with a piece of white paper using EXSpark RC2?s **White Paper [SET WB]** function. These shots used Core RC2-B2. The wall shifts from orange to nearly neutral. Both shots used 1/50 s, f/2.8 and ISO 400.*

## On-camera experience

| Manual exposure & EV meter | Manual focus & controls |
| :---: | :---: |
| ![Manual exposure meter showing plus one stop](versions/fw-v3.0-core-v1.0/evidence/ev-1-2.png) | ![Manual mode with MF116 selected](versions/fw-v3.2-rc1-core-v1.2-rc1/evidence/m-edit.png) |

*Screens rendered in emulation with Core V1.0 and V1.2-RC1.*

## Getting started with the C-2

> **Compatibility** · Olympus C-2 / D-230, Global SR973 v973u-75 only. Back up SmartMedia and use reliable power. An interrupted update can leave the camera unusable. Normal stock rollback worked on a C-2 with an earlier release. USB recovery remains unverified.

1. [Prepare a SmartMedia card](versions/fw-v3.1-core-v1.1/README.md#fresh-card) and check the [release checksums](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1).
2. [Install Firmware V3.1 before Core V1.1](versions/fw-v3.1-core-v1.1/RELEASE-NOTES.md#installing-the-pair). With V3.1 already installed, replace only `EXSPARK/CORE/CORE.BIN`. For the prerelease, [install Firmware V3.2-RC2 and Core V1.2-RC2-B3](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/RELEASE-NOTES.md#installing-the-pair).
3. Open the marked launcher photo in playback. Press **OK/MENU** to enter EXSpark. Use **Left/Right** for tabs, **Up/Down** for rows and **OK** to change a setting. Wait for **SAVED** before pressing **DISPLAY** to close.

Movie recording and playback, burst, Panorama and 2 in 1 are disabled to reserve memory. Playback magnification still works.

## Photography features

### Exposure and shutter speeds

Press **Up** in live view to cycle through modes. Press **Down** to choose ISO, then **OK** to confirm.

| Mode | What you control |
| --- | --- |
| AUTO | Olympus sets aperture and shutter speed. |
| A | Choose the aperture with Left/Right. |
| S | Choose the shutter speed. EXSpark uses the meter to select an aperture. |
| M | Select a field, press OK, adjust with Left/Right and press OK again. Half-press to check the EV meter. |

**Experimental Shutter Speeds** adds **2.5 s, 3.2 s, 4 s and 1/1000 s** in S and M. These settings carry a `!` and start disabled.

The extended speeds worked in physical C-2 testing. **A 1/1000 s shot can still show 1/800 s in EXIF.** In a two-frame test at f/2.8 and ISO 400, the 1/1000 s frame was darker even though both JPEGs reported 1/800 s. Exact shutter duration has yet to be measured independently.

### RAW + JPEG

Enable **RAW** to keep the 10-bit sensor data alongside the Olympus JPEG. The badge shows the next of four slots. Enable **RAW Histogram** to inspect the distribution of sensor values in playback.

> **Stop after slot 4.** Back up and verify all four BIN files and matching JPEGs before shooting again. A fifth shot may overwrite a capture. Use **Flush RAW Slots** only when ready to reuse them.

### Focus and macro · RC1 onwards

Enable **AF → Manual Focus**. In A, S or M, select **MF** and adjust it like an exposure field. Half-press to move the lens. The tested C-2 covered MF100–116 in normal focus and MF108–140 in Macro. Higher steps focus closer. The distance at each step depends on calibration.

<details>
<summary><strong>See the MF140 close-ups at 7.7 cm and 9.8 cm</strong></summary>

| About 7.7 cm · 1/20 s | About 9.8 cm · 1/15 s |
| :---: | :---: |
| [![MF140 at 7.7 cm, showing the woven ribbon](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-7.7cm.JPG)](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-7.7cm.JPG) | [![MF140 at 9.8 cm, showing sharper ribbon threads](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-9.8cm.JPG)](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-9.8cm.JPG) |

Both are original Olympus C-2 JPEGs at MF140, f/2.8 and ISO 100. Distances are approximate and measured to the ribbon. Open either image for the full 1600 × 1200 frame.

The weave is visible in the closer shot. The front ribbon looks sharper at 9.8 cm.

</details>

**Center and Spot AF** test two ways of scoring focus. Combined favours a wider central response and Primary a narrower one. The exact areas remain unverified. Stock AF stays selected by default.

### AF Visualization

In RC2, enable **AF → AF Visualization**. It starts off. Half-press and hold the shutter through a successful autofocus scan. A small green outline indicates **Primary**, a larger one indicates **Combined**, and Stock can show either. Release to clear it.

The outline estimates the central check area. It cannot pinpoint the subject. It stays hidden during manual focus, Infinity, warnings, fallback decisions, or when a fresh result or space for the outline is unavailable. A quick full press can finish before the box becomes visible.

### White balance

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

## RAWSpark

**For the C-720UZ**, use [RAWSpark V0.3 Build 0015](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.3-b0015). Select the `.RAW` file for a native Bayer DNG. The following BIN instructions apply to the C-2.

Open a completed `.BIN` in [RAWSpark for Windows](https://github.com/FamousMaslina/RAWSpark). The default export produces **Natural Color** and **Grayscale** DNGs. Use [Build 0011](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.5-b0011) for stable or [Build 0013](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.6-b0013) for RC1. For **RC2-B3**, use [RAWSpark V0.2.7 Build 0014](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.7-b0014).

Native CMYG is experimental. Avoid opening it in darktable 5.6.2, which can crash on these files.

**RC2-B3** uses EXR1 producer `C06DF66E`. Keep the original BIN and its JPEG. The JPEG shows the camera’s white balance. RAWSpark develops the sensor data independently. The [standalone extractor](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/tools/raw.py) is also available.

## Lua scripting · C-2

Add a battery reading or a live counter to the camera display. This example counts preview intervals in the middle slot on the right.

```lua
-- Count eligible preview intervals in a right-side slot.
local ok = exsapi.osd_claim("S3")
local n = 0
while ok do
  exsapi.osd_text(1, 25, n)
  n = (n + 1) % 1000
  exsapi.delay(12)
end
```

[Prepare the matching LUA and LBC files](versions/fw-v3.0-core-v1.0/SCRIPTING.md#prepare-a-script), copy them to `SCRIPTS` and enable **Lua Scripting**. Select a script with **OK**. Press **OK** again to stop it. [Battery example](versions/fw-v3.1-core-v1.1/examples/SCRIPTS/BATTERY.LUA)

## Under the hood · C-2

Firmware loads the Core from SmartMedia. A compatible Core update can change the menus, tools and scripts without another firmware flash. [Core formats and loader compatibility](docs/CORE_FORMATS.md)

The loader requests **14,647 bytes** from the shared 30 KiB heap. A separate **512 KiB** partition stays reserved across shooting and playback. In Core V1.1, the Core file uses 39 KiB, display storage uses 100 KiB and the monitor checks 32 KiB. That leaves 341 KiB before application allocations in emulation.

[EXSAPI](versions/fw-v3.0-core-v1.0/SCRIPTING.md) lets scripts claim display slots, draw text and yield between preview callbacks. Olympus warnings take priority.

## Research & development

[EXS-Harness](https://github.com/FamousMaslina/EXS-Harness) runs C-2 SPARC and C-720UZ ST20 firmware routines offline. It replays button presses, renders menus and tests memory allocation and card access. Camera trials then show what happens at the lens and sensor.

The MF140 close-ups show how far the existing lens can travel. Current experiments include AF area visualisation and a [possible USB recovery mode](docs/USB_RECOVERY.md). Hardware recovery remains unproven.

## Roadmap

- Validate RC2 white balance and focus overlays across more scenes.
- Measure extended shutter timing and investigate exposure bracketing.
- Extend the Lua scripting engine and make Core and EXSAPI easier to reuse across cameras.

### C-720UZ research

The C-720UZ uses an ST20 processor. Its RAW capture uses the original shutter and media workers with two adjacent sensor buffers. Next steps include colour calibration and physical testing of the live shooting workspace. [See the V0.1 results](versions/c720uz-fw-v0.1/README.md).

### Potential EXSpark cameras

**Minolta DiMAGE X (2776)** shares the C-2’s SPARC architecture and the layout of 43 standard EXIF entries. The AD9848 imaging front end, update screens and DscCalDi service tools offer further clues.

**Nikon COOLPIX 2500 and 4500** share SPARC code, update conventions and related menu routines with the C-2. A 536-byte metadata writer matches after accounting for address differences. Native display routines have also run in emulation.

<details>
<summary><strong>More research candidates by manufacturer</strong></summary>

| Manufacturer | Models | Research lead |
| --- | --- | --- |
| Minolta | DiMAGE Xi | Its repair guide refers to adapting the DiMAGE X adjustment program. |
| Nikon | COOLPIX 995 and 4300 | Diagnostic RAW and service similarities. The 995 also uses SPARC. |
| Nikon | COOLPIX 2100, 700, 800, 880, 900, 950, 990, 3200, 3500, 3700, 4100 and S6 | Diagnostic RAW listings or service protocols, depending on the model. |
| Agfa | ePhoto 780, 1280 and 1680 | Service tools or serial protocols |
| Epson | PhotoPC, PhotoPC 500, 550 and 600 | Service tools or serial protocols |
| Olympus | C-400L, C-400Z, C-410L, C-820L, C-840L, C-900 Zoom, C-1000L, C-1400L, C-700 Ultra Zoom, C-2100 Ultra Zoom, D-220L, D-320L, D-340L, D-400 Zoom, D-500L, D-600L, D-600 Zoom and E-100RS | Service tools or serial protocols |
| Sanyo | DSC-X300, VPC-G200, VPC-G200EX, VPC-G210 and IDC-1000ZE/ZEX/ZU | Service tools or serial protocols |
| Toshiba | PDR-2 | Service tools or serial protocols |

</details>

**Do not install C-2 firmware on any of these cameras.** Each model needs independent hardware checks and a compatible build.

## Release history

**C-720 Ultra Zoom** · 24 December 2026 · [Firmware V0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.1) · The leaf trigger armed one RAW shot on a physical C-720UZ. All 3,024,000 sensor samples survived the DNG round trip. No Core required.

<details>
<summary><strong>Browse C-2 releases and compatible Core versions</strong></summary>

| Date | Firmware | Supported Core versions | Compatibility notes |
| --- | --- | --- | --- |
| 23 Dec 2026 | [**V3.2-RC2**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc2-core-v1.2-rc2-b3) | **V1.2-RC2-B1/2/3**, V1.2-RC1, V1.1 Build3, V1.0.1, V1.0 | **Prerelease.** Adds white balance controls and AF Visualization. White Paper worked on camera with B2. B3 adds a dedicated WB tab and Reset WB. Both builds were tested on a C-2. |
| 21 Dec 2026 | [**V3.2-RC1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc1-core-v1.2-rc1) | **V1.2-RC1**, V1.1 Build3, V1.0.1, V1.0 | **Prerelease.** Focus tested on a C-2. Earlier Cores loaded in emulation with stock AF. |
| 20 Dec 2026 | [**V3.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) | **V1.1**, V1.0.1, V1.0 | **V1.1 tested on a physical Olympus C-2.** V1.0.1 also passed camera tests, including RAW and scripts. V1.0 passed in emulation. |
| 19 Dec 2026 | [V3.0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0.1-core-v1.0.1) | **V1.0.1**, V1.0 | **V1.0.1 tested on real hardware** (Olympus C-2). V1.0 verified in emulation. Core V1.1 requires V3.1. |
| 19 Dec 2026 | [V3.0](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) | V1.0 only | Camera-tested as RC2-V3.0 + RC2-V1.0. The loader rejects V1.0.1. |
| 16 Dec 2026 | [V2.4](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.4-core-v0.11) | V0.11 | AUTO, A, S and M with manual ISO. |
| 15 Dec 2026 | [V2.3 Build 3](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.3-build3-core-v0.10) | V0.10 | Four RAW slots and manual ISO. |
| 14 Dec 2026 | [V2.2 Build 1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) | V0.8 | One-shot RAW and Exposure OSD. |
| 11 Dec 2026 | [V1.4.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2) | V0.2.2, V0.2.1 | V0.2.2 corrects the reversed LEFT and RIGHT buttons in V0.2.1. |
| 10 Dec 2026 | [V1.3.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) | V0.1.1 | Fixes UP button handling with the same Core. |
| 10 Dec 2026 | [V1.3](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) | V0.1.1, V0.1 | First SmartMedia Core loader. |
| 9 Dec 2026 | [V0.1 dumper](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) | No Core | Standalone RAM and NOR dumper. |

</details>

## Credits & licence

Created by [FamousMaslina](https://github.com/FamousMaslina) · Vibecoded with 6.3 Astra · [Project credits](CREDITS.md)

EXSpark code and tools use [GPL-2.0-only](LICENSE) with the [C-2 firmware combination exception](LICENSE-EXCEPTION). Olympus firmware remains separate third-party material. See [NOTICE](NOTICE) and [COPYRIGHT](COPYRIGHT).
