<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

<!-- cfh-qKEX86OWAAqMFGjA020KKmb94xQ3NqrH -->

[![Camera Firmware Hacks — released](https://camerafirmwarehacks.com/badge/exspark.svg)](https://camerafirmwarehacks.com/projects/exspark) · [**EXSpark website**](https://famousmaslina.github.io/EXSpark/)

# EXSpark

**Custom firmware for the Konica Minolta DiMAGE Z2, Olympus CAMEDIA C-720 Ultra Zoom and Olympus CAMEDIA C-2 / D-230.** Shoot RAW, extend the ISO range and control exposure on three early digital cameras.

[**Explore the DiMAGE Z2**](#konica-minolta-dimage-z2) · [Downloads and compatibility](#latest-releases) · [C-720 Ultra Zoom](#olympus-camedia-c-720-ultra-zoom) · [C-2 / D-230](#olympus-camedia-c-2--d-230) · [RAWSpark](#rawspark)

| **DiMAGE Z2 · ISO 800** | **C-720 Ultra Zoom · ISO 1800** | **C-2 / D-230 · ISO 1600** |
| :---: | :---: | :---: |
| [<img src="assets/PICT0004-Enhanced-NR-2.jpg" alt="DiMAGE Z2 ISO 800 RAW edited in Lightroom with AI Denoise" width="300">](#konica-minolta-dimage-z2) | [<img src="versions/c2-v3.3/samples/c720uz-iso1800.png" alt="C-720 Ultra Zoom ISO 1800 RAW edited in Lightroom" width="300">](#iso-1800-from-one-shutter-press) | [<img src="versions/c2-v3.3/samples/iso1600.png" alt="C-2 camera JPEG at ISO 1600" width="300">](#iso-500-to-1600-on-the-c-2) |
| 1/50 s · f/2.8 | 1/25 s · f/2.8 | 1/50 s · f/2.8 |
| RAW edited in Lightroom | RAW edited in Lightroom | In-camera JPEG |
| [Before and after](#konica-minolta-dimage-z2) | [Compare JPEG and RAW](#iso-1800-from-one-shutter-press) | [Compare six ISO settings](#iso-500-to-1600-on-the-c-2) |

*All three cameras originally topped out at ISO 400. Each photograph shows the highest ISO available with EXSpark. The exposures, framing and processing differ.*

## Latest releases

| | Konica Minolta DiMAGE Z2 | Olympus CAMEDIA C-720 Ultra Zoom | Olympus CAMEDIA C-2 / D-230 |
| --- | --- | --- | --- |
| Firmware | [**V1.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/z2-fw-v1.1) | [**V3.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v3.0) | [**V3.3**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) |
| Base firmware | SX745 · 1.02 | BOOT 1.000 / USER 1.030 | Global SR973 `v973u-75` |
| Hardware abstraction layer | [HAL V1.2 · ARM](#one-core-three-architectures) | [HAL V1.3 · ST20](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#hal) | HAL V1.1 · SPARC |
| **Compatible Core** |[**V1.5**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/CORE.BIN) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) · [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN)| [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) for Scripts · V1.5 and V1.5.1 for the V2.1 menu |[**V1.4.1**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) · [**V1.5**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/CORE.BIN) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) · [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) |
| Still capture | JPEG, 12-bit Bayer RAW or **RAW+JPEG** | JPEG, 10-bit Bayer RAW or **RAW+JPEG** | JPEG or JPEG with 10-bit CMYG RAW |
| EXSGUI | Five tabs on the rear LCD and in the electronic viewfinder | Seven tabs in live view | Six tabs in playback |
| Highlights | ISO 50–800, Quick ISO, live EV meter, [AF labels](#what-the-z2-af-labels-mean) and a seven-level battery display | ISO 80–1800, Auto ISO limits, RAW EXIF and focus peaking | ISO 100–1600, manual exposure and focus, film recipes and Lua scripts |
| **Core V1.6 verified on camera** | ✅ Yes! | ✅ Yes! | ✅ Yes! |

[**DiMAGE Z2 V1.1 + Core V1.5 card ZIP**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/EXSpark-Z2-V1.1-Core-V1.5.zip) · **[Upgrade to Core V1.6](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) (recommended)** · [Z2 installation](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.1/versions/z2-v1.1/INSTALL.md) · [Menu guide](#exsgui-on-the-dimage-z2) · [Release notes and checksums](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.1/versions/z2-v1.1/RELEASE-NOTES.md)

[**C-720UZ V3.0 + Core V1.6 ZIP**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/EXSpark-C720UZ-V3.0-Core-V1.6.zip) · [C-720UZ installation](https://famousmaslina.github.io/EXSpark/install-olympus-c720uz.html) · [V3.0 release notes](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v3.0) · [Update log](#update-log)

[**C-2 firmware V3.3**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/firmware.bin) · [**Shared Core V1.4.1**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) · [Shooting card package](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/EXSpark-Core-V1.4.1.zip) · **[Upgrade to Core V1.6](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) (recommended)** · [C-2 installation](versions/c2-v3.3/INSTALL.md) · [Release notes and checksums](versions/c2-v3.3/RELEASE-NOTES.md)

**Upgrading EXSpark?** Back up your cards first. Install only the firmware that matches your camera model and base firmware version. Follow the installation guide for your camera and keep just one firmware updater on the update card at a time.

**Keep your settings.** Leave your existing preference files, launchers, scripts, recipes, RAW slots and photos in place. Copying the defaults over your own files will reset your settings.

**[Core V1.6](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) is recommended for all three cameras.** To upgrade Core alone, replace only `EXSPARK/CORE/CORE.BIN`. No firmware flash is needed. Z2 V1.0 and V1.1 still show V1.5 in Status. The two Olympus cameras can share one SmartMedia shooting card.

## Konica Minolta DiMAGE Z2

| **ISO 800 · Original RAW rendering** | **ISO 800 · Lightroom edit with AI Denoise** |
| :---: | :---: |
| [![Lightroom rendering of the DiMAGE Z2 ISO 800 RAW before AI Denoise](assets/PICT0004.jpg)](assets/PICT0004.jpg) | [![The same DiMAGE Z2 RAW after AI Denoise and tonal adjustments in Lightroom](assets/PICT0004-Enhanced-NR-2.jpg)](assets/PICT0004-Enhanced-NR-2.jpg) |

*Konica Minolta DiMAGE Z2 · ISO 800 · 1/50 s · f/2.8 · Manual exposure. Select either image to open it at 2,272 × 1,704.*

Both images come from **one shutter press**. EXSpark saved `PICT0004.RAW` with its exposure settings, and [RAWSpark](#rawspark) converted the 12-bit sensor data to a native Bayer DNG. Compare the grain on the cabinet door and the folds of the curtain. The left image shows Lightroom’s initial rendering. The right shows the same frame after **AI Denoise at 50** and adjustments to exposure, tone and colour.

[Custom menus](#exsgui-on-the-dimage-z2) · [Live view](#live-view-on-the-z2) · [AF labels](#what-the-z2-af-labels-mean) · [Stock vs EXSpark](#stock-dimage-z2-vs-exspark-v11) · [RAW and JPEG](#raw-and-jpeg-on-the-z2) · [ISO 800 test](#iso-800-on-the-z2) · [Manual exposure](#manual-exposure-on-the-z2) · [Lightroom settings](#lightroom-settings-for-the-dimage-z2)

### EXSGUI on the DiMAGE Z2

**Tap OK in live view** to open five custom tabs. In **V1.1**, the same controls work on the rear LCD and in the electronic viewfinder (EVF). A yellow bar follows the selected row, and the footer confirms when a change has been saved to the SD card.

| **Features · RAW+JPG** | **Image · ISO 800** | **Display · V1.1** |
| :---: | :---: | :---: |
| ![Features tab with RAW+JPG, Quick ISO and RAW EXIF enabled](assets/z2-features.png) | ![Image tab with ISO 800 selected and Auto ISO limits of 50 and 800](assets/z2-iso800.png) | ![Display tab with the manual meter, ISO, autofocus and battery level enabled](assets/z2-display-v11.png) |

*Menu screens rendered in emulation.* Use **Left/Right** to switch tabs, **Up/Down** to select a row and **OK** to change its value. Press **MENU** or select **CLOSE** to return to the camera display.

| Tab | What you can do |
| --- | --- |
| **Features** | Choose JPG, RAW or RAW+JPG. Enable RAW EXIF, assign Quick ISO to the Flash button or skip the startup date prompt. |
| **Image** | Choose a fixed ISO or set the lower and upper limits for extended Auto ISO. |
| **Display** | Choose which live readings to show and whether scrolling wraps at the ends of a list. |
| **Status** | Check the firmware, Core and HAL versions and see whether the camera can save preferences. |
| **Help** | Review the controls without leaving live view. |

### Live view on the Z2

**V1.1 brings EXSGUI, Quick ISO and the live meter to the viewfinder.** With the Flash button assigned to ISO, you can frame a shot in the EVF, change sensitivity and watch the meter respond without switching to the rear LCD. The fix and the new display controls have been tested on a DiMAGE Z2. Both Z2 V1.0 and V1.1 support Core V1.5, V1.5.1 and V1.6. The Z2 displays V1.5 with all three files because its menu is unchanged. The firmware applies the Auto ISO limits selected in the Image tab.

Press **OK**, then **Right** twice to reach **Display**. Each readout has its own switch. The manual meter and ISO display default to on. AF and battery level default to off.

| Setting | What appears in live view |
| --- | --- |
| **M EV METER** | In manual mode, see how far your exposure is above or below the camera’s reading. |
| **ISO OSD** | Show or hide the EXSpark ISO value. Turning it off keeps your fixed ISO or extended Auto ISO settings in effect. |
| **AF OSD** | See the [latest autofocus decision](#what-the-z2-af-labels-mean) when you half-press the shutter. |
| **BAT LEVEL** | Read the camera’s seven battery levels, **100, 80, 65, 50, 25, 5 and 2**. The stock icon looks the same at the first four levels. `BAT --` means the reading is unavailable. |

With all four enabled in M mode, the readings fit on one line. For example, **`M-1.0 ISO400 HYB BAT50`** means one stop below the meter reading, ISO 400, a passive distance estimate accepted by the camera and battery level 50. Battery values are approximate. They don’t measure voltage or predict how many shots remain.

### What the Z2 AF labels mean

The Z2’s Rapid AF combines two ways of finding focus. A separate **passive sensor** estimates the distance to your subject. **Video AF** checks sharpness on the main CCD, even when you’re shooting stills.

Turn on **Display → AF OSD** and half-press the shutter. The label shows the latest search decision and can stay on screen until the next search. **Use the Z2’s own focus signal to check for a lock.** When all four readouts share one line, the camera drops the `AF` prefix.

| AF label | Compact label | What the camera did |
| --- | --- | --- |
| **AF HYB** | `HYB` | Accepted the passive sensor’s distance estimate to guide the lens toward focus. |
| **AF VIDEO** | `VIDEO` | Tried the passive sensor and rejected its first estimate. The camera can continue searching with the main CCD. |
| **AF SCAN** | `SCAN` | Started a focus search without recording a passive measurement at this step. This can be normal at wide angle. |
| **AF RETRY** | `RETRY` | Tried the passive sensor later in the search. The label alone doesn’t tell you whether that attempt succeeded. |
| **AF --** | `--` | No clear reading is available. You may see this before focusing or during continuous AF. |

**Why can the lens move back and forth even after HYB?** The distance estimate gives the lens a starting point. The camera can still widen its search. Lens movement alone can’t tell you which sensor was used.

### Stock DiMAGE Z2 vs EXSpark V1.1

| Feature | Stock Konica Minolta | EXSpark V1.1 |
| --- | --- | --- |
| JPEG quality | Fine, Standard or Economy | ✅ All three, including with RAW+JPEG |
| 12-bit Bayer RAW on SD | — | ✅ RAW alone or RAW+JPEG |
| Exposure data in RAW | — | ✅ Optional RAW EXIF for standalone and paired shots |
| Fixed ISO | 50, 100, 200 and 400 | ✅ 13 steps from **50 to 800** |
| Auto ISO | 50–200, fixed at 100 in M mode | ✅ Extended range with adjustable minimum and maximum ISO |
| Flash button | Five assignable functions | ✅ Adds **Sensitivity** for Quick ISO |
| Exposure feedback in M mode | Shutter speed and aperture turn red for large exposure errors | ✅ Live meter in thirds of a stop, up to ±3 EV |
| Startup date prompt | Appears when the clock is unset | ✅ Optional **Skip Date** setting |
| Live EXSGUI | — | ✅ Five tabs on the LCD and EVF, with preferences saved to SD |
| Autofocus feedback | Focus area and lock status | ✅ Optional search labels for hybrid AF, Video AF, scans and retries |
| Battery feedback | Battery icon | ✅ Optional seven-level readout alongside the stock icon |

*Stock controls are described in the [DiMAGE Z2 instruction manual](https://upload.cyfrowe.pl/cyfrowe/instrukcje/aparaty/minolta/minolta_z2_eng.pdf), pages 38, 54, 62 and 65.*

### RAW and JPEG on the Z2

In **Features → Save As**, select **RAW** to save only the sensor data, or **RAW+JPG** to keep the camera’s JPEG too. Both files share a number, such as `PICT0001.RAW` and `PICT0001.JPG`. Each RAW uses about **5.6 MiB** of card space. Allow additional room for the JPEG.

Enable **Features → RAW EXIF** before shooting to record ISO, shutter speed, aperture and exposure mode. [RAWSpark V0.5](#rawspark) writes these values into the DNG’s standard EXIF fields, even when you shoot RAW alone. The DNG retains all 2,288 × 1,710 sensor samples with a suggested 2,272 × 1,704 crop.

### ISO 800 on the Z2

Set **Features → Flash Key → ISO** to open the Image tab with the Flash button. You can also select **Sensitivity** in the camera’s **Key func.** menu. For automatic sensitivity, enable **Ext Auto** and choose **Min Auto** and **Max Auto**. For example, try **100–400** in daylight and raise the ceiling to **800** indoors.

| Fixed sensitivities | ISO values |
| --- | --- |
| Stock steps | 50 · 100 · 200 · 400 |
| Added intermediate steps | 64 · 80 · 125 · 160 · 250 · 320 |
| Above the stock limit | **500 · 640 · 800** |

**How much does ISO 800 add?** At **1/50 s and f/2.8**, the RAW signal nearly doubled from ISO 400 to 800. Each of the four standalone RAW files recorded the selected ISO.

| ISO | 400 | 500 | 640 | 800 |
| --- | ---: | ---: | ---: | ---: |
| Measured signal relative to ISO 400 | 1.00× | 1.25× | 1.59× | **1.99×** |

These figures are the median ratios of the green-channel signal in 442 matching areas on the right side of the scene. They measure relative gain in this scene. Absolute ISO calibration remains unverified.

### Manual exposure on the Z2

Select **M** and turn on **Display → M EV Meter**. The meter shows how far your selected exposure is above or below the camera’s reading, in thirds of a stop. **M −1.0EV** means one stop below the reference. **M --.-EV** means the camera has no usable reading.

### Lightroom settings for the DiMAGE Z2

The [ISO 800 comparison](#konica-minolta-dimage-z2) uses Lightroom Classic 12.3. Apply **AI Denoise at 50** to the native Bayer DNG, then use these settings on the enhanced DNG. The values come from the final `PICT0004-Enhanced-NR-2.jpg` export.

| Adjustment | Final export |
| --- | --- |
| Profile and tone curve | Embedded · Linear |
| White balance | As Shot · 6500 K · Tint +10 |
| Exposure and contrast | +0.31 EV · −4 |
| Highlights and shadows | −100 · −6 |
| Whites and blacks | −33 · −27 |
| Texture, clarity and dehaze | 0 · 0 · 0 |
| Vibrance and saturation | −33 · +1 |
| Sharpening | Amount 40 · Radius 1.0 · Detail 25 · Masking 0 |
| Additional luminance and colour noise reduction | 0 · 0 |

## Olympus CAMEDIA C-720 Ultra Zoom

ISO 80–1800, adjustable Auto ISO limits, manual focus and focus peaking are available in live view. RAW and RAW+JPEG save exposure data by default. V3.0 adds [EXSLUA3 scripting](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html) for interval shooting and ISO bracketing.

[ISO and exposure](#extended-iso) · [Manual focus](#manual-focus-on-the-c-720uz) · [Focus peaking](#focus-peaking) · [JPEG Quality · Experimental](#experimental-jpeg-quality) · [PC Link](#usb-preview-and-control)

### ISO 1800 from one shutter press

| Olympus HQ JPEG | Matching RAW developed in Lightroom |
| :---: | :---: |
| [![ISO 1800 camera JPEG with colour noise in the cabinet and shadows](versions/c720uz-v2.0/samples/ISO1800-camera.jpg)](versions/c720uz-v2.0/samples/ISO1800-camera.jpg) | [![Same exposure developed from the Bayer RAW, showing the embroidered curtain and red fabric](versions/c720uz-v2.0/samples/ISO1800-RAW-Lightroom.jpg)](versions/c720uz-v2.0/samples/ISO1800-RAW-Lightroom.jpg) |

*Olympus CAMEDIA C-720 Ultra Zoom · ISO 1800 · 1/25 s · f/2.8 · 6.4 mm · Flash off. Select either photo to open it at 1984 × 1488.*

The JPEG shows how the camera rendered the scene. Look at the coloured speckles across the dark wood and the red upholstery. The same shutter press also saved the sensor data, so the weave of the fabric and the curtain embroidery could be brought out in Lightroom without another exposure.

[RAWSpark](#rawspark) converted the RAW to a native Bayer DNG. The edit used Lightroom Classic 12.3, AI Denoise at 60 and adjustments to exposure, colour and contrast. The camera JPEG has only its serial field cleared. The right image is the final Lightroom export.

[Download the comparison slider, photos and Lightroom preset](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-V2.0-ISO1800-showcase.zip) · [See the edit settings](versions/c720uz-v2.0/README.md#lightroom-settings)

### Extended ISO

With the flash head down, **hold the rear Flash button for one second** to open EXSGUI using the default shortcuts. From Features, press Left once for Scripts, twice for MF or three times for Display. Press Right once for Image. Use **Up/Down** to select a row and **OK** to change its value.

The Olympus ISO menu retains Auto, 100, 200 and 400. The **Image** tab adds ISO 80, intermediate steps, higher sensitivities and Auto ISO limits. The EV meter responds to the selected ISO in M mode. After a shot, the camera displays the ISO in live view and records it in the JPEG’s EXIF data.

| Image control | Choices |
| --- | --- |
| **ISO STD** | Olympus · **80** · 100 · 125 · 160 · 200 · 250 · 320 · 400 · **500 · 640 · 800 · 1000 · 1250 · 1600** |
| **H-ISO 1800** | Switch off to restore the previous ISO STD choice. |
| **EXT AUTO** | Off by default. Enable to use your own Auto ISO limits. |
| **MIN AUTO / MAX AUTO** | ISO 80–1600. The default range is 100–400. |

| ISO 1600 | H-ISO 1800 |
| :---: | :---: |
| ![Image tab with standard ISO set to 1600](versions/c720uz-v3.0/screens/image-1600.png) | ![Image tab with H-ISO 1800 enabled](versions/c720uz-v3.0/screens/image-1800.png) |

*Emulated menu screens.* With **ISO STD** highlighted, use Left or Right to change ISO. Press Down before changing tabs. To use **EXT AUTO**, choose **Olympus**, turn H-ISO off and set Olympus ISO to Auto. Use **MIN AUTO** and **MAX AUTO** to set the range. Manual exposure keeps its fixed ISO. With both settings files in place, ISO preferences survive a restart. JPEG Quality returns to Auto.

**How much does 1800 add?** At a fixed 1/10 s and f/2.8, measured RAW signal rose to **2.52× at ISO 1000**, **3.99× at 1600** and **4.51× at 1800** relative to ISO 400. Moving from ISO 1600 to 1800 added **0.18 EV**. In that scene, more highlights clipped at 1800. Use 1600 when highlights matter and 1800 when the extra sensitivity is worth the tradeoff. [See the fixed-exposure test](versions/c720uz-v2.0/README.md#fixed-exposure-test).

### AF Tune

**AF Tune 1.0** is an optional shortcut for repeated shots at full optical zoom. Start in single-shot AF with the dial at P/A/S/M, digital zoom off and the flash down. Enable **Image → AF Tune**. After a lock, release the shutter fully and half-press again within about eight seconds. Only some focus distances qualify. Wide and middle zoom use the Olympus search.

Turn on **Display → AF Label** to see **AF** for the usual search, **AF+** for a shorter sweep, **AF-R** for a full retry and **MF** for manual focus. **AF Retry → Auto** allows one full retry after a doubtful short search. Use the Olympus indicator to confirm focus. AF Tune starts off and remains experimental.

### Manual focus on the C-720UZ

Start in single-shot autofocus with the flash head down. Set the optical zoom, select **MF → Manual → On** and close the menu.

| Manual focus and magnification | Peaking area and density |
| :---: | :---: |
| ![MF tab with fine steps and 2× preview](versions/c720uz-v3.0/screens/mf-options.png) | ![MF tab with red peaking and 75 percent density](versions/c720uz-v3.0/screens/density-3.png) |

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

*Emulated views of the same test chart.* The default setting marks individual points. Choose **20%, 50%, 75% or 100%** for connected outlines. Higher density and wider coverage can take longer to refresh. Olympus warnings and shooting information retain priority.

#### The oldest digicam running focus peaking?

The [C-720 Ultra Zoom dates to 2002](https://www.olympus.co.jp/jp/news/2002a/nr020513c720uzj.html). With EXSpark V2.0 in 2026, it may be one of the oldest digicams running modern colour focus peaking. You can choose the overlay colour, sensitivity, coverage and density.

The [Nikon COOLPIX 990 from 2000](https://www.dpreview.com/reviews/9276144772/nikoncp990/) already had [Focus Confirmation](https://www.instructionsmanuals.com/sites/default/files/2019-06/Nikon-COOLPIX_990-en.pdf#page=62), which emphasised in-focus outlines on the LCD. [Nikon described it as peaking at the time](https://www.dpreview.com/articles/1337157438/nikonmike/). Which digicam is the oldest running a configurable colour overlay remains an open question.

### Experimental JPEG Quality

**Leave Image → JPEG Qual on Auto for Olympus adaptive compression.** Select **Small, Normal, Fine or Best** to request a starting quality for single-shot HQ or SHQ, including the JPEG in RAW+JPEG.

**Best** is the finest fixed EXSpark setting. Olympus Auto can go finer. In one ISO 400 comparison, SHQ Auto saved a 1.91 MB JPEG at scale 12. Best saved a 1.32 MB JPEG at scale 24. Lower scales preserve finer detail. The camera can increase compression to fit its recording budget.

The Olympus menu still controls the recording format. Choosing Best while TIFF is active leaves TIFF selected. RAW samples are unaffected. [See the JPEG and TIFF comparison](versions/c720uz-v2.0/README.md#experimental-jpeg-quality).

### Stock C-720UZ vs EXSpark V3.0

| Feature | Stock Olympus | EXSpark V3.0 |
| --- | :---: | :---: |
| Standard JPEG photography | ✅ | ✅ |
| ISO | Auto, 100, 200, 400 | Olympus settings, 14 steps from 80 to 1600, Auto ISO limits and separate H-ISO 1800 |
| Manual focus | — | Fine and coarse steps, position recall at the saved zoom |
| Live focus aids | — | Red or white peaking and magnification up to 3× |
| JPEG Quality | Olympus recording modes | Experimental preferences for HQ and SHQ |
| 10-bit Bayer RAW on SmartMedia | — | ✅ RAW only or RAW+JPEG |
| RAW and JPEG from one exposure | — | ✅ One shutter press, two files |
| White balance | Auto and lighting presets | ✅ Olympus modes, white paper lock and seven Kelvin presets |
| BULB exposure | — | ✅ Hold the shutter for up to 60 seconds |
| Rear Flash shortcuts | — | ✅ Tap, double tap and hold |
| ISO shortcut | Olympus menu | EXSpark Image tab or Olympus ISO page |
| Live EXSGUI | — | ✅ Seven tabs and eight visible rows |
| Playback Protect and raised-flash controls | ✅ | ✅ |
| USB preview and single-shot control | — | ✅ PC Link |
| Normal USB card browsing | ✅ | — |

**EXSLUA3 · Program your own shooting sequence**

The C-720UZ can run your code straight from SmartMedia. The `BRACKET.LUA` example below takes three single shots at ISO 100, 200 and 400. To change the sequence, edit the `levels` array. The loop picks up its length automatically.

```lua
--@ram 512
local levels = {100, 200, 400}
local old = exs.iso()
local function frame(iso)
    exs.set_iso(iso)
    exs.sleep(1000)
    exs.shoot()
end
if exs.has("set_iso") and exs.has("shoot") then
    for i = 1, #levels do frame(levels[i]) end
    exs.set_iso(old)
end
```

`--@ram 512` requests 512 bytes of working memory. `exs.has()` checks which operations the firmware exposes. Before each shot, the script sets ISO and waits one second. On normal completion it restores the initial ISO. If you interrupt the run, check ISO before shooting again.

**What changed on the camera?** At f/2.8 in Program AE, the JPEGs recorded **1/2, 1/3 and 1/6 s**. In Manual, all three stayed at **f/2.8 and 1/30 s** and each frame was brighter than the last. A separate shot after the Program AE run confirmed that ISO had returned to 800.

**Build it yourself.** The V3.0 ZIP includes the Lua sources, ready-to-run `.XL3` files and a Python 3 compiler. From the extracted folder, run

```sh
python exslua3.py examples/BRACKET.LUA -o compiled
```

Copy `compiled/BRACKET.XL3` into `SCRIPTS` on the shooting card. Restart the camera, turn off PC Link and choose single-shot mode. In **Scripts**, select **BRACKET** with OK, then press OK on **RUN**.

<p align="center"><img src="versions/c720uz-v3.0/screens/scripts.png" width="48%" alt="Scripts tab with TEST selected"> <img src="versions/c720uz-v3.0/screens/output.png" width="48%" alt="Completed TEST script showing OUTPUT 55"></p>

*Emulated menu screens.* Try **TEST** to calculate the sum of 1 through 10 without firing the shutter. Reopen Scripts to see **OUTPUT 55**. **INTERVAL** takes three photographs and waits five seconds after each of the first two saves.

EXSLUA3 supports an integer subset of Lua with functions, recursion and fixed-size arrays. The VM streams bytecode from the card, so a 64 KiB source script can run with just 3 KiB of variable and call storage. Extended mode accepts up to 256 KiB of source. Both size limits were tested in emulation.

[Three example scripts](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#examples) · [Compiler guide](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#compile) · [Language and memory limits](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#language) · [All 81 HAL V1.3 calls](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#hal)

### JPEG, RAW or RAW+JPEG

**Keep the Olympus JPEG and the 10-bit sensor data from the same exposure.** Set the camera to single-shot HQ or SHQ. In **Features → RAW**, press **OK** to cycle through **Off**, **RAW** and **RAW+JPEG**. The setting stays active across shots until you change it or restart.

| Setting | What goes on the card |
| --- | --- |
| Off | The usual Olympus photograph |
| RAW | One 10-bit `.RAW` file |
| RAW+JPEG | The `.RAW` file first, then an Olympus `.JPG` with its own file number |

Leave space for both files and wait for the card light to go out. If the second write fails, the RAW file can still be intact. The optional [leaf photo](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/P1010010.JPG) still arms one RAW shot from playback.

**Features → RAW EXIF** starts on. For RAW and RAW+JPEG, **RAWSpark V0.6.1 Build 0021** reads shutter speed, aperture, ISO and exposure mode from the RAW and writes standard DNG EXIF fields. You can convert the RAW on its own. Switch RAW EXIF off before shooting if you use an older converter. Wait for **SAVED** to keep your choice.

Two C-720UZ RAW files taken at ISO 1250, 1/4 s and f/2.8 in Program AE retained those settings and all 3,024,000 samples in DNG. BULB time is approximate.

| RAW file | C-720UZ |
| --- | --- |
| Sensor plane | 2,016 × 1,500 · 3,024,000 samples |
| Storage | 10 bits per sample in 16-bit words · 6,048,000 bytes |
| DNG | Native Bayer mosaic · suggested crop 1,984 × 1,488 |
| Lightroom AI Denoise | ✅ Tested on a native Bayer DNG converted from C-720UZ RAW |

In earlier camera tests at ISO 100 and 400, the paired JPEGs closely matched ordinary Olympus JPEGs of the same scenes. [RAWSpark](#rawspark) preserved all **3,024,000 samples** in each RAW conversion. DNG colour and white balance remain provisional.

### Custom white balance · C-720UZ

Choose **Features → White Bal** for **3000, 3700, 4000, 4500, 5500, 6500 or 7500 K**. To match the light in the room, set Olympus white balance to **Auto**, select **Set WB** and fill the frame with evenly lit white paper. Let the preview settle and press **OK** to lock it. The crosshair helps you aim. The camera measures the whole frame.

| Olympus Auto WB | EXSpark Set WB · white paper | EXSpark 6500 K |
| :---: | :---: | :---: |
| [![Warm cast on the white sheet behind the box](versions/c720uz-v1.0/samples/auto-wb.JPG)](versions/c720uz-v1.0/samples/auto-wb.JPG) | [![Nearly neutral sheet after locking white balance](versions/c720uz-v1.0/samples/white-paper.JPG)](versions/c720uz-v1.0/samples/white-paper.JPG) | [![Warmer indoor rendering at 6500 K](versions/c720uz-v1.0/samples/6500K.JPG)](versions/c720uz-v1.0/samples/6500K.JPG) |

*Photographed on the C-720UZ at ISO 400 and f/2.8. Auto and 6500 K used 1/10 s. The paper lock used 1/6 s. Click a photograph for the full-size JPEG.*

Compare the upright sheet behind the white box. Locking white balance removes most of the orange cast. The setting affects live view and JPEGs. RAW retains the original sensor values.

### BULB exposures

Turn on **Features → BULB** and close the menu. With the **BULB** indicator visible and the flash head down, fully press and hold the shutter. Release it to end the exposure. The camera stops automatically at about **60 seconds** even if you keep holding.

In V1.0, BULB was tested in **P, A and M**. EXIF may show the original shutter speed, even when the exposure lasted several seconds.

### Rear Flash shortcuts and live EXSGUI

With the flash head down, hold rear Flash for one second to open EXSGUI. By default a tap toggles RAW and a double tap is unassigned. Set **Flash Tap**, **Double Tap** or **Flash Hold** to **EXSGUI**, **RAW**, **RAW+JPEG**, **EXS ISO**, **OLY ISO** or **None**. EXS ISO opens the Image tab. OLY ISO clears the EXSpark override and opens the Olympus ISO menu.

| Features | Display |
| :---: | :---: |
| ![Capture, Flash gestures, BULB and white balance](versions/c720uz-v3.0/screens/features.png) | ![Panel theme, row navigation and cursor recall](versions/c720uz-v3.0/screens/display.png) |
| **Status** | **Help** |
| ![Preference availability and RAW dimensions](versions/c720uz-v3.0/screens/status.png) | ![Gesture timing and navigation](versions/c720uz-v3.0/screens/help.png) |

*EXSGUI screens captured in emulation.* Use Left/Right for tabs, Up/Down to move and OK to change a setting. Look for **SAVED** to confirm that your shortcuts will survive a restart. If you remove every menu shortcut, hold Flash for three seconds to reopen EXSGUI. Raising the flash restores the Olympus controls. To run a script, turn off **Display → PC Link**, select single-shot mode and press Left from **Features**. Choose one script with OK, then press OK on **RUN**. [Scripts and examples](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#examples)

### USB preview and control

Enable **Display → PC Link** on the camera to use a 128 × 84 grayscale preview, navigate supported Olympus menus and take a single photo from Windows. PC Link starts off. Turn it off again before using manual focus or running a script.

**Known issue.** Opening EXSGUI from the PC can close it immediately. Use the rear Flash button to open it on the camera.

[Windows setup and controls](https://famousmaslina.github.io/EXSpark/olympus-c720uz-usb-monitor.html)

> [!WARNING]
> Diagnostic USB replaces normal USB card browsing. Memory can contain photographs and settings. Connect only to a trusted computer, keep captures private and transfer photos with a SmartMedia reader. Decline any Windows prompt to format the camera.

## Olympus CAMEDIA C-2 / D-230

Switch on **High ISO** in EXSGUI to add **500, 640, 800, 1000, 1250 and 1600** to the EXSpark manual ISO picker. The exposure readout shows the selected ISO and the camera records it in the JPEG’s EXIF data. In M mode, the EV meter responds as you change ISO.

[High ISO controls](#high-iso-on-the-c-2) · [Film simulation](#film-simulation--experimental) · [Manual focus and autofocus](#manual-focus-and-autofocus) · [Custom white balance](#custom-white-balance) · [Lua scripting](#lua-scripting--c-2)

### ISO 500 to 1600 on the C-2

[![Six C-2 photographs of the same room. The wall and cabinet brighten as ISO increases.](versions/c2-v3.3/samples/iso-inspection.png)](versions/c2-v3.3/samples/iso-inspection.png)

*Olympus CAMEDIA C-2 · 1/50 s · f/2.8 · Flash off. Left to right, the top row shows ISO **500, 640, 800** and the bottom row shows ISO **1000, 1250, 1600**.*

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

Press **Up** in live view to cycle exposure modes. Press **Down** to select ISO and **OK** to confirm. Extended speeds add 2.5 s, 3.2 s, 4 s and 1/1000 s. EXIF may still show 1/800 s when you select 1/1000 s. The actual exposure time has not been independently measured.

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

[Chrome 64](versions/core-v1.3/CHROME64.FLM) adjusts the original Olympus JPEG processing through white balance, sharpness and contrast settings. A physical C-2 comparison showed a warmer image. The shutter speed changed between frames, so that comparison cannot isolate contrast. Recipes can differ substantially from their intended look. Shoot RAW+JPEG to keep the sensor data.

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

[**RAWSpark V0.6.1 for Windows x64**](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.6.1-b0021) converts files from all three cameras in one batch. Click **Add files**, select `.BIN` and `.RAW` photographs with Ctrl or Shift, then click **Convert all**.

| Camera | Input | Default output |
| --- | --- | --- |
| Konica Minolta DiMAGE Z2 | 2,288 × 1,710 `.RAW` | Native Bayer DNG with standard exposure tags when RAW EXIF was enabled |
| Olympus CAMEDIA C-720 Ultra Zoom | 2,016 × 1,500 `.RAW` | One native Bayer DNG with available EXIF |
| Olympus CAMEDIA C-2 / D-230 | Completed EXR1 `.BIN` | Natural Color and Grayscale DNGs |

**Lightroom AI Denoise** has been tested successfully on native Bayer DNGs from both the [Konica Minolta DiMAGE Z2](#konica-minolta-dimage-z2) and the [Olympus CAMEDIA C-720 Ultra Zoom](#iso-1800-from-one-shutter-press). Convert the `.RAW` file in RAWSpark, open the DNG in Lightroom and select **Denoise**.

Keep the originals and any matching JPEGs. Existing files are never overwritten. The C-2’s Native CMYG option is experimental. Opening these files in darktable 5.6.2 can cause it to crash.

## One Core, three architectures

**Core V1.6** contains the programs for all three cameras in a single `CORE.BIN` file. Each camera reads its own section of the EXC5 file. The DiMAGE Z2 and C-720 Ultra Zoom interpret menu programs in firmware. The C-2 / D-230 loads native code banks.

The hardware abstraction layer (HAL) connects scripts and menus to the camera. The C-720UZ uses HAL V1.3 with firmware V3.0. The DiMAGE Z2 uses HAL V1.2 and the C-2 uses HAL V1.1. Z2 Status keeps the V1.5 menu label.

Core V1.6 also works on C-720UZ V2.1 with the six-tab menu. The seventh tab and EXSLUA3 require both firmware V3.0 and Core V1.6. Core V1.6 ran on all three cameras with C-720UZ V3.0, DiMAGE Z2 V1.1 and C-2 V3.3. Z2 V1.0 also passed the menu and settings checks in emulation.

[Core V1.5 layout and HAL V1.2](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.1/versions/z2-v1.1/README.md#core-v15-and-hal-v12) · [Olympus Core V1.4.1 layout](versions/c2-v3.3/README.md#shared-core) · [EXSLUA3 and HAL V1.3](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#hal)

## Under the hood

| | Konica Minolta DiMAGE Z2 | Olympus CAMEDIA C-720 Ultra Zoom | Olympus CAMEDIA C-2 / D-230 |
| --- | --- | --- | --- |
| Processor | 32-bit ARM · little-endian | 32-bit ST20-C1 · little-endian | 32-bit SPARC · big-endian |
| Memory | [32 MB](https://www.konicaminoltasupport.com/fileadmin/camera_minolta/Training/t2725e.pdf#page=10) | 16 MiB | 8 MiB |
| NOR flash | 2 MiB readback | 2 MiB | 1 MiB |
| Storage | SD · FAT16 | SmartMedia | SmartMedia |

### RAM and NOR code space

| Headroom in these builds | DiMAGE Z2 V1.1 | C-720 Ultra Zoom V3.0 | C-2 / D-230 V3.3 |
| --- | --- | --- | --- |
| **EXSpark workspace** | **1 MiB** reserved during live shooting when the capture buffers allow it | **1 MiB** reserved and unused during live shooting | **325 KiB** left in the 512 KiB partition before app allocations |
| Resident RAM | **2,175 bytes** requested from the camera’s memory pool, including alignment | 9,560 bytes of fixed USER state | 14,647 bytes requested from the shared 30 KiB Olympus heap |
| Core limits | **30 bytes** left in the 1,024-byte menu cache | **10 bytes** left in the menu program cache | **68 bytes** left in the largest stored bank |
| Firmware code space in NOR | **4,040 bytes** left under the update image size limit | **52,843 bytes** remain in the first two 64 KiB extension sectors | **2,915 bytes** across 18 regions. The largest gap is **380 bytes**. |

The DiMAGE Z2 menu uses 994 bytes. The V1.1 firmware extension uses 15,760 of the 19,800 bytes available under the image size limit. The Z2 and C-720UZ release their live-view reservations for review and playback. Both keep persistent state outside that space. Exclusive access to the Z2 reservation remains unverified.

The C-2 reserves 55 KiB for the native Core image, 100 KiB for display storage and 32 KiB for the monitor. The C-720UZ menu cache sits inside the fixed USER area. See the [C-2 memory limits](versions/c2-v3.3/README.md#memory-and-validation) and [C-720UZ V2.0 allocation](versions/c720uz-v2.0/README.md#memory). The figures exclude BOOT, calibration data, updater code and unverified memory. The C-720UZ reads scripts from the card and uses up to 3,072 bytes of fixed RAM for variables and execution. The live-view MiB stays unused.

[EXS-Harness](https://github.com/FamousMaslina/EXS-Harness) emulates selected routines from all three cameras and parts of EXSpark. It supports menu rendering, button replay, storage and allocation tests. Physical cameras provide the final check.

## Roadmap

- Improve film recipe colour and contrast, and calibrate RAW rendering across all three cameras.
- Investigate native Olympus exposure bracketing for scripts, improve PC Link menu access and test AF Tune across more subjects.
- Extend scripting and EXSAPI across cameras and investigate additional models.

## Update log

| Date | Camera | EXSpark firmware | Compatible Core | Highlights |
| --- | --- | --- | --- | --- |
| 1 Jan 2027 | Olympus CAMEDIA C-720 Ultra Zoom | [**V3.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v3.0) | [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) | EXSLUA3, the Scripts tab and 81 HAL V1.3 services. Includes interval shooting and ISO bracketing. |
| 1 Jan 2027 | Olympus CAMEDIA C-720 Ultra Zoom | [**V2.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.1) | [**V1.4**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) · [**V1.4.1**](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) (V2.0 menu)<br>[**V1.5**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/CORE.BIN) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) (full menu) | Adds ISO 80, Auto ISO limits, RAW EXIF, Flash shortcuts for ISO and PC Link. |
| 30 Dec 2026 | Konica Minolta DiMAGE Z2 | [**V1.1**](https://github.com/FamousMaslina/EXSpark/releases/tag/z2-fw-v1.1) | [**V1.5**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/CORE.BIN) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) · [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) | Fixes the EVF menu and frozen ISO display. Adds independent switches for ISO, [autofocus](#what-the-z2-af-labels-mean) and battery level on both displays. |
| 30 Dec 2026 | Konica Minolta DiMAGE Z2 | [**V1.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/z2-fw-v1.0) | [**V1.5**](versions/z2-v1.0/README.md) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) · [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) | Five-tab EXSGUI, 12-bit RAW, RAW+JPEG, RAW EXIF, ISO 50–800, Auto ISO limits and a live EV meter in M mode. |
| 28 Dec 2026 | Olympus CAMEDIA C-2 / D-230 | [**V3.3**](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) | [**V1.4.1**](versions/c2-v3.3/README.md) · [**V1.5**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.0/CORE.BIN) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) · [**V1.6**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) | High ISO adds six manual settings from 500 to 1600. The M-mode EV meter responds to the selected ISO. |
| 27 Dec 2026 | Olympus CAMEDIA C-720 Ultra Zoom | [**V2.0**](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.0) | [**V1.4**](versions/c720uz-v2.0/README.md) · [**V1.4.1**](versions/c2-v3.3/README.md) · [**V1.5**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.0/CORE.BIN) · [**V1.5.1**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) (V2.0 controls only) | ISO through 1600, H-ISO 1800, manual focus, live peaking, 3× preview and experimental JPEG Quality. |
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

**Desktop update** · [RAWSpark V0.6.1](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.6.1-b0021) adds C-720UZ exposure data to DNG and corrects pink skies in affected ISO 64 captures.

[Full changelog](CHANGELOG.md) · [All releases and downloads](https://github.com/FamousMaslina/EXSpark/releases)

## Credits & licence

Created by [FamousMaslina](https://github.com/FamousMaslina) · Vibecoded with GPT-6.3 Astra · [Project credits](CREDITS.md)

EXSpark code and tools use [GPL-2.0-only](LICENSE) with the [C-2 firmware combination exception](LICENSE-EXCEPTION). Olympus and Konica Minolta firmware remain separate third-party material. See [NOTICE](NOTICE) and [COPYRIGHT](COPYRIGHT).
