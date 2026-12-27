# C-720 Ultra Zoom V1.0 and shared Core V1.3.1

[Installation](INSTALL.md) · [Downloads and hashes](RELEASE-NOTES.md) · [Features and photographs](../../README.md#olympus-camedia-c-720-ultra-zoom) · [Windows USB monitor](usb/README.md)

## Camera results

The C-720UZ V1.0 release retains the tested V1.0-B6 image. EXSGUI opened in aperture and shutter priority, BULB worked in Manual and both white paper and 6500 K settings worked on the camera. The earlier V1.0-B5 tests covered BULB in P and A and automatic termination at 60 seconds. EXIF can keep the original shutter speed. Shutter priority BULB remains unverified.

At ISO 100 and ISO 400, paired JPEGs from Build 5 closely matched standalone JPEGs of the same scenes. Both RAW files round-tripped through RAWSpark with every sample intact. V1.0 retains that conversion. Use single-shot HQ or SHQ and allow both writes to finish. The final image passed three consecutive paired saves with simulated storage and encoder replies.

The [Auto](samples/auto-wb.JPG), [paper lock](samples/white-paper.JPG) and [6500 K](samples/6500K.JPG) examples are camera JPEGs with the serial field cleared. Decoded pixels match the originals. The readings are illustrative. Exposure and framing varied.

## Shared Core

Core V1.3.1 was tested on both cameras. The [EXC5 directory](../core-v1.3/FORMAT.md) contains a C7UI ABI 3 menu at offset 512 and the unchanged C2SP ABI 4 program at offset 2048. C7UI now starts with GUI3 and uses HAL V1.1. Its four tabs contain 26 rows. The C-2 program still displays V1.3-RC1. It is byte-identical to the one in Core V1.3. The [bundle source](source/bundle.py) defines the rows and the [USER interpreter](source/runtime.c) checks their capabilities.

| File | SHA-256 |
| --- | --- |
| C-720UZ V1.0 | `8006438418e207ad7944bfe92b2bc7bcac913bb964ee780deb66463d98ad85f5` |
| Core V1.3.1 | `4588c56d26c9d5c3e1e17b925d11b6ffda14fc10b086b7d7f598e7010b110237` |
| C-2 V3.2, unchanged | `e77281340d86c57d12a71465651cd251d38c39b088d4bdfd9d971f6aa1823322` |

## Memory

The 25,458-byte USER extension leaves 40,078 bytes in its 64 KiB region. The 1,122-byte C7UI program leaves 222 bytes in its 1,344-byte cache. The fixed USER allocation has 20 trailing bytes. The separate 1 MiB live reservation yields to Olympus and is released for review and playback. The display shadow and critical state stay outside that reservation. The [patch map](patch-map.json) covers the USER changes. BOOT, calibration and the updater are unchanged.

## Reproduce the release

From this directory on Windows x64, use CPython 3.13 with ziglang 0.15.2 and llvmlite 0.46.0. Supply the downloaded E0031030.bin or the exact stock USER update identified in the patch map. Keep the repository layout so the scripts can find the shared font and previous C-2 program.

```powershell
python -B source/check_core.py
python -B source/rebuild.py E0031030.bin
```

The checks reproduce the Core and firmware bytes locally without camera access. The USB monitor was tested with simulated replies. Firmware installation, upgrade and restoration tests used copied NOR. Physical recovery remains unverified.
