# Konica Minolta DiMAGE Z2 V1.0 and EXSpark Core V1.5

**Tap OK in live view to open EXSGUI.** Five custom tabs bring 12-bit RAW, RAW+JPEG, ISO 50–800 and a live Manual EV meter to the DiMAGE Z2. Assign Quick ISO to the Flash button, set limits for extended Auto ISO and save your preferences on the SD card.

[**Download the Z2 card ZIP**](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.0/EXSpark-Z2-V1.0-Core-V1.5.zip) · [Installation](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.0/versions/z2-v1.0/INSTALL.md) · [Menu guide](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.0/versions/z2-v1.0/README.md) · [ISO 800 comparison and Lightroom settings](https://github.com/FamousMaslina/EXSpark/tree/z2-fw-v1.0#konica-minolta-dimage-z2)

> [!WARNING]
> **FIRMWARE.BIN is for the DiMAGE Z2 only.** This custom update is based on SX745 1.02. Back up the card, check the model and power supply, and read the installation guide first. A failed installation can leave the camera unusable. Recovery remains unproven.

## What V1.0 unlocks

- Save RAW on its own or keep the matching JPEG at Fine, Standard or Economy quality. A pair shares one number.
- Turn on **Features → RAW EXIF** to preserve exposure data. [RAWSpark V0.5](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.5-b0018) transfers it to standard DNG fields. Lightroom AI Denoise worked on the ISO 800 native Bayer DNG.
- Choose from 13 fixed sensitivities or set a minimum and maximum for Auto ISO. At 1/50 s and f/2.8, the ISO 800 RAW signal measured 1.99× the ISO 400 reference in the test scene.
- Read the exposure difference in thirds of a stop in M mode. Skip the startup date prompt without changing the clock.
- Keep the updater and Core on one SD card. Start in recording mode after installation. Decline any repeat update prompt.

**Use the rear LCD.** The ISO readout can freeze or disappear in the electronic viewfinder, and the menu and Quick ISO can become unavailable. RAW and extended ISO overrides may also be inactive through the finder.

## Shared Core V1.5

The same Core works on the DiMAGE Z2, Olympus CAMEDIA C-720 Ultra Zoom and Olympus CAMEDIA C-2 / D-230. On existing C-720UZ V2.0 and C-2 V3.3 installations, replace only `EXSPARK/CORE/CORE.BIN` on the SmartMedia shooting card. Keep existing preferences and camera files. No Olympus firmware update is included.

## SHA-256

| Download | SHA-256 |
| --- | --- |
| [Z2 firmware, Core and initial preferences](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.0/EXSpark-Z2-V1.0-Core-V1.5.zip) | `2007a1cb4eea54375ddc93e63158c68816142dd202c3a1c90243b2fd2236f793` |
| [FIRMWARE.BIN · DiMAGE Z2 V1.0](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.0/FIRMWARE.BIN) | `67125cb2ba12127249797d956434484a75b25be0b3977bc6827c05d81ff88251` |
| [CORE.BIN · V1.5](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.0/CORE.BIN) | `b9964a22d59fdbac9dc0527517d62547e2797c8658210d14aa625369d57ab433` |
