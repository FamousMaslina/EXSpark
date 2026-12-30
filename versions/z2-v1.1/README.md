# Konica Minolta DiMAGE Z2 V1.1 and EXSpark Core V1.5

[Download](https://github.com/FamousMaslina/EXSpark/releases/tag/z2-fw-v1.1) · [Installation](INSTALL.md) · [Checksums](RELEASE-NOTES.md) · [ISO 800 comparison and Lightroom settings](../../README.md#konica-minolta-dimage-z2)

Tap **OK** in still live view on the rear LCD or in the electronic viewfinder. Use **Left/Right** to change tabs, **Up/Down** to select a row and **OK** to change its value. **MENU** or **CLOSE** restores the camera display.

| Features | Image | Display |
| :---: | :---: | :---: |
| ![RAW and JPEG with exposure metadata](../../assets/z2-features.png) | ![ISO 800 and configurable Auto ISO limits](../../assets/z2-iso800.png) | ![All four live readings enabled](../../assets/z2-display-v11.png) |

*EXSGUI screens rendered in emulation.*

## Live display

V1.1 restores menu access, Quick ISO and live updates in the electronic viewfinder. Press **OK** and then **Right** twice to open **Display**. Each setting works on both displays.

| Setting | Default | What it shows |
| --- | --- | --- |
| M EV METER | On | Exposure relative to the meter in manual mode |
| ISO OSD | On | EXSpark fixed or extended Auto ISO. Hiding the value leaves sensitivity unchanged. |
| AF OSD | Off | The most recent autofocus search decision |
| BAT LEVEL | Off | The last battery level reported by the camera, in seven steps from 100 down to 2 |

With all four readings on, `M-1.0 ISO400 HYB BAT50` means one stop below the meter reading, ISO 400, an accepted passive distance estimate and battery level 50.

### Autofocus labels

The passive sensor estimates distance. Video AF checks sharpness on the main CCD, including in still mode. The compact display omits the `AF` prefix.

| Label | Meaning |
| --- | --- |
| **AF HYB** | The camera accepted the passive estimate as a starting point for focus. |
| **AF VIDEO** | The camera rejected the initial passive estimate and can continue searching with the main CCD. |
| **AF SCAN** | The search began without a recorded passive measurement at this step. This can happen at wide angle. |
| **AF RETRY** | The camera tried the passive sensor later in the search. |
| **AF --** | No clear result is available, including during some continuous AF operations. |

The last label can remain visible until the next search. Use the camera’s focus signal to check for a lock. A long lens movement alone cannot identify the sensor used.

### Battery levels

The camera reports **100, 80, 65, 50, 25, 5 or 2**. The first four share the same stock icon. These values are approximate and do not measure voltage or predict remaining shots. `BAT --` indicates an unavailable or unrecognised value. The display can retain the previous reading if a controller request fails. Stock low-battery warnings still take priority.

## Capture

- **Features → Save As** cycles through JPG, RAW and RAW+JPG. A 5,869,568-byte RAW contains 2,288 × 1,710 native 12-bit Bayer samples. A pair shares the same file number. JPEG quality can be Fine, Standard or Economy. Allow space for both files. The paired mode reserves an extra 4 MiB of free space for the JPEG.
- **RAW EXIF** starts off. Enable it before shooting to store shutter speed, aperture, ISO and exposure mode. [RAWSpark V0.5](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.5-b0018) reads the metadata from the RAW and exports standard DNG fields. Missing capture data or unrecognised padding can leave a plain RAW. The camera clock must be set separately.
- **Flash Key → ISO** assigns the Flash button to Quick ISO. The camera’s **Key func.** menu also offers **Sensitivity**. Select a stock assignment to restore its original function.
- **Image** offers 13 fixed sensitivities from ISO 50 to 800. Enable **Ext Auto** to select Auto and choose **Min Auto** and **Max Auto**. A fixed value takes priority. Choose **Stock** with Ext Auto off to use the camera’s sensitivity setting.
- **Display → M EV Meter** shows thirds of a stop, limited to ±3 EV. A positive value means more exposure than the meter recommends. Dashes indicate no usable reading.
- **Skip Date** suppresses the startup prompt without correcting the clock. **Status** reports the firmware, Core, HAL and preference state. **SAVED** confirms a card write. If the menu says **SESSION ONLY**, check both preference files.

## Core V1.5 and HAL V1.2

The Z2 uses [Core V1.5](card/EXSPARK/CORE/CORE.BIN) on SD. The [ARM hardware abstraction layer](source/z2.h) in firmware V1.1 connects the menu to the Z2’s own display, buttons, exposure controls and card services. The **Status** tab identifies the Core and HAL separately.

The same 63,196-byte file runs on C-720 Ultra Zoom V2.0 and C-2 V3.3 with their existing HAL V1.1 interfaces. On Olympus SmartMedia, replace only `EXSPARK/CORE/CORE.BIN`. Leave the two Z2PREF files on the Z2 card.

| Camera | Firmware | HAL | Section used by this firmware |
| --- | --- | --- | --- |
| Konica Minolta DiMAGE Z2 | V1.1 | V1.2 · ARM | `Z2UI` · 994-byte menu |
| Olympus CAMEDIA C-720 Ultra Zoom | V2.0 | V1.1 · ST20 | `C7IQ` · 1,334-byte menu |
| Olympus CAMEDIA C-2 / D-230 | V3.3 | V1.1 · SPARC | `C2SP` · 55,516-byte program |

The [EXC5 directory](release.json) lists all six sections, their offsets and checksums. The Z2 loader checks its menu length and CRC. Keep the matching Core and firmware together.

**Z2 V1.1 firmware SHA-256** `a893e69f501c283d35010ee1cf311353af51fed984e9e150ffdaec2b8a9ad177`

**Core V1.5 SHA-256** `b9964a22d59fdbac9dc0527517d62547e2797c8658210d14aa625369d57ab433`

## Camera and offline checks

V1.1 was tested on a DiMAGE Z2. The viewfinder fix and the ISO, AF and battery switches worked on camera. The AF labels describe software decisions. Battery readings have no voltage calibration.

In the earlier V1.0 test, four Manual exposures at 1/50 s and f/2.8 recorded ISO 400, 500, 640 and 800 in their RAW files. The measured relative signals were 1.00×, 1.25×, 1.59× and 1.99×. These readings describe one scene. Colour, white balance and absolute ISO calibration remain provisional.

Offline checks covered menu rendering, switching displays, autofocus decisions with simulated distances, all 256 possible battery reply bytes, RAW and paired saves with the second display selected, exposure controls, preference migration and loading the update into RAM. The update replay stops before programming. Core V1.5 was also tested on the Olympus C-720 Ultra Zoom and C-2. The public C-720 Ultra Zoom V2.0 and C-2 V3.3 loaders were checked separately in emulation.

## Memory

During live shooting on either display, the allocator checks 200 recording entries before reducing its limits. If an occupied entry conflicts with the proposed 1 MiB or its range is invalid, stock limits apply. Review and playback also use stock limits. The still buffer loses 1 MiB while reserved. The second buffer shares the same upper boundary and can lose more. The impact on burst length has not been measured. EXSpark writes no data to this area. Exclusive access and DMA behaviour remain unverified.

## Reproduce the release

The [ARM sources](source/), [patch map](patch-map.json) and [component hashes](release.json) describe this build. From this directory use Python 3.11 or later with assertions enabled, GNU Arm Embedded GCC 13.3.0 and the matching binutils on PATH. Supply the original DiMAGE Z2 1.02 application BIN separately. Choose a new output directory.

~~~powershell
python -B source/shared.py
python -B source/rebuild.py path/to/original/firmware.bin output
~~~

The builder checks the factory image SHA-256, reconstructs the shared Core from the published C-2 V3.3 card and the menu sources, compiles the ARM application changes and verifies both output hashes. It does not access devices. The version directory also contains the Core and two blank Z2 preference files. The combined firmware is available as a release asset.
