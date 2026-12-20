**Firmware V3.1 and Core V1.1 were tested together on a real Olympus C-2 and proved solid in use.** The camera displays `V1.1-BUILD3`. That is the release build.

Keep shooting in AUTO, A, S or M with manual ISO, the half-press exposure display, manual EV metering and up to four 10-bit RAW + JPEG pairs. Lua overlays, battery percentage, saved preferences and script autostart carry forward from V3.0.x.

## What's new for photography

- Turn on **MISC → RAW Histogram** and take a RAW photo. Return to MISC in playback to see four graphs of the original sensor samples. Leave Debug Console off to see the graphs.
- A released slot interrupted during a previous save can be skipped if another verified slot is available. The next-slot number can advance past that file.
- The four MISC controls are Experimental Shutter Speeds, Memory Monitor, RAW Histogram and Debug Console. The BATTERY Lua script remains available. This release saves original RAW data only. The experimental RAW Film and Store Both modes from test builds have been removed.
- Use [RAWSpark V0.2.5 Build 0011](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.5-b0011) for the new EXR1 identifier `56989334`. Natural Color and Grayscale are the default DNG outputs.

## Installing the pair

**Olympus C-2 / SR973 Global v973u-75 only.** Back up the entire SmartMedia card and use reliable power. Interrupted firmware programming can leave a camera unusable. Normal stock rollback worked on a C-2 with an earlier release. Forced recovery remains unverified.

1. If V3.1 is already installed, skip the firmware update. Otherwise place `firmware.bin` at `Firmware/firmware.bin` on the card. Safely eject it, insert it with the camera off, and start in playback with the lens cover closed. Follow the normal Olympus update prompts. Leave power and card in place until writing completes. Decline a repeat update, power down and remove the update file if it remains.
2. With the camera off, put `CORE.BIN` at `EXSPARK/CORE/CORE.BIN`. V3.0 and V3.0.1 cannot load Core V1.1. Preserve existing settings, launcher, scripts, photos and RAW files. For an empty card, follow the [fresh card instructions](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.1-core-v1.1/versions/fw-v3.1-core-v1.1/README.md#fresh-card).
3. Open the marked launcher in playback and press **OK/MENU**. Wait for **SAVED** after changing settings.

> [!WARNING]
> Back up completed BIN files and matching JPEGs before reusing or flushing slots. Flush releases completed captures for reuse. After the last available slot, check the RAW indicator before taking another photo.
>
> DPOF print-order writing, shooting digital zoom, burst, Movie recording and playback, Panorama and 2 in 1 remain disabled.

## What V3.1 enables

Firmware V3.1 loads larger Cores in sections while retaining support for V1.0 and V1.0.1. Core V1.1 introduces EXSAPI V1.0 for native C development, with graphics, memory allocation, camera information, events and image-processing functions. Native code is built into Core. The Lua language and script limits are unchanged.

[Compatibility chart](https://github.com/FamousMaslina/EXSpark#firmware-and-core-compatibility) · [Source and rebuild guide](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.1-core-v1.1/versions/fw-v3.1-core-v1.1/README.md#rebuild) · [Patch map](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.1-core-v1.1/versions/fw-v3.1-core-v1.1/patch-map.json)

## SHA-256

| Download | SHA-256 |
| --- | --- |
| `firmware.bin` | `9957b062175d8c4671c94ef0834c18f51d148faa4977ba3f14f094ae908e9442` |
| `CORE.BIN` | `bb9af76454da753e3ede9570188961c73d7e3d8bb9dd343e681bebe21746043a` |
