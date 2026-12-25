# C-2 / D-230 Firmware V3.2 and shared Core V1.3

**Olympus C-2 / D-230 Global SR973 v973u-75 only.** This release adds manual focus, experimental AF choices and visualisation, white balance controls, White Paper and experimental FILM recipes to the stable line. Try Chrome 64 in the FILM tab.

Shooting and the EXSpark features tried worked on a physical C-2. The firmware retains its V3.2-RC4 label in EXSGUI and the Core retains V1.3-RC1. These are the release files. No reinstall is needed for this exact pair.

1. Back up SmartMedia. Follow the [C-2 installation guide](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.2-core-v1.3/versions/core-v1.3/INSTALL.md#c-2--d-230-only) for firmware.bin. A power interruption can leave the camera unusable. Never mix update folders.
2. On the shooting card, place CORE.BIN in EXSPARK/CORE. The card ZIP includes the same Core, optional fresh-card files, CHROME64.FLM and the desktop extractor. Never overwrite existing settings, pictures, scripts or RAW slots.
3. Open the marked launcher in playback and press OK/MENU. The tabs are Features, AF, WB, FILM, Scripts and Misc.

**C-2 RAW compatibility**. Back up completed BIN files and matching JPEGs before slot reuse. [RAWSpark V0.4 Build 0016](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016) converts C-2 BINs, including producer 891C8100, alongside C-720UZ RAWs in one batch. The standalone extractor in the card package also works for checking both C-2 fields separately.

Shooting zoom, burst, Movie recording and playback, Panorama, 2 in 1 and print-order saving remain disabled. The JPEG effect of a FILM recipe is experimental.

[Source, hardware results and build instructions](https://github.com/FamousMaslina/EXSpark/tree/fw-v3.2-core-v1.3/versions/core-v1.3)

## SHA-256

| Download | SHA-256 |
| --- | --- |
| [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/CORE.BIN) | `7bb8a15043e6a8047b944db8c8883dc269ae08b22292dabc220859294ea0994b` |
| [EXSpark-Core-V1.3.zip](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/EXSpark-Core-V1.3.zip) | `138083dcf39acc6588abd0e6fce52800ae93cf1e58e3371de93dc23048b49b0a` |
| [firmware.bin](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/firmware.bin) | `e77281340d86c57d12a71465651cd251d38c39b088d4bdfd9d971f6aa1823322` |
