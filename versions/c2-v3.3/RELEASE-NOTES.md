# EXSpark C-2 / D-230 V3.3 and Core V1.4.1

**EXSpark FW V3.3 unlocks ISO 1600 on the C-2 / D-230, up from the stock ISO 400 limit.**

Open the marked launcher photo in playback and press **OK/MENU**. In **Features**, turn on **High ISO**. Press **DISPLAY** to close EXSGUI. Back in live view, press **Down**, scroll past ISO 400 and press **OK** to confirm.

High ISO starts off. It adds **500, 640, 800, 1000, 1250 and 1600** to the EXSpark manual ISO picker. Auto keeps its original 100–400 range. The camera saves the switch when the preference files are available. Turning it off while using an extended value returns the picker to Auto.

The EV meter in M responds to ISO changes. The exposure readout shows the selected value and the camera records it in JPEG Exif. All six new settings were tested at 1/50 s and f/2.8 with flash off. The JPEGs get brighter at every step. Expect more colour noise and less highlight detail at the upper end.

## Compatibility

| Camera | Firmware | Compatible Core | Tested on camera |
| --- | --- | --- | --- |
| C-2 / D-230 | [V3.3](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) | [V1.4.1](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) | ✅ Yes |
| C-720 Ultra Zoom | [V2.0](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.0) | [V1.4](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) and [V1.4.1](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) | ✅ Both |

Use **V1.4.1** on a shared shooting card. C-2 V3.3 needs both files. A C-720UZ already on V2.0 needs no firmware update.

## Downloads

Use **firmware.bin** only for the C-2 Global SR973 `v973u-75`. Use **CORE.BIN** to update an existing shooting card. The **ZIP** includes defaults for a fresh card. Back up your cards before changing anything. Never overwrite pictures, settings or occupied RAW slots with defaults.

[Installation](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.3-core-v1.4.1/versions/c2-v3.3/INSTALL.md) · [Photo comparison](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.3-core-v1.4.1/versions/c2-v3.3/README.md#fixed-exposure-test)

| File | SHA-256 |
| --- | --- |
| [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) | `4f27417e7f6c2c7e040cec1bbd0ec3ef6371d3bc7e36249faaba29482538c47c` |
| [EXSpark-Core-V1.4.1.zip](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/EXSpark-Core-V1.4.1.zip) | `b71b95ae95d643ab755be388038acc7424ec735d0f726c18bff3422182640704` |
| [firmware.bin](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/firmware.bin) | `129a08c3c577e74d145b986dd4f8662272c0dcbc531eecd56962addd39cb2b48` |
