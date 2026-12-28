<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

<!-- cfh-qKEX86OWAAqMFGjA020KKmb94xQ3NqrH -->

[![Camera Firmware Hacks — released](https://camerafirmwarehacks.com/badge/exspark.svg)](https://camerafirmwarehacks.com/projects/exspark)

# EXSpark

**Custom firmware for the Olympus CAMEDIA C-720 Ultra Zoom and C-2 / D-230**

| **EXSpark FW V2.0 unlocks ISO 1800 on the C-720UZ, up from the stock ISO 400 limit.** | **EXSpark FW V3.3 unlocks ISO 1600 on the C-2 / D-230, up from the stock ISO 400 limit.** |
| :---: | :---: |
| [![Olympus C-720UZ ISO 1800 RAW edited in Lightroom](versions/c2-v3.3/samples/c720uz-iso1800.png)](#iso-1800-from-one-shutter-press) | [![Olympus C-2 camera JPEG at ISO 1600](versions/c2-v3.3/samples/iso1600.png)](#iso-500-to-1600-on-the-c-2) |
| **C-720UZ · ISO 1800** · 1/25 s · f/2.8 | **C-2 · ISO 1600** · 1/50 s · f/2.8 |
| RAW edited in Lightroom | In-camera JPEG |
| [Compare JPEG and RAW](#iso-1800-from-one-shutter-press) | [Compare all six High ISO settings](#iso-500-to-1600-on-the-c-2) |

*Both photographs were taken with flash off. The shutter speeds, framing and processing differ.*

[Downloads and compatibility](#latest-releases) · [C-720 Ultra Zoom](#olympus-camedia-c-720-ultra-zoom) · [C-2 / D-230](#olympus-camedia-c-2--d-230) · [RAWSpark](#rawspark)

## Latest releases

| | Olympus C-720 Ultra Zoom | Olympus C-2 / D-230 |
| --- | --- | --- |
| Firmware | [**V2.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.0) | [**V3.3**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) |
| Required Olympus version | BOOT 1.000 / USER 1.030 | Global SR973 `v973u-75` |
| **Compatible Core** | [**V1.4**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) and [**V1.4.1**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) | [**V1.4.1**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) |
| Still capture | JPEG, 10-bit Bayer RAW or **RAW+JPEG** | JPEG or JPEG + 10-bit CMYG RAW |
| EXSGUI | Six tabs in live view | Six tabs in playback |
| Highlights | ISO 100–1800, manual focus, peaking, BULB | ISO 100–1600, manual exposure and focus, film recipes, Lua scripts |
| **Tested on physical camera** | ✅ Both Core versions | ✅ Yes |

[**C-720UZ firmware V2.0**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/E0031030.bin) · [C-720UZ installation](versions/c720uz-v2.0/INSTALL.md) · [V2.0 release notes](versions/c720uz-v2.0/RELEASE-NOTES.md) · [Update log](#update-log)

[**C-2 firmware V3.3**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/firmware.bin) · [**Shared Core V1.4.1**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) · [Shooting card package](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/EXSpark-Core-V1.4.1.zip) · [C-2 installation](versions/c2-v3.3/INSTALL.md) · [Release notes and checksums](versions/c2-v3.3/RELEASE-NOTES.md)

> [!IMPORTANT]
> **C-2 V3.3 requires Core V1.4.1.** If you share a shooting card with a C-720UZ running V2.0, use V1.4.1 on that card. The C-720UZ needs no firmware update. Back up your card and keep the two cameras’ firmware update folders separate.

## Olympus CAMEDIA C-720 Ultra Zoom

Choose ISO 100–1600 or switch on **H-ISO 1800**. Adjust focus by hand with up to 3× live magnification and red or white focus peaking. Save the Olympus JPEG and a 10-bit RAW together.

[ISO and exposure](#extended-iso) · [Manual focus](#manual-focus-on-the-c-720uz) · [Focus peaking](#focus-peaking) · [JPEG Quality · Experimental](#experimental-jpeg-quality)

### ISO 1800 from one shutter press

| Olympus HQ JPEG | Matching RAW developed in Lightroom |
| :---: | :---: |
| [![ISO 1800 camera JPEG with colour noise in the cabinet and shadows](versions/c720uz-v2.0/samples/ISO1800-camera.jpg)](versions/c720uz-v2.0/samples/ISO1800-camera.jpg) | [![Same exposure developed from the Bayer RAW, showing the embroidered curtain and red fabric](versions/c720uz-v2.0/samples/ISO1800-RAW-Lightroom.jpg)](versions/c720uz-v2.0/samples/ISO1800-RAW-Lightroom.jpg) |

*Olympus C-720UZ · ISO 1800 · 1/25 s · f/2.8 · 6.4 mm · Flash off. Select either photo to open it at 1984 × 1488.*

**Why RAW+JPEG helped here.** The camera JPEG records the shot as Olympus rendered it. Look at the coloured speckles across the dark wood and the red upholstery. The same shutter press also saved the sensor data, so the weave of the fabric and the curtain embroidery could be brought out in Lightroom without another exposure.

[RAWSpark](#rawspark) converted the RAW to a native Bayer DNG. The edit used Lightroom Classic 12.3, AI Denoise at 60 and adjustments to exposure, colour and contrast. The camera JPEG has only its serial field cleared. The right image is the final Lightroom export.

[Download the comparison slider, photos and Lightroom preset](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-V2.0-ISO1800-showcase.zip) · [See the edit settings](versions/c720uz-v2.0/README.md#lightroom-settings)

### Extended ISO

With the flash head down, **hold rear Flash for one second** to open EXSGUI using the default shortcuts. From **Features**, press **Left once for MF** or **Left twice for Image**. Use **Up/Down** to select a row and **OK** to change it.

The Olympus ISO menu keeps Auto, 100, 200 and 400. The new **Image** tab adds intermediate steps and higher sensitivity. The native live display shows the selected ISO after a shot, the manual exposure meter responds to it and the JPEG records it in Exif.

| Image control | Choices |
| --- | --- |
| **ISO STD** | Olympus · 100 · 125 · 160 · 200 · 250 · 320 · 400 · **500 · 640 · 800 · 1000 · 1250 · 1600** |
| **H-ISO 1800** | Switch on for **1800**. Switch off to return to Olympus. |

| ISO 1600 | H-ISO 1800 |
| :---: | :---: |
| ![Image tab with standard ISO set to 1600](versions/c720uz-v2.0/screens/image-1600.png) | ![Image tab with H-ISO 1800 enabled](versions/c720uz-v2.0/screens/image-1800.png) |

*Emulated menu screens.* Choose **Olympus** to hand control back to the original setting, including Auto. The Olympus ISO shortcut also clears the override. ISO and JPEG preferences reset when the camera restarts.

**How much does 1800 add?** At a fixed 1/10 s and f/2.8, measured RAW signal rose to **2.52× at ISO 1000**, **3.99× at 1600** and **4.51× at 1800** relative to ISO 400. Moving from 1600 to 1800 gave another **0.18 stop**. In that scene, more highlights clipped at 1800. Use 1600 when highlights matter and 1800 when the extra sensitivity is worth the tradeoff. [See the fixed-exposure test](versions/c720uz-v2.0/README.md#fixed-exposure-test).

### Manual focus on the C-720UZ

Start in single-shot autofocus with the flash head down. Set the optical zoom, select **MF → Manual → On** and close the menu.

| Manual focus and magnification | Peaking area and density |
| :---: | :---: |
| ![MF tab with fine steps and 2× preview](versions/c720uz-v2.0/screens/mf-options.png) | ![MF tab with red peaking and 75 percent density](versions/c720uz-v2.0/screens/density-3.png) |

*Emulated menu screens.* Focus settings and the saved lens position last until restart.

1. Half-press to autofocus, then release the shutter completely.
2. Tap **Drive** and wait for the focus readout. Use **Left/Right** to move the lens. **Fine** moves one motor count per press and **Coarse** moves five.
3. Check detail at **1.5×, 2× or 3×** magnification. Only the preview is enlarged. Press **OK** to save the position at this zoom for the current session.
4. Shoot with MF active, or tap **Drive** to return to autofocus and adjust exposure. Tap it again at the same zoom to recall the saved position.

### Focus peaking

Peaking marks high-contrast edges in **red or white** as you focus. Try **Low** sensitivity first and raise it for faint edges. Use the small central area for faster updates or widen the area to cover more of the frame.

| Default density | 75% density |
| :---: | :---: |
| ![Sparse red peaking dots on a simulated focus chart](versions/c720uz-v2.0/screens/contour-default.png) | ![Connected red peaking outlines on the same simulated focus chart](versions/c720uz-v2.0/screens/contour-75.png) |

*Emulated preview of the same test chart.* Default marks individual points. Choose **20%, 50%, 75% or 100%** for connected outlines. Higher density and wider coverage can take longer to refresh. Olympus warnings and shooting information retain priority.

#### The oldest digicam running focus peaking?

The [C-720 Ultra Zoom dates to 2002](https://www.olympus.co.jp/jp/news/2002a/nr020513c720uzj.html). With EXSpark V2.0 in 2026, it may be one of the oldest digicams running modern colour focus peaking. You can choose the overlay colour, sensitivity, coverage and density.

The [Nikon COOLPIX 990 from 2000](https://www.dpreview.com/reviews/9276144772/nikoncp990/) already had [Focus Confirmation](https://www.instructionsmanuals.com/sites/default/files/2019-06/Nikon-COOLPIX_990-en.pdf#page=62), which emphasised in-focus outlines on the LCD. [Nikon described it as peaking at the time](https://www.dpreview.com/articles/1337157438/nikonmike/). Which digicam is the oldest running a configurable colour overlay remains an open question.

### Experimental JPEG Quality

**Leave Image → JPEG Qual on Auto for Olympus adaptive compression.** Select **Small, Normal, Fine or Best** to request a starting quality for single-shot HQ or SHQ, including the JPEG in RAW+JPEG.

**Best** is the finest fixed EXSpark setting. Olympus Auto can go finer. In one ISO 400 comparison, SHQ Auto saved a 1.91 MB JPEG at scale 12. Best saved a 1.32 MB JPEG at scale 24. Lower scales preserve finer detail. The camera can increase compression to fit its recording budget.

The Olympus menu still controls the recording format. Choosing Best while TIFF is active leaves TIFF selected. RAW samples are unaffected. [See the JPEG and TIFF comparison](versions/c720uz-v2.0/README.md#experimental-jpeg-quality).

### Stock C-720UZ vs EXSpark V2.0

| Feature | Stock Olympus | EXSpark V2.0 |
| --- | :---: | :---: |
| Standard JPEG photography | ✅ | ✅ |
| ISO | Auto, 100, 200, 400 | Olympus settings, 13 fixed steps through 1600 and separate H-ISO 1800 |
| Manual focus | — | Fine and coarse steps, position recall at the saved zoom |
| Live focus aids | — | Red or white peaking and magnification up to 3× |
| JPEG Quality | Olympus recording modes | Experimental preferences for HQ and SHQ |
| 10-bit Bayer RAW on SmartMedia | — | ✅ RAW only or RAW+JPEG |
| RAW and JPEG from one exposure | — | ✅ One shutter press, two files |
| White balance | Auto and lighting presets | ✅ Olympus modes, white paper lock and seven Kelvin presets |
| BULB exposure | — | ✅ Hold the shutter for up to 60 seconds |
| Rear Flash shortcuts | — | ✅ Tap, double tap and hold |
| ISO shortcut | Olympus menu | ✅ Opens the Olympus ISO page |
| Live EXSGUI | — | ✅ Six tabs and eight visible rows |
| Playback Protect and raised-flash controls | ✅ | ✅ |
| Read-only USB diagnostics during shooting | — | ✅ |
| Normal USB card browsing | ✅ | — |

### JPEG, RAW or RAW+JPEG

**Keep the Olympus JPEG and the 10-bit sensor data from the same exposure.** Set Olympus to single-shot HQ or SHQ. In **Features → RAW**, press **OK** to cycle through **Off**, **RAW** and **RAW+JPEG**. The setting stays active across shots until you change it or restart.

| Setting | What goes on the card |
| --- | --- |
| Off | The usual Olympus photograph |
| RAW | One 10-bit `.RAW` file |
| RAW+JPEG | The `.RAW` file first, then an Olympus `.JPG` with its own file number |

Leave space for both files and wait for the card light to finish. If the second write fails, the RAW file can still be intact. The optional [leaf photo](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/P1010010.JPG) still arms one RAW shot from playback.

| RAW file | C-720UZ |
| --- | --- |
| Sensor plane | 2,016 × 1,500 · 3,024,000 samples |
| Storage | 10 bits per sample in 16-bit words · 6,048,000 bytes |
| DNG | Native Bayer mosaic · suggested crop 1,984 × 1,488 |
| Lightroom AI Denoise | ✅ Tested on a native Bayer DNG converted from C-720UZ RAW |

In earlier camera tests at ISO 100 and 400, the paired JPEGs closely matched ordinary Olympus JPEGs of the same scenes. [RAWSpark](#rawspark) preserved all **3,024,000 samples** in each RAW conversion. DNG colour and white balance remain provisional.

### Custom white balance · C-720UZ

Choose **Features → White Bal** for **3000, 3700, 4000, 4500, 5500, 6500 or 7500 K**. To match the light in the room, set Olympus white balance to **Auto**, select **Set WB** and fill the frame with evenly lit white paper. Let the preview settle and press **OK** to lock it. The crosshair helps you aim. The camera uses the whole frame.

| Olympus Auto WB | EXSpark Set WB · white paper | EXSpark 6500 K |
| :---: | :---: | :---: |
| [![Warm cast on the white sheet behind the box](versions/c720uz-v1.0/samples/auto-wb.JPG)](versions/c720uz-v1.0/samples/auto-wb.JPG) | [![Nearly neutral sheet after locking white balance](versions/c720uz-v1.0/samples/white-paper.JPG)](versions/c720uz-v1.0/samples/white-paper.JPG) | [![Warmer indoor rendering at 6500 K](versions/c720uz-v1.0/samples/6500K.JPG)](versions/c720uz-v1.0/samples/6500K.JPG) |

*Photographed on the C-720UZ at ISO 400 and f/2.8. Auto and 6500 K used 1/10 s. The paper lock used 1/6 s. Click a photograph for the full-size JPEG.*

Compare the upright sheet behind the white box. Locking white balance removes most of the orange cast. The setting affects live view and JPEGs. RAW retains the original sensor values.

### BULB exposures

Turn on **Features → BULB** and close the menu. With the **BULB** indicator visible and the flash head down, fully press and hold the shutter. Release it to end the exposure. The camera stops automatically at about **60 seconds** even if you keep holding.

In V1.0, BULB was tested in **P, A and M**. EXIF may show the original shutter speed, even when the exposure lasted several seconds.

### Rear Flash shortcuts and live EXSGUI

With the flash head down, **hold rear Flash for one second** to open EXSGUI with the default settings. A tap toggles RAW and a double tap is unassigned. Set **Flash Tap**, **Double Tap** and **Flash Hold** independently to **EXSGUI**, **RAW**, **RAW+JPEG**, **ISO** or **None**. The ISO shortcut restores the Olympus ISO setting and opens the native page.

| Features | Display |
| :---: | :---: |
| ![Capture, Flash gestures, BULB and white balance](versions/c720uz-v2.0/screens/features.png) | ![Panel theme, row navigation and cursor recall](versions/c720uz-v2.0/screens/display.png) |
| **Status** | **Help** |
| ![Preference availability and RAW dimensions](versions/c720uz-v2.0/screens/status.png) | ![Gesture timing and navigation](versions/c720uz-v2.0/screens/help.png) |

*EXSGUI screens captured in emulation.* Use Left/Right for tabs, Up/Down to move and OK to change a setting. Look for **KEY SAVED** to confirm that your shortcuts will survive a restart. If you remove every menu shortcut, hold Flash for three seconds to reopen EXSGUI. Raising the flash restores the Olympus controls.

### Live USB diagnostics

[**Download the Windows USB tools**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-USB-V2.0.zip) · [Setup, commands and troubleshooting](versions/c720uz-v2.0/usb/README.md)

The V2.0 monitor passed offline tests with simulated responses. Watch the RAW capture state, check the rear Flash switch and flash head, or record a rolling memory trace while operating the camera by hand. The PC reads diagnostic data. It cannot navigate menus, change settings, stream live video or fire the shutter.

From the extracted tools folder, substitute the camera’s Windows drive letter for `X:`. Start with the identity check.

```powershell
python -B monitor.py probe --volume X:
python -B monitor.py status --volume X: --count 30
```

An earlier diagnostic build read all 16 MiB of SDRAM in **106.1 seconds**. The camera continued running during the sweep, so different pages can represent different moments. A separate V0.1 session observed live view resume while a RAW file was still being written.

> [!WARNING]
> Diagnostic USB replaces normal USB card browsing. Memory can contain photographs and settings. Connect only to a trusted computer, keep captures private and transfer photos with a SmartMedia reader. Decline any Windows prompt to format the camera.

## Olympus CAMEDIA C-2 / D-230

Switch on **High ISO** in EXSGUI to add **500, 640, 800, 1000, 1250 and 1600** to the EXSpark manual ISO picker. The exposure readout shows the selected ISO and the camera records it in JPEG Exif. In M mode, the EV meter responds as you change ISO.

[High ISO controls](#high-iso-on-the-c-2) · [Film simulation](#film-simulation--experimental) · [Manual focus and autofocus](#manual-focus-and-autofocus) · [Custom white balance](#custom-white-balance) · [Lua scripting](#lua-scripting--c-2)

### ISO 500 to 1600 on the C-2

[![Six C-2 photographs of the same room. The wall and cabinet brighten as ISO increases.](versions/c2-v3.3/samples/iso-inspection.png)](versions/c2-v3.3/samples/iso-inspection.png)

*Olympus C-2 · 1/50 s · f/2.8 · Flash off. Left to right, the top row shows ISO **500, 640, 800** and the bottom row shows ISO **1000, 1250, 1600**.*

Look at the wall above the TV and the dark wood of the cabinet. Both get brighter at every step. At ISO 1600, more colour noise appears in the shadows and the bright window loses detail. [Compare the full-resolution crops](versions/c2-v3.3/README.md#fixed-exposure-test).

### High ISO on the C-2

1. Open the marked launcher photo in playback and press **OK/MENU**.
2. In EXSGUI, choose **Features → High ISO** and press **OK** to turn it on. Press **DISPLAY** to close the menu.
3. Return to live view. Press **Down** to open the EXSpark ISO picker, scroll past **400** and press **OK** to confirm.

| Features → High ISO | Manual ISO picker |
| :---: | :---: |
| ![High ISO enabled in EXSGUI](versions/c2-v3.3/screens/high-enabled.png) | ![EXSpark manual ISO picker with 1600 selected](versions/c2-v3.3/screens/picker-1600.png) |

*Emulated menu screens.* High ISO starts off. Enabling it also turns on ISO Mapping. Turning it off while a high value is selected returns ISO to Auto. The Auto range stays at 100–400.

### Stock C-2 vs EXSpark V3.3

| Feature | Stock Olympus | EXSpark V3.3 |
| --- | --- | --- |
| Standard JPEG photography | ✅ | ✅ |
| JPEG + 10-bit CMYG RAW | — | ✅ Four reusable slots |
| Exposure modes | Program auto | ✅ AUTO, A, S and M |
| Shutter speeds | Automatic, 2 s to 1/800 s | ✅ 33 standard settings plus four experimental speeds |
| Aperture selection | Automatic | ✅ f/2.8, f/5.6 or f/9.1 in A and M |
| ISO selection | Auto 100–400 | ✅ Auto, 100, 141, 200, 283, 400 and six optional steps through **1600** |
| Live EV meter | — | ✅ In M |
| RAW histogram | — | ✅ In playback |
| Manual focus | — | ✅ In A, S and M |
| Autofocus modes | Olympus AF | ✅ Stock, Combined and Primary |
| Estimated AF area overlay | — | ✅ |
| White balance | Auto and lighting presets | ✅ Red and blue gains, White Paper and presets |
| Colour shift | — | ✅ Amber–blue and green–magenta, ±9 steps |
| Film simulation | — | ✅ Experimental FILM recipes |
| Lua scripts and EXSAPI overlays | — | ✅ |
| Still playback and playback magnification | ✅ | ✅ |
| Burst, Movie, Panorama and 2 in 1 | ✅ | — |
| Shooting digital zoom and DPOF writing | ✅ | — |

Press **Up** in live view to cycle exposure modes. Press **Down** to select ISO and **OK** to confirm. Extended speeds add 2.5 s, 3.2 s, 4 s and 1/1000 s. The last can still read 1/800 s in EXIF. Actual duration has not been independently measured.

**Movie recording and playback are disabled.** Back up existing movies and use a computer for playback.

### One exposure, two interpretations

| Original Olympus JPEG | EXSpark RAW developed in Lightroom |
| :---: | :---: |
| ![Olympus JPEG of two cameras and an instax box](versions/fw-v2.3-build3-core-v0.10/preview/P1010012.JPG) | ![The same exposure developed in Lightroom](versions/fw-v2.3-build3-core-v0.10/preview/RAW0003-lightroom.jpg) |

*Earlier C-2 sample from a single shutter press.* With RAW enabled, keep the matching JPEG and `.BIN`. **Back up all four slots before reuse.** Flush RAW Slots releases completed files for new shots.

### Film simulation · Experimental

Select **FILM → CHROME 64** and press **OK**. Wait for **SAVED**. Choose **FILM OFF** to restore the WB tab’s settings and normal JPEG processing.

| Film selection | White Paper prompt |
| :---: | :---: |
| ![Chrome 64 selected in a simulated FILM menu](versions/core-v1.3/screens/c2-film.png) | ![Live White Paper prompt in emulation](versions/core-v1.3/screens/c2-set-wb.png) |

*Emulated screens. Chrome 64 is included. The second recipe shown is a test example.*

[Chrome 64](versions/core-v1.3/CHROME64.FLM) adjusts the original Olympus JPEG processing through white balance, sharpness and contrast settings. A physical C-2 comparison showed a warmer image. The shutter speed changed between frames, so that comparison cannot isolate contrast. Recipes can differ substantially from their intended look. Shoot RAW + JPEG to keep the sensor data.

### Manual focus and autofocus

Enable **AF → Manual Focus**, select **MF** in A, S or M and half-press to move the lens. The tested camera covered **MF100–116** in normal focus and **MF108–140** in Macro. The ranges overlap. The camera recorded detail at about **7.7 cm** at MF140, though the weave looked sharper at 9.8 cm.

| About 7.7 cm · 1/20 s | About 9.8 cm · 1/15 s |
| :---: | :---: |
| [![MF140 at 7.7 cm, showing the woven ribbon](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-7.7cm.JPG)](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-7.7cm.JPG) | [![MF140 at 9.8 cm, showing sharper ribbon threads](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-9.8cm.JPG)](versions/fw-v3.2-rc1-core-v1.2-rc1/samples/MF140-9.8cm.JPG) |

Stock AF is the default. Combined and Primary use experimental focus scoring. The optional green outline estimates the central check area after a successful half-press. It cannot identify the exact subject.

### Custom white balance

Adjust red and blue gains relative to green, or shift amber–blue and green–magenta by up to nine steps each way. To measure a neutral reference, switch FILM off, enable **WB → White Paper**, return to live view, fill the centre with evenly lit white paper and press **OK** at **SET WB**. Return to playback and wait for **SAVED**.

| Olympus Auto WB | EXSpark Custom WB |
| :---: | :---: |
| ![Warm indoor wall before white balance adjustment](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/samples/auto-wb.JPG) | ![Nearly neutral wall after a white paper reading](versions/fw-v3.2-rc2-core-v1.2-rc2-b3/samples/white-paper.JPG) |

*Physical C-2 comparison using Core V1.2-RC2-B2. Both photographs used 1/50 s, f/2.8 and ISO 400.*

### Lua scripting · C-2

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

## RAWSpark

[**RAWSpark V0.4 for Windows x64**](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016) converts both cameras’ files in one batch. Click **Add files**, select `.BIN` and `.RAW` photographs with Ctrl or Shift, then click **Convert all**. The app checks the capture layout and integrity regardless of Core version.

| Camera | Input | Default output |
| --- | --- | --- |
| C-2 / D-230 | Completed EXR1 `.BIN` | Natural Color and Grayscale DNGs |
| C-720 Ultra Zoom | 2,016 × 1,500 `.RAW` | One native Bayer DNG |

**Lightroom AI Denoise** works with the C-720UZ native Bayer DNG. Convert the `.RAW` in RAWSpark first, then open the DNG in Lightroom and select **Denoise**.

Keep the originals and any matching JPEGs. Existing files are never overwritten. The C-2’s Native CMYG option is experimental. Avoid opening Native CMYG in darktable 5.6.2, which can crash on these files.

## One Core, two architectures

The C-2 runs big-endian SPARC code. The C-720UZ runs little-endian ST20 code. **EXC5** lets the two cameras share one file without having to execute each other’s instructions.

The C-2 loads native code banks. The C-720UZ reads a menu program that its firmware interprets. Through **HAL V1.1**, each firmware advertises its services. The menu hides unavailable controls and skips empty tabs. Compatible Core updates can change menus without another firmware flash. Adding a new camera service can still require firmware changes.

[Core V1.4.1 layouts and compatibility](versions/c2-v3.3/README.md#shared-core)

## Under the hood

| | C-2 / D-230 | C-720 Ultra Zoom |
| --- | --- | --- |
| Processor | 32-bit SPARC · big-endian | 32-bit ST20-C1 · little-endian |
| SDRAM | 8 MiB | 16 MiB |
| NOR flash | 1 MiB | 2 MiB |
| Storage | SmartMedia | SmartMedia |

### RAM and NOR code space

| Headroom in these builds | C-2 V3.3 | C-720UZ V2.0 |
| --- | --- | --- |
| **EXSpark workspace** | **325 KiB** left in the 512 KiB partition before app allocations | **1 MiB (1,048,576 bytes) reserved and unused during live shooting.** Released for review and playback. |
| Resident RAM | 14,647 bytes requested from the shared 30 KiB Olympus heap | 20 bytes left in the fixed USER state area |
| Core limits | **68 bytes** left in the largest stored bank | **10 bytes** left in the menu program cache |
| Firmware code space in NOR | **2,915 bytes** across 18 regions. Largest gap **380 bytes** | **15,858 bytes** contiguous in the 64 KiB extension |

The C-2 reserves 55 KiB for the native Core image, 100 KiB for display storage and 32 KiB for the monitor. The C-720UZ live workspace yields to Olympus when needed. EXSpark keeps persistent state outside it. The menu cache sits inside the fixed USER area.

These figures describe the [C-2 memory limits](versions/c2-v3.3/README.md#memory-and-validation) and [C-720UZ V2.0 allocation](versions/c720uz-v2.0/README.md#memory). They exclude BOOT, calibration, updater code and unverified memory.

[EXS-Harness](https://github.com/FamousMaslina/EXS-Harness) runs selected Olympus routines and EXSpark components in emulation. It supports menu rendering, button replay, storage and allocation tests. Physical cameras provide the final check.

## Roadmap

- Improve film recipe colour and contrast, and calibrate RAW rendering on both cameras.
- Expand C-720UZ USB diagnostics and investigate remote controls.
- Extend scripting and EXSAPI across cameras and investigate additional models.

## Update log

| Date | Camera | EXSpark firmware | Compatible Core | Highlights |
| --- | --- | --- | --- | --- |
| 28 Dec 2026 | C-2 / D-230 | [**V3.3**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) | [**V1.4.1**](versions/c2-v3.3/README.md) | High ISO adds six manual settings from 500 to 1600. The M-mode EV meter responds to the selected ISO. |
| 27 Dec 2026 | C-720UZ | [**V2.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.0) | [**V1.4**](versions/c720uz-v2.0/README.md) and [**V1.4.1**](versions/c2-v3.3/README.md) | ISO through 1600, H-ISO 1800, manual focus, live peaking, 3× preview and experimental JPEG Quality. |
| 27 Dec 2026 | C-720UZ | [**V1.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v1.0) | [**V1.3.1**](versions/c720uz-v1.0/README.md) | RAW+JPEG, white paper WB, seven Kelvin presets, BULB and three configurable Flash gestures. |
| 25 Dec 2026 | C-2 / D-230 | [**V3.2**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-core-v1.3) | [**V1.3**](versions/core-v1.3/README.md) | Shared Core, manual focus, custom white balance and experimental film recipes. |
| 25 Dec 2026 | C-720UZ | [**V0.2**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.2) | [**V1.3**](versions/core-v1.3/README.md) | Live EXSGUI, RAW toggle across shots and remappable Flash button. |
| 24 Dec 2026 | C-720UZ | [V0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.1) | No Core | First C-720UZ release. Open the leaf photo to arm one RAW shot. |
| 23 Dec 2026 | C-2 / D-230 | [**V3.2-RC2**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc2-core-v1.2-rc2-b3) | **V1.2-RC2-B1/2/3**, V1.2-RC1, V1.1 Build3, V1.0.1, V1.0 | White balance and AF visualisation. B2 fixed a White Paper freeze. B3 added a WB tab and Reset WB. |
| 21 Dec 2026 | C-2 / D-230 | [**V3.2-RC1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.2-rc1-core-v1.2-rc1) | **V1.2-RC1**, V1.1 Build3, V1.0.1, V1.0 | Manual focus and experimental AF selection. Earlier Cores use stock AF. |
| 20 Dec 2026 | C-2 / D-230 | [**V3.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.1-core-v1.1) | **V1.1**, V1.0.1, V1.0 | Camera-tested with V1.1 and V1.0.1. V1.0 passed in emulation. |
| 19 Dec 2026 | C-2 / D-230 | [V3.0.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0.1-core-v1.0.1) | **V1.0.1**, V1.0 | Camera-tested with V1.0.1. Core V1.1 requires Firmware V3.1. |
| 19 Dec 2026 | C-2 / D-230 | [V3.0](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.0-core-v1.0) | V1.0 only | Camera-tested as RC2-V3.0 with RC2-V1.0. The loader rejects V1.0.1. |
| 16 Dec 2026 | C-2 / D-230 | [V2.4](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.4-core-v0.11) | V0.11 | AUTO, A, S and M with manual ISO. |
| 15 Dec 2026 | C-2 / D-230 | [V2.3 Build 3](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.3-build3-core-v0.10) | V0.10 | Four RAW slots and manual ISO. |
| 14 Dec 2026 | C-2 / D-230 | [V2.2 Build 1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v2.2-build1-core-v0.8) | V0.8 | One-shot RAW and Exposure OSD. |
| 11 Dec 2026 | C-2 / D-230 | [V1.4.2](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.4.2-core-v0.2.2) | V0.2.2, V0.2.1 | V0.2.2 corrects the reversed LEFT and RIGHT buttons in V0.2.1. |
| 10 Dec 2026 | C-2 / D-230 | [V1.3.1](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1) | V0.1.1 | Fixes UP button handling with the same Core. |
| 10 Dec 2026 | C-2 / D-230 | [V1.3](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1.1) | V0.1.1, V0.1 | First SmartMedia Core loader. |
| 9 Dec 2026 | C-2 / D-230 | [V0.1 dumper](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1) | No Core | Standalone RAM and NOR dumper. |

**Desktop update · 25 Dec 2026** · [RAWSpark V0.4](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016) adds batch conversion for both cameras, independent of Core version.

[Full changelog](CHANGELOG.md) · [All releases and downloads](https://github.com/FamousMaslina/EXSpark/releases)

## Credits & licence

Created by [FamousMaslina](https://github.com/FamousMaslina) · Vibecoded with GPT-6.3 Astra · [Project credits](CREDITS.md)

EXSpark code and tools use [GPL-2.0-only](LICENSE) with the [C-2 firmware combination exception](LICENSE-EXCEPTION). Olympus firmware remains separate third-party material. See [NOTICE](NOTICE) and [COPYRIGHT](COPYRIGHT).
