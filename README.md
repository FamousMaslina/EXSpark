<p align="center"><img src="assets/exspark-wordmark.png" alt="EXSpark" width="800"></p>

# EXSpark V0.1 - RAM + NOR Dumper

An experimental, camera-tested firmware modification for the **Olympus C-2,
SR973, Global v973u-75**. View one marked JPEG to save a live 512 KiB RAM slice
and 96 KiB of boot/calibration/settings NOR data to a healthy SmartMedia card.

Created by **[FamousMaslina](https://github.com/FamousMaslina)**.
Vibecoded with GPT 6.1 Sol (Xhigh).

**V0.1 is the exact first working camera build.** It does not contain the later
8 MiB dumper, a script loader, custom menus, manual exposure or RAW support.
Those are future research directions. The Olympus D-230 and other models have
not been hardware-validated for this release.

## What it saves

| File in card root | Exact bytes | Contents |
| --- | ---: | --- |
| `SDRAM.BIN` | 524,288 | Live CPU-visible RAM at `0x01780000..0x017FFFFF` |
| `PRESERVE.BIN` | 98,304 | 64 KiB boot window, then 32 KiB NOR tail |
| `DUMP.LOG` | 512 | Session identifier, status, counts and source/readback CRC32s |

The NOR tail contains **8 KiB calibration + 8 KiB settings/identity + 16 KiB
update-marker storage**. This is not a full 1 MiB NOR backup. RAM is collected
over time and includes changing firmware/dumper state; it is not a frozen
snapshot.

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

## Start here

1. Read [installation and dumping instructions](docs/INSTALL.md).
2. Verify the supplied files with `python -B tools/verify_release.py`.
3. Use only [`release/Firmware/firmware.bin`](release/Firmware/firmware.bin) for
   this release. Generate fresh output placeholders and a session before each
   attempt, then verify the returned files with `src/session.py`.

Firmware installation is experimental and can leave a camera unusable if it
fails. Boot recovery has not been demonstrated. Use the exact supported camera
and base image, reliable power and a working card. Print-order **DPOF saving is
disabled** to provide code space.

The custom dumper reads NOR. Inherited stock firmware can still write settings
when logging errors, and its card driver can perform NAND recovery. This is a
preservation experiment, not a guarantee of zero persistent side effects.

## What has been verified

On 9 December 2026, the project owner reported successful installation and
execution on the owned C-2. Returned files passed the completion verifier,
including the session identifier, byte counts and CRC32s. The owner also
confirmed normal photography with this firmware installed and no extra files
on the card. Quick View triggering and stock restoration have not been
hardware-validated.

The original offline validation covered 32 native integration cases and 22 host
protocol/filesystem cases, playback paths, updater preservation and repeated
builds. See [validation and limitations](docs/VALIDATION.md).

## Source and build

The six files in `src/` ending in `.c`, `.h`, `.S` or `.ld`, plus `src/build.py`,
are byte-identical copies of the camera-tested payload sources. The standalone
host packaging tools use a small copied support library; they do not depend on
the private research workspace or a complete EXS-Harness installation.

See [BUILD.md](docs/BUILD.md) for the SPARClite compiler setup and exact rebuild.
No compiler, Python environment, camera RAM dumps, unit calibration dumps or
unrelated camera research is bundled.

| Path | Purpose |
| --- | --- |
| `src/` | Payload source, original build logic, packager and card/session tools |
| `support/c2re/` | Pinned stock-image parser and read-only FAT helper |
| `release/` | Camera-tested modified firmware, marked JPEG, patch map and payload build artifacts |
| `fw/OLYMPUS_C-2/C-2/Firmware v973u-75/Firmware.bin` | Exact original Global update package |
| `samples/P7100009.JPG` | Original camera JPEG used to make the trigger |
| `assets/` | EXSpark wordmark |
| `provenance.json` | Origin and hashes of copied inputs |
| `MANIFEST.json` | Release-tree file inventory and SHA-256 values |

The modified package retains the stock version strings. Its SHA-256 identifies
it, not the displayed version:

| Image | SHA-256 |
| --- | --- |
| EXSpark V0.1 | `b50ab05a49c8beab48726b5d76e915703b2faa181e2129c800c102dabc79c9b2` |
| Original Global | `9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8` |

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
