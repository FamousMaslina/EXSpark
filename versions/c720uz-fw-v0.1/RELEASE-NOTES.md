# EXSpark C-720UZ Firmware V0.1 · 24 December 2026

**RAW capture is enabled on the Olympus CAMEDIA C-720 Ultra Zoom.** Open the leaf picture in playback, look for **RAW ARMED** and take the next photo in still mode. The camera saves a 2,016 × 1,500, 10-bit mosaic to SmartMedia. The next unarmed shot uses your usual quality setting.

This is the first **C-720UZ Firmware V0.1** prerelease. It has its own version numbers and runs without a separate EXSpark Core. The C-2 / D-230 releases and their procedures are separate.

> [!WARNING]
> **Only for the C-720 Ultra Zoom with BOOT 1.000 and USER 1.030.** Back up the card. Do not proceed if the version is unknown. An interrupted or incompatible update can leave the camera unusable. Physical recovery is unverified. Olympus warns that an update clears shutter and flash counts and the damage history.
>
> **USB privacy** · This experimental firmware allows a connected computer to read camera RAM, which can include private pictures and settings. Connect only to a trusted computer. Normal USB card browsing and the Olympus adjustment interface are disabled. Use a SmartMedia reader for files.

## Download both files

| Release asset | Purpose | Bytes |
| --- | --- | ---: |
| [E0031030.bin](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.1/E0031030.bin) | USER firmware update | 1,769,472 |
| [P1010010.JPG](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v0.1/P1010010.JPG) | Leaf photo that arms one RAW | 634,744 |

Download the original assets. Saving an image preview, re-encoding the JPEG or stripping metadata can destroy the trigger. A source archive alone cannot install the firmware.

## Install on the C-720UZ

1. Check the camera model and firmware versions first. Back up your files. Use SmartMedia formatted by the camera. With a card reader, put **only** `E0031030.bin` in `DCOLYMP` at the card root. Leave BOOT alone. Never add an S file.
2. With the camera off, USB disconnected and batteries removed, connect the correct Olympus AC adapter. Insert the card and close the cover.
3. **Hold OK before pressing POWER. Keep holding OK until the red card-access lamp is steady.** Then release OK. The update starts immediately without a confirmation screen. Keep power connected. Do not open the card door or interrupt programming.
4. Olympus indicates completion by a blinking card-access lamp after the steady update phase. Wait for shutdown. Once the camera is fully off, use the reader to remove the update file from the card. The displayed Olympus USER revision stays 1.030.

## Shoot and convert

1. Place the original `P1010010.JPG` in the camera's picture directory, for example `DCIM/100OLYMP/`. Preserve any existing file with the same name. Start the camera normally.
2. Open the leaf photo in full playback. Look for **RAW ARMED**. Switch to ordinary single-shot still photography and press the shutter. A thumbnail alone will not arm RAW.
3. Allow room for the camera's TIFF-sized space check. Wait for card activity to finish even if live view has returned. This shot produces a single 6,048,000-byte `.RAW` without a paired JPEG. Reopen the leaf to arm another shot.
4. Copy the file to your computer and open it in [RAWSpark V0.3 Build 0015](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.3-b0015). The native Bayer DNG preserves every sample. Colour, white balance and default crop are provisional.

## Camera results and limits

Three physical RAW files decoded losslessly. The on-screen badge and one-shot capture worked on camera. Denoise worked with an earlier DNG from this camera. The download copy of the leaf has its camera serial field blanked. Its image and thumbnail pixels matched the camera-tested leaf, and it passed the modeled playback and save checks. That public copy has not been separately tested on hardware.

Burst capacity may fall while EXSpark reserves 1 MiB during live shooting. The two RAW buffers are separate. All 24 sampled sweeps matched. USB polling affects timing, and matching observations cannot establish exclusive memory ownership. The original Olympus updater and calibration storage are preserved. Update and restoration passed in emulation.

## SHA-256

```text
04d88f6096ce467b61d89e25786917f1384f3453a09a80343e401bd9fb6f4a87  E0031030.bin
85a0d6c30bea8ef0161cce379e423587436153a2c5cd85b2a440c91e935a8967  P1010010.JPG
```

[Source, hardware scope and reproduction](https://github.com/FamousMaslina/EXSpark/tree/c720uz-fw-v0.1/versions/c720uz-fw-v0.1) · [Third-party notice](https://github.com/FamousMaslina/EXSpark/blob/c720uz-fw-v0.1/NOTICE)
