# EXSpark Core V1.3

**25 December 2026 · Shared Core for C-2 V3.2 and C-720 Ultra Zoom V0.2**

[Install the matching pair](INSTALL.md) · [Core format 5](FORMAT.md) · [RAM and NOR headroom](MEMORY.md) · [USB monitor](../../tools/c720uz-usb/README.md) · [Release metadata](release.json)

## Release files

| Download | Embedded label | SHA-256 |
| --- | --- | --- |
| [Shared Core V1.3](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/CORE.BIN) | V1.3-RC1 | `7bb8a15043e6a8047b944db8c8883dc269ae08b22292dabc220859294ea0994b` |
| [C-2 Global V3.2](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/firmware.bin) | V3.2-RC4 in EXSGUI | `e77281340d86c57d12a71465651cd251d38c39b088d4bdfd9d971f6aa1823322` |
| [C-720UZ V0.2](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.2/E0031030.bin) | V0.2-RC1 | `9739dbc9fe71e62c202635e3451035d44008d0a7ea2236fa67d4cb1ffe36b02a` |

The RC labels identify the exact tested builds. Firmware remains specific to each model. The same 56,696-byte Core serves both. This format change requires matching firmware and Core versions.

## Camera results

- **C-2 / D-230** · Shooting and the EXSpark features tried worked normally on the physical C-2. The report covered everyday use. It did not enumerate every setting or establish a physical V1.3 RAW conversion. A separate Chrome 64 comparison on an earlier development pair showed a warmer JPEG. The shutter speed changed, so the contrast effect remains uncertain.
- **C-720 Ultra Zoom** · The camera performed reliably in photographic use. Two physical RAW files decoded as 2,016 × 1,500 Bayer planes using RAWSpark V0.3 Build 0015 and again with [RAWSpark V0.4 Build 0016](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016). TIFF and LibRaw checks matched all 6,048,000 sensor values. Both embedded originals were recovered exactly. The white balance, profile and crop remain provisional.
- **USB** · Earlier physical tests measured diagnostic reads during camera operation. The Windows V0.2 package has been tested with the firmware running in emulation and a simulated Windows transport. Its physical connection has yet to be verified.

The hashes identify the distributed files. The installed camera images were not independently read back. No private camera files are included in these results.

## C-2 film recipes

Put [CHROME64.FLM](CHROME64.FLM) in `EXSPARK/FILM` and restart. In playback, open **FILM**, highlight **CHROME 64** and press OK. **ON** marks the applied recipe. **SAVED** confirms the selection was persisted. **SESSION ONLY** means the two preference mirrors are unavailable. A missing recipe leaves FILM off.

Use up to seven short 8.3 filenames, one recipe per file, at most 512 bytes each. Keep the keys in the supplied order. Use ASCII, no byte-order mark and LF or CRLF line endings.

| Key | Values |
| --- | --- |
| NAME | 1–11 uppercase letters, digits, spaces, hyphens or underscores |
| WB | 0 follows Olympus WB. 1–4 select fixed references. |
| R, B | 128–511. With WB 0 these are relative gains with 256 neutral. Otherwise they are absolute. |
| AB, GM | −9 through +9, in four-unit gain steps |
| SHARP, CONTRAST | −1, 0 or 1 |

A selected recipe takes precedence over the WB tab for eligible still JPEGs. FILM OFF restores normal processing. RAW sensor samples remain independent. Chrome 64 is experimental. It does not reproduce a desktop LUT exactly.

## Offline verification

EXS-Harness Full 3.6 runs selected routines with modeled storage, sensor data, display, timing and other external services. It cannot certify hardware recovery or complete camera behavior.

| Target | Checks |
| --- | --- |
| C-2 | [29 groups](evidence/c2-regression.json) including [65 loader cases](evidence/banks.json), [service filtering](evidence/capabilities.json), stock update and restore, shutter, focus, WB, FILM, scripts and four RAW slots |
| C-720UZ | [Menu behavior](evidence/gui.json), six still positions, a 32-row test layout on fragmented FAT12 and FAT16, failed transfers, preference recovery and display conflicts. Modeled installation, V0.1.5 upgrade and stock restoration compared the complete 2 MiB NOR. |

The [C-2 patch map](patch-map.json) and [C-720UZ decoded USER map](c720uz/patch-map.json) describe application changes. The stock update paths, BOOT and calibration regions are preserved.

## Reproduce the binaries

Use a Windows x64 checkout. Run these commands from the repository root. Build output stays in `work`. Neither build opens a camera.

**C-2 and shared Core.** Use the Gaisler BCC2 2.3.1 SPARC toolchain with GCC 13.2.1 and Python 3.13. Pass the bin folder and a new output directory. The script compares both artifacts and the patch map with this release.

```powershell
python -B versions/core-v1.3/tools/rebuild.py --toolchain C:/tools/sparc-bcc-2.3.1-gcc/bin --out work/core13
```

**C-720UZ.** With 64-bit CPython 3.13, install Zig 0.15.2 and llvmlite 0.46.0 in a build environment. Supply a local copy of the exact E0031030 update, either the release download or stock SHA-256 `e125e9d5d10f7fec39396c882787eb18630bf51b3e65dde72bbe645b60f58f3d`. The script verifies the base, compiles the menu interpreter, assembles the ST20-C1 extension, then checks the image against the release hash. A full NOR dump is not accepted.

```powershell
python -m pip install ziglang==0.15.2 llvmlite==0.46.0
python -B versions/core-v1.3/c720uz/source/rebuild.py E0031030.bin --out rebuilt-E0031030.bin
```

The EXSpark source is covered by the repository [licence](../../LICENSE). The [combination exception](../../LICENSE-EXCEPTION) applies specifically to the C-2. Olympus material remains separate third-party material. See [NOTICE](../../NOTICE).
