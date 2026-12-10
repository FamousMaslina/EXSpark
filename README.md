<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

# EXSpark - Custom Firmware for Modding old Olympus cameras

EXSpark is an experimental firmware project for older Olympus cameras. The current
build targets the **Olympus C-2 / SR973 with Global v973u-75**; other models,
including the D-230, have not been hardware-validated for this build.

## Current versions

| Component | Version |
| --- | --- |
| EXSpark Firmware | **V1.3.1** |
| EXSpark Core | **V0.1.1** |

## Firmware V1.3.1: UP toggle correction

The firmware bridge now handles UP release without closing the panel and ignores
repeated UP notifications while the button is held. The intended behavior is one
toggle for each distinct press: hide, release, press again to reopen and remain
visible. **This update requires new firmware. Core V0.1.1 is byte-for-byte unchanged**,
including the stable menu text, pixels and compositor loaded from SmartMedia.

The owner reports the current pair works (“its perfect.”). This is an overall
human result; no separate direct-playback/quick-view trace or video was supplied.
Native input checks, the 34-case loader matrix, byte-preservation audits and
modeled stock restoration passed. The stock updater and dependencies remain
unchanged. DPOF print-order saving stays disabled. Live camera-mode activation,
exposure controls, RAW and the future `exsapi` remain research goals.

Download the [Firmware V1.3.1 release](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v1.3.1).
See [installation and version identity](versions/fw-v1.3.1/README.md),
[UP test instructions](versions/fw-v1.3.1/loader/TESTING.md) and
[native input findings](versions/fw-v1.3.1/loader/evidence/INPUT-FINDINGS.md).
The source, exact patch map, hashes and offline evidence are included.

| File | SHA-256 |
| --- | --- |
| Firmware V1.3.1 | `c43604364ed73779f7e7a4f0d00491ef797e554652930e34798b0010afa280bb` |
| Core V0.1.1 | `eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29` |

Firmware V1.3.1 was originally packaged as C2-EXSPARK-LOADER-V1.1. Firmware V1.3
was C2-EXSPARK-LOADER-V1; its unchanged historical files and the Core V0.1.1
release remain under [versions/v0.1.1](versions/v0.1.1). On that older firmware,
the stable panel still needed UP held to reopen. The Olympus header/version
remains v973u-75; the EXSpark firmware and core are numbered independently.

Firmware updates are experimental and a failed update can leave the camera
unusable. The stock update path is preserved and restoration was modeled offline,
but physical restoration and forced recovery have not been demonstrated.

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
