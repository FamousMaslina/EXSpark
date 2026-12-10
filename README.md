<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

# EXSpark - Custom Firmware for Modding old Olympus cameras

EXSpark is an experimental firmware project for older Olympus cameras. The current
build targets the **Olympus C-2 / SR973 with Global v973u-75**; other models,
including the D-230, have not been hardware-validated for this build.

## Current versions

| Component | Version |
| --- | --- |
| EXSpark Firmware | **V1.3** |
| EXSpark Core | **V0.1.1** |

## EXSpark Core V0.1.1

EXSpark Firmware V1.3 installs a small loader bridge in the camera and loads the
EXSpark core from the SmartMedia card when you view the marked launcher JPEG.
The menu, text and display behavior live in `EXSPARK/CORE/CORE.BIN`, so compatible
core updates can be installed by replacing that file and restarting the camera.
The loader firmware was originally made for Core V0.1 and also supports V0.1.1.

Core V0.1.1 aims to keep the panel stable and make repeated UP presses hide and
show it. The original loader and V0.1 core were reported working on the camera,
with a blinking panel and a second UP press that did not reopen it. **V0.1.1 has
passed offline tests but is still awaiting a camera test.** Holding UP may toggle
the panel repeatedly; physical repeat behavior remains to be checked. Live
camera-mode activation, exposure controls and RAW are future research.

### Install and test

1. Verify the [loader package](versions/v0.1.1/loader/TESTING.md) and the
   [Core V0.1.1 package](versions/v0.1.1/core/README.md).
2. If the loader is not installed, install the new
   [`firmware.bin`](versions/v0.1.1/loader/Firmware/firmware.bin) using the
   original Olympus update procedure for the exact supported camera and base.
3. Copy the [V0.1.1 core](versions/v0.1.1/core/card/EXSPARK/CORE/CORE.BIN) to
   `EXSPARK/CORE/CORE.BIN` on the SmartMedia card, and the matching
   [launcher JPEG](versions/v0.1.1/loader/trigger/P7100009.JPG) into a camera
   photo folder. Restart in playback and select the launcher.
4. Check the panel, repeated UP taps, holding UP, ordinary photo navigation and
   Quick View. Existing loader users only need to replace the core and restart.

Firmware updates are experimental and a failed update can leave the camera
unusable. The stock update path is preserved and restoration was modeled offline,
but physical restoration and forced recovery have not been demonstrated. DPOF
print-order saving is disabled to make room for the loader. See the
[loader engineering notes](versions/v0.1.1/loader/ENGINEERING.md) and
[core test instructions](versions/v0.1.1/core/README.md).

Firmware V1.3 is the image identified in its original package as
`C2-EXSPARK-LOADER-V1`; its displayed Olympus version remains v973u-75.
The firmware SHA-256 is
`ffaf10770b2a4f6d784de3ab6b42c3acf1c50dda22c717f158f7f1155c063974`;
the V0.1.1 core SHA-256 is
`eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29`.
The exact patch map and offline evidence are included in the loader package.

## Earlier V0.1 dumper

The [V0.1 release](https://github.com/FamousMaslina/EXSpark/releases/tag/v0.1)
was the first camera-tested EXSpark build. Its source, documentation and
firmware remain in this repository; see [installation](docs/INSTALL.md) and
[validation](docs/VALIDATION.md). The loader is a separate successor and does
not include the dumper.

## What the first 96 KiB NOR capture revealed

The first returned capture, collected on **9 December 2026**, contained coherent
boot code and camera-specific calibration/settings records:

| CPU source addresses, inclusive | Size | Observed contents |
| --- | ---: | --- |
| `0x00000..0x0FFFF` | 64 KiB | SPARC boot/startup code with embedded version `v973u-70`; startup includes a conditional handoff to the application at `0x10000` |
| `0xF8000..0xF9FFF` | 8 KiB | Factory calibration: white balance, gain, shutter/color fields and sensor correction tables |
| `0xFA000..0xFBFFF` | 8 KiB | Persistent settings and identity: `OLYMPUS DIGITAL CAMERA`, `SR973`, `C-2(E)`, revision `1.00`, application version `v973u-75` |
| `0xFC000..0xFFFFF` | 16 KiB | Entirely erased bytes (`FF`) in the update-marker area |

The different boot/application version strings support a separately retained
older boot component alongside the newer application. Static boot analysis is
useful recovery research, but a working forced-recovery procedure has not been
demonstrated. The erased marker area is consistent with the stock startup's
marker-erasure path; the capture does not establish when erasure occurred.

Examples decoded from this camera's calibration record:

| Firmware field | Raw saved values |
| --- | --- |
| White balance (`WB`) | 307, 128, 292 |
| Gain calibration (`AGC`) | 294, 446, 578 |
| `PAGC` | 6, 18, 18, 11 |
| Color calibration (`COLOR`) | 93, 1, 212, 101 |
| Shutter calibration (`SHUTTER`) | `0x097109EF` |

These are observations from one camera, not universal calibration defaults.
The AGC-to-ISO mapping remains unresolved, and the shutter calibration word is
not a decoded exposure time. The correction tables contained 512 populated
`CCDDEFECT` slots, 23 of 200 `CCDBLACK` slots and 54 of 200 `CCDBRIGHT` slots.
Here populated means the coordinate pair differs from `(FFFF, FFFF)`; those
counts alone do not establish the number of physically defective pixels.

Both stored factory checksums matched independent recomputation: calibration
`0x001DFB64` and settings `0x01154DAC`. Their coverage is sector offsets
`0x004..0x3FF`, within the first 1 KiB of each sector, rather than the complete
8 KiB records. Separately, the dumper's source/readback CRC checks covered all
98,304 preserved bytes. The entire startup-copied calibration record (3,784
bytes) and settings record (496 bytes) also matched their captured RAM copies
byte for byte.

These findings support a coherent capture of the CPU-visible regions. They do
not establish a full physical NOR decode, a complete firmware backup or a
restoration guarantee. Unit serial numbers and raw RAM/calibration dumps are
omitted from this public repository.

## License and attribution

EXSpark-authored source and tools are **GPL-2.0-only**, with the narrowly scoped
[Olympus firmware combination exception](LICENSE-EXCEPTION). Distributed
modifications of the covered EXSpark code must retain notices and provide
corresponding source under the applicable terms. Commercial use is permitted;
private changes do not have to be published merely because they are used.

**The original Olympus firmware and Olympus portions of the modified image are
not GPL-licensed by this project.** Their rights remain with their respective
owners. No Olympus source code or permission to redistribute Olympus material
is supplied or implied. See [NOTICE](NOTICE), [COPYRIGHT](COPYRIGHT),
[LICENSE](LICENSE) and [credits](CREDITS.md). The complete flash image is therefore
not an entirely open-source firmware replacement.

Created by **[FamousMaslina](https://github.com/FamousMaslina)**.  
Vibecoded with GPT 6.1 Sol (Xhigh).
