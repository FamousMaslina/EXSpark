# EXSpark V2.1 for the Olympus C-720 Ultra Zoom · Core V1.5.1

**V2.1 adds ISO 80, adjustable Auto ISO limits and exposure information in RAW files.** On Windows, you can now preview the scene over USB and take a single photo from the PC.

**Core V1.5.1 passed on-camera tests** on the Olympus C-720UZ, Olympus C-2 / D-230 and Konica Minolta DiMAGE Z2.

## Shooting with V2.1

Lower the flash head and hold the rear Flash button for one second with the default shortcuts. From **Features**, press **Right** once for **Image**.

- **ISO and Auto ISO.** Use Left or Right on **ISO STD** to choose ISO 80–1600. H-ISO 1800 stays separate. For Auto ISO, select **Olympus**, leave H-ISO off, set Olympus ISO to Auto and enable **EXT AUTO**. Start with the default range of 100–400 or set your own limits. Manual exposure keeps its fixed ISO.
- **RAW EXIF.** On by default for RAW and RAW+JPEG. [RAWSpark V0.6.1 Build 0021](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.6.1-b0021) reads shutter speed, aperture, ISO and exposure mode directly from the RAW. Turn **Features → RAW EXIF** off for older converters.
- **Flash shortcuts.** Assign **EXS ISO** to open the Image tab directly or **OLY ISO** to clear the override and open the Olympus ISO menu.
- **AF Tune 1.0** is experimental and starts off. At full optical zoom it can shorten a repeat focus search after a recent lock. **Display → AF Label** shows the search type. Use the Olympus focus indicator to check for a lock.

In a camera test, RAWSpark preserved the exposure settings and all 3,024,000 sensor samples when converting two RAW files shot at ISO 1250, 1/4 s and f/2.8 in Program AE.

## USB preview and control

Enable **Display → PC Link** on the camera. The Windows client supports a small grayscale preview, Olympus menu navigation, Half Press, Release and Take One. Half Press only focuses. Take One can save a photo even when focus is unconfirmed.

**Known issue.** Opening EXSGUI from the PC can close it immediately. Open EXSGUI with the camera’s Flash button instead.

## Before installing

- **C-720UZ only.** Check for BOOT 1.000 and USER 1.030. Read the [installation guide](https://famousmaslina.github.io/EXSpark/install-olympus-c720uz.html) and back up your cards first. Put only `DCOLYMP/E0031030.bin` on the update card. Never add an S file or a C-2 updater. Programming starts without confirmation.
- **Shooting card.** The full menu requires firmware V2.1 with Core V1.5 or V1.5.1. With firmware V2.0 or Core V1.4 or V1.4.1, the camera keeps the V2.0 menu. We recommend Core V1.5.1 at `EXSPARK/CORE/CORE.BIN`. Keep your existing `C7200.CFG` and `C7201.CFG`. The defaults in the ZIP are for new cards.
- **USB.** Keep the PC client and its update folder together on your computer. Use a trusted PC. Diagnostic access exposes camera memory and replaces normal card browsing. Transfer photos with a SmartMedia reader.

[Camera guide](https://famousmaslina.github.io/EXSpark/olympus-c720uz-raw.html) · [Windows USB guide](https://famousmaslina.github.io/EXSpark/olympus-c720uz-usb-monitor.html) · [Full project guide](https://github.com/FamousMaslina/EXSpark/blob/c720uz-fw-v2.1/README.md#olympus-camedia-c-720-ultra-zoom)

## SHA-256

| Download | SHA-256 |
| --- | --- |
| [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/CORE.BIN) | `e8ea9530ce34a0fc85eb93aa4a2fcf068c5d9203033904a4022a4b94b68778fb` |
| [E0031030.bin](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/E0031030.bin) | `8b43190dc05bd17f6ef1091d0895527531a7dd9041666a9ea4532d92331b1bfe` |
| [EXSpark-C720UZ-V2.1-Core-V1.5.1.zip](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.1/EXSpark-C720UZ-V2.1-Core-V1.5.1.zip) | `557d086b02722a45e5261106df4e5f5baa9f4313030377519c65a72a7f6cacd5` |
