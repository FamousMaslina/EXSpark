# EXSpark V2.0 for the Olympus C-720 Ultra Zoom · Core V1.4

**EXSpark V2.0 unlocks ISO 1800 on the C-720UZ, up from the stock ISO 400 limit.**

Choose ISO 100–1600 or switch on **H-ISO 1800**. The new **Image** and **MF** tabs bring extended ISO, manual focus and live focus peaking alongside the existing RAW+JPEG, white balance, BULB and Flash shortcut controls.

## One exposure at ISO 1800

| Olympus HQ JPEG | RAW developed in Lightroom |
| :---: | :---: |
| [![ISO 1800 camera JPEG](samples/ISO1800-camera.jpg)](samples/ISO1800-camera.jpg) | [![Matching RAW after Lightroom Denoise and editing](samples/ISO1800-RAW-Lightroom.jpg)](samples/ISO1800-RAW-Lightroom.jpg) |

*ISO 1800 · 1/25 s · f/2.8 · 6.4 mm · Flash off.* RAW+JPEG saved both files from one shutter press. The Olympus JPEG shows the camera’s own rendering. The 10-bit Bayer file gave Lightroom the original sensor samples to work with. Look at the dark wood, fabric and curtain embroidery.

RAWSpark V0.4 converted the RAW to DNG. The final edit used Lightroom Classic 12.3 with AI Denoise at 60 and separate tone and colour adjustments. [Download the comparison and preset](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-V2.0-ISO1800-showcase.zip). Apply Denoise separately before using the preset.

## Shooting with V2.0

Lower the flash head and hold rear Flash for one second with the default bindings. From **Features**, go left twice for **Image** or left once for **MF**.

- **Extended ISO.** Choose 100, 125, 160, 200, 250, 320, 400, 500, 640, 800, 1000, 1250 or 1600. Enable H-ISO separately for 1800. Select Olympus to restore the stock setting. The live display, manual EV meter and JPEG Exif respond to the extended range.
- **Manual focus.** Enable Manual, close the menu, half-press to autofocus and release. Tap Drive to enter MF. Use Left/Right for fine or coarse steps. Press OK to save the position at the current optical zoom. Tap Drive to return to AF.
- **Focus peaking.** Choose white or red edges, two sensitivities, three areas and five densities. Use 1.5×, 2× or 3× magnification to check focus without changing the saved frame. V2.0 includes the fix for intermittent peaking flicker on the larger areas.
- **Experimental JPEG Quality.** Auto keeps Olympus adaptive encoding. Small, Normal, Fine and Best request a starting quality for single-shot HQ and SHQ. Olympus can adjust compression to fit the available space. In a camera test, SHQ Auto used finer quantization than Best. Choose Auto with SHQ when maximum JPEG detail is the priority. TIFF stays TIFF.

In a separate fixed-exposure test at 1/10 s and f/2.8, the measured RAW response relative to ISO 400 was **2.52× at 1000**, **3.99× at 1600** and **4.51× at 1800**. H-ISO added about 0.18 stop over 1600 at the cost of some highlight headroom.

## Before installing

- **C-720UZ only.** Check for BOOT 1.000 and USER 1.030. Back up your cards. Use only `DCOLYMP/E0031030.bin` on the update card. Never add an S file or a C-2 updater. Programming starts without confirmation. Read the [installation guide](INSTALL.md) before inserting the update card.
- **Shooting card.** Install Core V1.4 at `EXSPARK/CORE/CORE.BIN`. Keep your photos and settings. The Core ZIP includes defaults for new cards. Core V1.4 works on both cameras. C-2 firmware remains V3.2 and needs no reflash.
- **USB.** Diagnostic access replaces card browsing and exposes camera memory. Use a trusted computer and a SmartMedia reader for transfers.

[Camera results, controls and Lightroom settings](README.md) · [Full project guide](../../README.md#olympus-camedia-c-720-ultra-zoom)

## SHA-256

| Download | SHA-256 |
| --- | --- |
| [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) | `3d3ab6bbef2dc72171b7d405a19e0a0393cf66c97024d9bc0ae2775885c48028` |
| [E0031030.bin](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/E0031030.bin) | `d1ea10ecef9408347adc6e75cf29aa0ab425693362edf7bd9de4ddcad69165c5` |
| [EXSpark-C720UZ-USB-V2.0.zip](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-USB-V2.0.zip) | `7d6e159b472440b40c70e03044c526a4742431d9988f6148f3a109062d341f89` |
| [EXSpark-C720UZ-V2.0-ISO1800-showcase.zip](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-C720UZ-V2.0-ISO1800-showcase.zip) | `035464eb1cb5f153e7aeab59d534627347f17900ebb79df1833681abb9745ca5` |
| [EXSpark-Core-V1.4.zip](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-Core-V1.4.zip) | `751f5daa83b4f5871ffec8eb78014cf1fe4195a12016282f3c0ccb31b8c1a221` |
| [P1010010.JPG](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/P1010010.JPG) | `85a0d6c30bea8ef0161cce379e423587436153a2c5cd85b2a440c91e935a8967` |
