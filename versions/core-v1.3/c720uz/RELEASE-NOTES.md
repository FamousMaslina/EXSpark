# C-720 Ultra Zoom Firmware V0.2 and shared Core V1.3

**Olympus CAMEDIA C-720 Ultra Zoom with BOOT 1.000 and USER 1.030 only.** With the flash head down, tap rear Flash to toggle RAW and hold for one second to open the live EXSGUI. Swap these actions under Features. The leaf photo still arms a single shot.

The V0.2-RC1 and V1.3-RC1 labels identify the tested release binaries. No reinstall is needed for those exact files. Shooting worked on a physical C-720UZ. Two RAW captures converted to DNG with all 6,048,000 sensor samples intact.

1. Back up SmartMedia and follow the [C-720UZ installation guide](https://github.com/FamousMaslina/EXSpark/blob/c720uz-fw-v0.2/versions/core-v1.3/INSTALL.md#c-720-ultra-zoom-only). Place only E0031030.bin in DCOLYMP. Never include an S file or the C-2 update folder. Programming starts without confirmation. Use the specified AC adapter. An interruption can leave the camera unusable. The Olympus procedure can clear counters and damage history.
2. Put CORE.BIN at EXSPARK/CORE/CORE.BIN on the shooting card. Keep existing preferences. The [shared card package](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/EXSpark-Core-V1.3.zip) includes the optional C720 preference defaults for a new card.
3. Each armed shot produces one 6,048,000-byte RAW without a companion JPEG. Turn RAW off for JPEGs. Use [RAWSpark V0.4 Build 0016](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016) for native Bayer DNG.

**USB privacy**. Normal USB storage browsing is replaced by read-only diagnostics. Use a SmartMedia reader for files. Only connect to a trusted computer. Camera RAM can contain photographs and settings. The optional [Windows tools](https://github.com/FamousMaslina/EXSpark/blob/c720uz-fw-v0.2/tools/c720uz-usb/README.md) monitor status and Flash contacts while you operate the camera. Remote control is unavailable. The packaged client has been tested with simulated Windows transfers and emulated firmware.

[Source, hardware results and build instructions](https://github.com/FamousMaslina/EXSpark/tree/c720uz-fw-v0.2/versions/core-v1.3)

## SHA-256

| Download | SHA-256 |
| --- | --- |
| [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.2/CORE.BIN) | `7bb8a15043e6a8047b944db8c8883dc269ae08b22292dabc220859294ea0994b` |
| [E0031030.bin](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.2/E0031030.bin) | `9739dbc9fe71e62c202635e3451035d44008d0a7ea2236fa67d4cb1ffe36b02a` |
| [EXSpark-C720UZ-USB-V0.2.zip](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.2/EXSpark-C720UZ-USB-V0.2.zip) | `7538d032a2f0b8bd654dd24686327ddfa776bcbd6121e1c9139457765e2458fb` |
| [P1010010.JPG](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.2/P1010010.JPG) | `85a0d6c30bea8ef0161cce379e423587436153a2c5cd85b2a440c91e935a8967` |
