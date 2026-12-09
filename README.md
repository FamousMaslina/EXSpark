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
