**EXSpark Firmware V3.0.1 + Core V1.0.1** lets the Olympus C-2 load compatible Core updates from SmartMedia without a firmware update for every UI change.

## What changed

- **Firmware V3.0.1** checks the Core interface, memory layout, fixed services, checksums and relocations independently of the Core version. V3.0.1 loaded V1.0, V1.0.1 and a separately built UI variant in emulation.
- **Core V1.0.1** adds **MISC** after SCRIPTS. Experimental Shutter Speeds, Panorama / 2 in 1, Movie and Memory Monitor moved there. LEFT and RIGHT cycle through all three tabs. Panorama and Movie remain unavailable.
- The 512 KiB partition retains 416 KiB of integrity checks and 96 KiB of display caches. The monitor starts hidden each session.
- Lua scripts can read the last reported battery level with `exsapi.battery_level()` and display a percentage with `exsapi.draw_percent(x,y,n)`. The reading covers the whole pack. No calibrated voltage is available.
- For new RAW captures, use [RAWSpark V0.2.2 or later](https://github.com/FamousMaslina/RAWSpark/releases). Core V1.0.1 writes EXR1 with identifier `DDFE7DA8`.

## Upgrading from V3.0

This release provides two update files. Keep the existing launcher, BOOT.INI, settings, scripts, photographs and RAW slots. For a fresh card, see the [SmartMedia layout and installation guide](https://github.com/FamousMaslina/EXSpark/blob/fw-v3.0-core-v1.0/versions/fw-v3.0-core-v1.0/README.md#installation).

1. Back up the card. Place `firmware.bin` at `Firmware/firmware.bin` and follow the normal Olympus update procedure with reliable power. Wait for writing to finish and power down. Remove the consumed update file if it remains.
2. With the camera off, replace `EXSPARK/CORE/CORE.BIN` with the new `CORE.BIN`. **Firmware V3.0 cannot load Core V1.0.1.** Install V3.0.1 first.
3. Open the marked launcher in playback and press OK/MENU. The tabs are FEATURES, SCRIPTS and MISC.

> [!WARNING]
> Only for Olympus C-2 / SR973 Global v973u-75. Interrupted programming can leave the camera unusable. Print-order writing, shooting digital zoom, burst, Movie, Panorama and 2 in 1 remain disabled. Taking another photo after RAW slot 4 may overwrite a RAW file. Back up the BIN files and JPEGs before shooting again or flushing slots.

**Tested offline.** The new pair passed the loader and memory tests, simulated still and RAW capture, modeled update and stock restoration. Both binaries rebuilt byte for byte from the [release source](https://github.com/FamousMaslina/EXSpark/tree/fw-v3.0.1-core-v1.0.1/versions/fw-v3.0.1-core-v1.0.1/source). Physical camera testing of this pair remains open.

## SHA-256

| Download | SHA-256 |
| --- | --- |
| `firmware.bin` | `77ce9839bc0e428dc728da8611a647361735abbf21a9b8032430ac6d73bfaf46` |
| `CORE.BIN` | `c26010cd3fade03beeaa85b4b935a0775a3d42c28662ad847733954f01de6725` |
