**EXSLUA3 brings on-camera scripting to the Olympus C-720 Ultra Zoom.** Choose a script in live view to take a series of photos, change ISO or read a camera setting. The package includes three working examples, their Lua source and a Python compiler.

[**C-720UZ V3.0 + Core V1.6 ZIP**](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/EXSpark-C720UZ-V3.0-Core-V1.6.zip) · [C-720UZ installation](https://famousmaslina.github.io/EXSpark/install-olympus-c720uz.html) · [EXSLUA3 guide and HAL reference](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html)

## Start with TEST

With firmware V3.0 and Core V1.6 installed, turn **PC Link off**, lower the flash and open EXSGUI in still mode. Press **Left** from Features. Choose **TEST** with OK and press OK on **RUN**. Reopen Scripts and highlight RUN to see **OUTPUT 55**. TEST takes no photos.

- **INTERVAL** takes three photographs, waiting five seconds after each of the first two saves.
- **BRACKET** steps through ISO 100, 200 and 400. It restores the previous ISO on normal completion. In M mode the camera held 1/30 s and f/2.8 across all three shots.
- Write your own programs with named functions, integer arrays, loops and [81 HAL V1.3 calls](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html#hal). Standard source files can reach 64 KiB. Extended mode supports 256 KiB. Programs stream from the card with up to 3,072 bytes of script data.

## Compatibility

Core V1.6 works with C-720UZ V3.0 and V2.1, DiMAGE Z2 V1.0 and V1.1, and C-2 / D-230 V3.3. Core V1.6 ran on all three cameras with C-720UZ V3.0, DiMAGE Z2 V1.1 and C-2 V3.3. Z2 V1.0 also passed the menu and settings checks in emulation. Only the C-720UZ on V3.0 runs EXSLUA3. The Z2 keeps its V1.5 status label. The C-2 keeps EXSLUA2.

## Installation

This firmware targets **C-720UZ BOOT 1.000 / USER 1.030**. Read the [installation guide](https://famousmaslina.github.io/EXSpark/install-olympus-c720uz.html) before updating. An incompatible image or power interruption can leave the camera unusable. Keep the two card folders separate. Only `DCOLYMP/E0031030.bin` belongs on the update card. Merge `EXSPARK` and `SCRIPTS` from `shooting-32MB` onto your shooting card. Keep existing settings and photos.

## Limits

Keep PC Link off when running scripts. Use the matching Windows client for USB controls. Opening EXSGUI remotely can close the menu immediately. Use the rear Flash button on the camera if this happens. The scripting engine supports an integer Lua subset. Set aperture and shutter speed on the camera. Active manual focus adjustment and Bulb block scripted capture. If you interrupt a run, check the selected settings before shooting again.

## Downloads and SHA-256

| File | SHA-256 |
| --- | --- |
| [EXSpark-C720UZ-V3.0-Core-V1.6.zip](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/EXSpark-C720UZ-V3.0-Core-V1.6.zip) | `25f99a7d6e93cabfe2cf0ecaa5c8ae1f999d759e641c83680fdbfb4732af4791` |
| [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/CORE.BIN) | `314a5a7234be4b5c06dee655643fef37838d2cd8f472929464d1d21dee402dc7` |
| [E0031030.bin](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v3.0/E0031030.bin) | `763652c756e02d7a0dab74a53363f4f257abd27c20f2079ad7331e3017e997d8` |
