<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

<!-- cfh-qKEX86OWAAqMFGjA020KKmb94xQ3NqrH -->

[![camerafirmwarehacks: released](https://camerafirmwarehacks.com/badge/exspark.svg)](https://camerafirmwarehacks.com/projects/exspark)

# EXSpark for the Olympus C-2

## Prerelease · Firmware V3.2-RC1 + Core V1.2-RC1

**Manual focus comes to the Olympus C-2.** Choose a lens step in A, S or M, or test two autofocus settings from the new **AF** tab. Camera testing covered 41 manual positions from MF100 through MF140. No crashes were reported, and stability was described as comparable to the original Olympus firmware.

[**Download the prerelease**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc1-core-v1.2-rc1) · [Controls and setup](versions/fw-v3.2-rc1-core-v1.2-rc1/README.md) · [Stable V3.1 + V1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) · [RAWSpark for RC1](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.6-b0013)

### Macro at 7.7 cm and 9.8 cm

At about 7.7 cm, MF140 resolved the ribbon weave roughly **2 cm inside** the [documented 10 cm Macro autofocus limit](https://upload.cyfrowe.pl/cyfrowe/instrukcje/aparaty/olympus/instrukcja_olympus_c2_en.pdf#page=14). The 9.8 cm frame shows finer detail across the front. Manual focus uses the existing Olympus lens travel. The exact nearest usable distance still depends on the subject and the sharpness you need.

| About 7.7 cm · 1/20 s | About 9.8 cm · 1/15 s |
| :---: | :---: |
| [![MF140 at 7.7 cm, showing the woven ribbon](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-7.7cm.JPG)](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-7.7cm.JPG) | [![MF140 at 9.8 cm, showing sharper ribbon threads](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-9.8cm.JPG)](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-9.8cm.JPG) |

Both are original Olympus C-2 JPEGs at MF140, f/2.8 and ISO 100. Distances are approximate and measured to the ribbon. Open either image for the full 1600 × 1200 frame.

### Center and Spot AF testing

**Combined** tests a wider central response and **Primary** tests a narrower one. These are experimental score choices. Exact boundaries remain unknown. In a scene with targets at several distances, Combined chose step 112 in both Auto and Macro. Primary chose 111 in both. Stock remains the default.

## Stable · Firmware V3.1 + Core V1.1

**Firmware V3.1 and Core V1.1 were tested together on a real Olympus C-2. The pair was solid in use.** The camera shows `V1.1-BUILD3` for this release.

Shoot **10-bit RAW + JPEG** in **AUTO, A, S or M** with manual ISO, a half-press exposure display and a live EV meter in Manual. Keep a Lua counter or battery reading on screen and bring it back at startup with your saved settings. Core V1.1 adds a **RAW Histogram** in playback so you can check the distribution of dark and bright samples after a shot.

[**Download V3.1 + V1.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) · [Compatibility](#firmware-and-core-compatibility) · [Upgrade](versions/fw-v3.1-core-v1.1/RELEASE-NOTES.md#installing-the-pair) · [Fresh card setup](versions/fw-v3.1-core-v1.1/README.md#fresh-card) · [Lua guide](versions/fw-v3.0-core-v1.0/SCRIPTING.md) · [RAWSpark for Windows](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.5-b0011)

## Firmware and Core compatibility

For the new focus controls, use [both RC1 files](versions/fw-v3.2-rc1-core-v1.2-rc1/RELEASE-NOTES.md#installing-the-pair). For the stable release, find your installed firmware in the first column. **Install Firmware V3.1 before switching to Core V1.1.** If V3.1 is already installed, replace only `EXSPARK/CORE/CORE.BIN`. Each firmware link opens its release.

| Firmware | Supported Core versions | Compatibility notes |
| --- | --- | --- |
| [**V3.2-RC1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc1-core-v1.2-rc1) | **V1.2-RC1**, V1.1 Build3, V1.0.1, V1.0 | **Prerelease.** Focus tested on a C-2. Earlier Cores loaded in emulation with stock AF. |
| [**V3.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) | **V1.1**, V1.0.1, V1.0 | **V1.1 tested on a physical Olympus C-2.** V1.0.1 also passed camera tests, including RAW and scripts. V1.0 passed in emulation. |
| [V3.0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0.1-core-v1.0.1) | **V1.0.1**, V1.0 | **V1.0.1 tested on real hardware** (Olympus C-2). V1.0 verified in emulation. Core V1.1 requires V3.1. |
| [V3.0](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) | V1.0 only | Camera-tested as RC2-V3.0 + RC2-V1.0. The loader rejects V1.0.1. |
| [V2.4](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.4-core-v0.11) | V0.11 | AUTO, A, S and M with manual ISO. |
| [V2.3 Build 3](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.3-build3-core-v0.10) | V0.10 | Four RAW slots and manual ISO. |
| [V2.2 Build 1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) | V0.8 | One-shot RAW and Exposure OSD. |
| [V1.4.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2) | V0.2.2, V0.2.1 | V0.2.2 corrects the reversed LEFT and RIGHT buttons in V0.2.1. |
| [V1.3.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) | V0.1.1 | Fixes UP button handling with the same Core. |
| [V1.3](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) | V0.1.1, V0.1 | First SmartMedia Core loader. |
| [V0.1 dumper](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) | No Core | Standalone RAM and NOR dumper. |

V3.0.1 accepts compatible format 3 Cores. V3.1 also accepts format 4, used by Core V1.1. The table lists documented pairings. See [Core formats 0–4](docs/CORE_FORMATS.md) for the differences between loaders and how to identify a `CORE.BIN` file.

### V3.0.1 + V1.0.1 camera results

**Firmware V3.0.1 and Core V1.0.1 were tested together on real Olympus C-2 hardware.** In testing, the camera was as stable as it was with the original Olympus firmware. Photography worked flawlessly both on its own and with EXSpark’s extra features enabled. The extra features also worked as expected, with no crashes or hangs throughout testing.

Firmware V3.0.1 lets you load compatible Core updates from SmartMedia without reflashing the camera. Core V1.0.1 adds **MISC** after **SCRIPTS** and lets Lua scripts display the battery level. Manual exposure, 10-bit RAW + JPEG, saved settings and **512 KiB of dedicated RAM** remain available.

### V3.0 + V1.0 camera results

A custom Lua counter ran in live view alongside Manual mode, the Exposure OSD and the EV meter. The camera switched between AUTO, A, S and M, accepted manual ISO changes and saved 10-bit RAW alongside the Olympus JPEG. The selected script started automatically with RAW both on and off.

| Manual mode, live counter and memory monitor | Saved script selection |
| :---: | :---: |
| <img src="versions/fw-v3.0-core-v1.0/evidence/counter.png" alt="Manual mode at f/2.8 and 1/60 s with a live counter on the right and a memory check at the top" width="420"> | <img src="versions/fw-v3.0-core-v1.0/evidence/scripts.png" alt="Scripts tab with COUNTER highlighted and enabled" width="420"> |

*Screen previews rendered with Core V1.0 in emulation. [V3.0 + V1.0 camera results](versions/fw-v3.0-core-v1.0/README.md#camera-results)*

## 512 KiB of dedicated RAM

V3.0 frees **512 KiB (524,288 bytes)** from the photo buffer for EXSpark. The partition stays reserved across shooting and playback. The loader still uses 14,647 bytes from the original 30 KiB shared heap.

| Partition use with Core V1.0 and V1.0.1 | Size |
| --- | ---: |
| Glyphs for live view and scripts, plus cached rows for FEATURES and SCRIPTS | 96 KiB |
| Memory integrity checks after shots, playback transitions and image changes | 416 KiB |

In V3.0.x, turn on **MISC → Memory Monitor** to see the checked size, completed scans and error count above the other EXSpark graphics. Hiding the window keeps the checks running. An earlier diagnostic devoted all 512 KiB to the test and reported **INTACT after 15 scans** on the camera. The feature build checks the 416 KiB shown on screen.

Core V1.1 uses 39 KiB for the Core file, 100 KiB for display storage and a 32 KiB test area checked when Memory Monitor is enabled. The [memory test](versions/fw-v3.1-core-v1.1/evidence/api.json) measured 341 KiB free before application allocations in emulation.

Single-shot photography and the self-timer remain available. Movie recording and playback, burst, Panorama and 2 in 1 stay disabled to keep their buffers out of the partition.

## Put your own Lua script on the camera

The **SCRIPTS** tab lists up to eight user-supplied scripts. Choose one with **OK**, switch to another, or press **OK** again to stop it. EXSpark remembers the selection and feature preferences on SmartMedia. Wait for **SAVED** before leaving the menu.

Here’s the counter tested on the C-2. It updates in the middle slot on the right. The delay counts live preview callbacks, so the number is independent of shutter presses.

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

EXSpark uses a small Lua subset. The [V3.0 + V1.0 ZIP](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) includes [COUNTER.LUA](versions/fw-v3.0-core-v1.0/card/SCRIPTS/COUNTER.LUA) and its compiled cache. After editing a script on your computer, [prepare the card files](versions/fw-v3.0-core-v1.0/SCRIPTING.md#prepare-a-script) and copy the matching .LUA and .LBC pair together. Enable **FEATURES → Lua Scripting**, then select **COUNTER**. With autostart enabled in `EXSPARK/BOOT.INI`, the chosen script returns at startup. For a battery percentage instead, copy [BATTERY.LUA](versions/fw-v3.1-core-v1.1/examples/SCRIPTS/BATTERY.LUA) and [BATTERY.LBC](versions/fw-v3.1-core-v1.1/examples/SCRIPTS/BATTERY.LBC) into `SCRIPTS` and select BATTERY.

### On-screen display layout

The logical display is **230 × 240**. A script can request a named slot, let `AUTO` find a free one, or place a custom rectangle. The meter and shooting controls keep their space.

| Region | Position | Size | What fits |
| --- | --- | --- | --- |
| **S5** | Top center | 104 × 20 | Shooting mode |
| **S2 · S3 · S4** | Upper, middle and lower right | 40 × 60 each | A counter, label or other script readout |
| **RSlot** | Entire right column | 40 × 180 | One tall widget spanning S2–S4 |
| **S1** | Bottom center | 104 × 20 | Half-press shutter, aperture and ISO, or a script when Exposure is off |
| **CSlot** | Custom coordinates | Script-defined | Use `exsapi.osd_size(40, 18)` followed by `exsapi.osd_at(58, 90)` |

In Manual mode the aperture and shutter controls sit above the EV meter. The RAW badge identifies the next of four slots. Half-press gives the meter priority. The optional memory window draws last, and Olympus warnings take priority over EXSpark.

**Two completed RAW files from the camera passed header and payload checks.** Five new or replaced JPEGs decoded at 1600 × 1200, all at ISO 400. The saved settings showed `COUNTER` selected across a change from RAW on to RAW off.

## 10-bit CMYG RAW

[RAWSpark V0.2.5 Build 0011](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.5-b0011) reads Core V1.1 captures, including shots with RAW Histogram enabled, and keeps support for V1.0.1 and V1.0. Open a completed BIN to export Natural Color and Grayscale DNGs. [RAW and slot guide](versions/fw-v3.1-core-v1.1/README.md#shooting)

Turn RAW on to save up to **four RAW + JPEG pairs**. A saved RAW preference triggers a fresh slot scan on restart. A small badge shows the next file. For example, `RAW:2` means the next candidate is `RAW0002.BIN`. EXSpark skips filled slots and is designed to switch RAW off after the last available slot. Core V1.1 also skips a released slot whose old data failed verification when another candidate is available.

> [!WARNING]
> **Taking another photo after RAW slot 4 may overwrite a RAW file.** Stop at slot 4 and back up all four BIN files and their JPEGs before shooting again. This is a precaution. The offline fifth-shot test made no RAW writes.

**FLUSH RAW SLOTS** makes all completed slots available for reuse. The confirmation starts at **NO**. After verifying your backups, select **YES** with DOWN and press OK. Wait for **SLOTS FLUSHED** before enabling RAW again.

## AUTO, A, S and M

**All four standard shooting modes are fully camera-tested on the Olympus C-2.** Press **UP** in live still view to cycle through them. The current mode appears in the top center.

| Mode | What you control |
| --- | --- |
| **AUTO** · Olympus automatic | Keep the usual automatic exposure, Macro, Flash and menu controls. |
| **A** · Aperture priority | Choose f/2.8, f/5.6 or f/9.1 with LEFT/RIGHT. Olympus sets the shutter speed. |
| **S** · Shutter priority | Choose a shutter speed with LEFT/RIGHT. EXSpark selects an aperture from the meter reading. |
| **M** · Manual | Select the aperture or shutter panel with LEFT/RIGHT. Press OK to edit, adjust with LEFT/RIGHT and press OK again to apply. Double-press OK for the Olympus menu. |

Changes in A and S apply immediately. Half-press hides the adjustment panels. In M, the **EV meter** shows how your setting compares with the camera reading, even with Exposure OSD off. A reading of +1.0 EV means twice the recommended exposure time at the current aperture and ISO.

| Manual controls | Half-press in M with Exposure on |
| :---: | :---: |
| <img src="versions/fw-v3.0-core-v1.0/evidence/manual.png" alt="Manual mode with the aperture panel selected and shutter at 1/80 s" width="360"> | <img src="versions/fw-v3.0-core-v1.0/evidence/ev-1-2.png" alt="Manual EV meter at plus one stop above the exposure readout" width="360"> |

*Screen previews rendered from the Core in emulation.*

**Experimental shutter speeds have been tested offline only.** The **Experimental Shutter Speeds** option starts **OFF**. The standard list has 33 settings from 2 s to 1/800 s. Turning it on adds 2.5 s, 3.2 s, 4 s and 1/1000 s, marked with `!`. Actual timing can differ. The simulated 1/1000 s request produced a late 1/800 s label. Leave the option off for normal shooting.

## Manual ISO and Exposure OSD

Press **DOWN** in any shooting mode, choose Auto, 100, 141, 200, 283 or 400 with **UP/DOWN** and confirm with **OK**. While the ISO window is open, UP only moves the highlight. Half-press cancels unconfirmed changes.

Enable **Exposure** in playback to see shutter, aperture and current ISO at half-press. Fresh settings start with Exposure and ISO Mapping on, RAW and Lua off. Disabling ISO Mapping restores automatic ISO. Shooting digital zoom remains disabled. Playback magnification keeps its Olympus controls.

## One exposure, four views

In the earlier Core V0.10 RAW test, an Olympus C-2 photographed a Fujifilm FinePix, a box of instax mini film and a Canon PowerShot A620 at **ISO 400, 1/25 s, f/2.8**, flash off. The JPEG is `P1010012.JPG`. The two unedited previews come directly from the [RAWSpark V0.1.1](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.1.1-b0003) DNGs made from `RAW0003.BIN`. The final image is the color conversion edited in Lightroom Classic 12.3.

| 1. Olympus JPEG | 2. Grayscale RAW, unedited |
| :---: | :---: |
| <img src="versions/fw-v2.3-build3-core-v0.10/preview/P1010012.JPG" alt="Olympus JPEG of the FinePix, instax box and PowerShot" width="360"> | <img src="versions/fw-v2.3-build3-core-v0.10/preview/RAW0003-grayscale.png" alt="Unedited grayscale DNG preview of the same exposure" width="360"> |
| **3. Color RAW, unedited** | **4. Color RAW, edited in Lightroom** |
| <img src="versions/fw-v2.3-build3-core-v0.10/preview/RAW0003-color.png" alt="Unedited color DNG preview" width="360"> | <img src="versions/fw-v2.3-build3-core-v0.10/preview/RAW0003-lightroom.jpg" alt="Lightroom edit of the color DNG" width="360"> |

Download the original conversions to compare at full resolution. [Grayscale DNG](https://github.com/FamousMaslina/RAWSpark/releases/download/V0.1.1-b0003/RAW0003-grayscale.dng) | [Color DNG](https://github.com/FamousMaslina/RAWSpark/releases/download/V0.1.1-b0003/RAW0003-color.dng)

## Get started

**RC1** · Use the [prerelease guide](versions/fw-v3.2-rc1-core-v1.2-rc1/README.md) for focus controls and RC1 RAW support. The following steps cover the stable release.

On an Olympus C-2 / SR973 running Global v973u-75, [prepare a fresh card](versions/fw-v3.1-core-v1.1/README.md#fresh-card) if needed. [Install Firmware V3.1 before Core V1.1](versions/fw-v3.1-core-v1.1/RELEASE-NOTES.md#installing-the-pair). Open the marked launcher photo in playback. UP shows or hides the welcome panel. Press **OK/MENU** to enter, **LEFT/RIGHT** to switch tabs, **UP/DOWN** to navigate and **OK** to change an option. Wait for **SAVED** and press **DISPLAY** to close.

> [!WARNING]
> Back up SmartMedia and use reliable power. A failed firmware update can leave the camera unusable. DPOF print-order saving is disabled. Normal [stock rollback](<fw/OLYMPUS_C-2/C-2/Firmware v973u-75/Firmware.bin>) worked on a C-2 with an earlier release.
>
> Static analysis of the Olympus C-2 boot code revealed a **[potential USB recovery mode](docs/USB_RECOVERY.md)**. It is **untested on hardware**, and camera testing is planned soon. Do not rely on it to recover from a failed firmware update.

## Research roadmap

- Extend testing of the V3.0 memory partition across longer shooting and playback sessions.
- Confirm the exact CMYG row order and crop for color reconstruction.
- Investigate full-resolution electronic shutter timing and bracketing.

## Update log

| Date | Release |
| --- | --- |
| 21 Dec 2026 | [Firmware V3.2-RC1 / Core V1.2-RC1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc1-core-v1.2-rc1) · Manual focus in A/S/M, Macro samples and experimental Center and Spot AF tests. |
| 20 Dec 2026 | [Firmware V3.1 / Core V1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) · Camera-tested on the C-2. Adds RAW Histogram, a debug console and native C development with EXSAPI V1.0. |
| 19 Dec 2026 | [Firmware V3.0.1 / Core V1.0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0.1-core-v1.0.1) · Camera-tested on the C-2. Adds compatible Core updates from SmartMedia, a MISC tab and battery level support for Lua scripts. |
| 19 Dec 2026 | [Firmware V3.0 / Core V1.0](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) · Dedicated 512 KiB, user Lua scripts, custom OSD slots, saved preferences and autostart |
| 16 Dec 2026 | [Firmware V2.4 / Core V0.11](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.4-core-v0.11) · AUTO, A, S and M, manual EV meter and ISO in every mode |
| 15 Dec 2026 | [Firmware V2.3 Build 3 / Core V0.10](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.3-build3-core-v0.10) - Four RAW slots, Manual ISO and current ISO in the Exposure OSD |
| 14 Dec 2026 | [Firmware V2.2 Build 1 / Core V0.8](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) · Camera-tested 10-bit CMYG RAW capture and an optional Exposure OSD |
| 11 Dec 2026 | [Firmware V1.4.2 / Core V0.2.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2) - navigator and Core-only direction correction |
| 10 Dec 2026 | [Firmware V1.3.1 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) |
| 10 Dec 2026 | [Firmware V1.3 / Core V0.1.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) |
| 9 Dec 2026 | [RAM + NOR Dumper V0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) |

### What V3.1 is for

V3.1 makes room for larger applications on the C-2. The camera loads sections of the Core from SmartMedia as needed. A developer can build new screens, camera tools and image-processing features into a compatible `CORE.BIN` and replace that file without reflashing the camera.

The [EXSAPI V1.0 C SDK](versions/fw-v3.1-core-v1.1/source/core-v1.1-build3/sdk) includes graphics, menu controls, events and managed memory. See the [custom panel example](versions/fw-v3.1-core-v1.1/source/core-v1.1-build3/examples/panel.c) and [build instructions](versions/fw-v3.1-core-v1.1/README.md#rebuild). Native code currently compiles into Core. The [format 4 walkthrough](docs/CORE_FORMATS.md#format-4) shows how the six V1.1 banks fit in memory. Existing Lua scripts keep the same language and limits.

## How V3.0 fits on the C-2

The [memory map](versions/fw-v3.0-core-v1.0/MEMORY.md) separates the photo buffer, display caches and checked RAM. The menu runs from SmartMedia-loaded code. The firmware uses the existing DPOF space and nine regions of disabled Movie code for its helpers. RAW streams directly from the sensor fields. One 2,463,744-byte payload is larger than the entire EXSpark partition.

### The earlier V2.4 layout

**NOR flash.** Firmware V2.4 uses the [two DPOF regions](versions/fw-v2.4-core-v0.11/source/fw-v2.4/bridge.ld) for the bridge. The formatter has 10 bytes free and the writer is full. The menu and RAW file handling live in the card-loaded Core.

**RAM.** V2.4 shares a 30 KiB heap with Olympus. The loader requests 16,319 bytes. [Core V0.11](versions/fw-v2.4-core-v0.11/source/core-v0.11/raw.c) streams each 2,463,744-byte payload directly from the two sensor fields, then reads it back and verifies it before JPEG encoding begins.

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

[**EXS-Harness**](https://github.com/FamousMaslina/EXS-Harness) is the SPARC camera firmware and hardware emulator that made EXSpark possible on the Olympus C-2. It runs original Olympus code offline to replay button presses, render menus and test memory allocation, SmartMedia reads and firmware updates before camera trials.

**Diag5 showed why an empty queue is no guarantee of free RAM.** The hybrid allocator successfully reserved and released 64 KiB and 32 KiB of simulated memory. In a separate replay, Olympus movie code wrote a 264-byte header inside both proposed regions at the end of the photo buffer, even with no stills queued. That finding led to the dedicated partition and Movie restrictions in V3.0.

## Other potential EXSpark candidates

### Next target — Olympus CAMEDIA C-720 Ultra Zoom

Work will begin once a physical C720UZ is available for testing.
Compatibility is still unconfirmed. It will shift the EXSpark dev significantly due
to its unusual ST20 architecture. Next updates will be focused on EXSpark Core
interchangeability as well as EXSAPI. After C-2's AF work is done [+Manual WB], I consider the C-2
kinda complete. The only thing thats still needed is the scripting engine. [but that would most likely
be again interchangeable]

### Research candidates

The **Minolta DiMAGE X (model 2776)** remains a candidate for a future port.
Its SPARC architecture, AD9848 imaging front end, update screens and DscCalDi
service tools suggest a link to the C-2. Photographs from both cameras share
the same layout for 43 standard EXIF entries. Running EXSpark Core on the
DiMAGE X remains unverified.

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

> See the [V3.1 + V1.1 checksums](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1)
> and [source and patch map](versions/fw-v3.1-core-v1.1/). Earlier
> [NOR research](docs/NOR_FINDINGS.md) is documented separately. Firmware is
> experimental; DPOF saving is disabled and forced recovery is not established.
