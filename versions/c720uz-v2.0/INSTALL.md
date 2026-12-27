# Installing EXSpark Core V1.4

**Use exactly one firmware update for your model.** The two updates are incompatible. Both read the same `EXSPARK/CORE/CORE.BIN` from a shooting card. Back up the entire card to a PC before changing it.

| Camera | Required base | Firmware download | Path on the update card |
| --- | --- | --- | --- |
| Olympus CAMEDIA C-2 / D-230 | Global SR973 `v973u-75` | [V3.2](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.2-core-v1.3/firmware.bin) | `Firmware/firmware.bin` |
| Olympus CAMEDIA C-720 Ultra Zoom | BOOT 1.000 / USER 1.030 | [V2.0](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/E0031030.bin) | `DCOLYMP/E0031030.bin` |

> [!WARNING]
> Stop if your camera or base revision differs or is unknown. Use reliable power and camera-formatted SmartMedia. A failed or interrupted update can leave the camera unusable. Never interrupt programming, remove power or open the card door while writing. Keep the two update folders on separate cards or remove the previous updater before changing cameras.

A separate 8 MB update card and 32 MB shooting card were used for testing. The update card contains only the selected update folder plus ordinary camera directories. Keep firmware update folders off the shooting card.

**Pair C-720UZ V2.0 with Core V1.4.** Upgrade both components to use the Image and MF tabs. C-2 V3.2 needs no reflash. [Check both downloads](RELEASE-NOTES.md#sha-256).

## C-2 / D-230 only

1. Place `firmware.bin` in `Firmware` on the update card. Safely eject the card and insert it with the camera off.
2. With the lens cover closed, start in playback. Follow the Olympus update prompts. Leave the card and power connected until programming completes. Decline a repeat update and power down.
3. Switch to the prepared shooting card. Open the marked launcher photo in playback and press **OK/MENU**. The tab order is **Features · AF · WB · FILM · Scripts · Misc**. Use **DISPLAY** to close.

Normal stock rollback worked on a physical C-2 with an earlier release. Recovery requires access to the stock updater. Shooting digital zoom, burst, Movie recording and playback, Panorama, 2 in 1 and DPOF print-order writing remain disabled.

## C-720 Ultra Zoom only

> [!WARNING]
> The update starts **without a confirmation screen**. The Olympus procedure warns of cleared shutter and flash counts and damage history. See the C-720UZ repair manual, D-2 section 2-1. Physical recovery remains unverified.

1. Put only `E0031030.bin` in `DCOLYMP`. Never add an S file. With the camera off, USB disconnected and batteries removed, connect the correct Olympus AC adapter. Insert the update card and close the cover.
2. Hold **OK** before pressing **POWER**. Keep holding OK until the red card-access lamp is steady. Release OK and leave power connected through completion.
3. A blinking lamp follows the steady programming phase. Wait for automatic shutdown before switching cards. The stock USER revision remains 1.030.
4. Insert the shooting card. In still mode with the flash head down, hold rear Flash for one second to open EXSGUI. By default a tap toggles RAW. Saved shortcuts can override these defaults. If needed, hold Flash for three seconds when no shortcut opens the menu.

Check **Status → Core** for V1.4. From Features, press Left once for MF or twice for Image.

Diagnostic USB replaces normal mass storage. Connect only to trusted computers. Read the [Windows USB guide](usb/README.md) before connecting. Transfer photographs using a SmartMedia reader.

## Prepare the shooting card

**Existing EXSpark installations.** Update [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) at `EXSPARK/CORE/CORE.BIN`. Keep settings, startup files, launchers, recipes, scripts, RAW slots and pictures. Add the optional files below only where needed.

**Fresh installations.** Use short filenames. Copy resources from the extracted [Core V1.4 card package](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/EXSpark-Core-V1.4.zip). A shared card can contain both cameras’ shooting resources.

| Folder in the package | What to copy to the card root |
| --- | --- |
| `shared` | The `EXSPARK` folder containing `CORE/CORE.BIN`. |
| `C720UZ-defaults` | `C7200.CFG` and `C7201.CFG` if both are missing. These mirrors save the button assignments. |
| `C2-defaults` | The marked launcher, startup file, preferences, four blank RAW slots, example scripts and the Chrome 64 recipe. Only use defaults on an empty card. Merge the two `EXSPARK` directories. |
| `tools` | Keep this folder on the PC. |

The C-2 expects FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Back up completed `RAW0001.BIN` through `RAW0004.BIN` with their matching JPEGs before reusing slots. Never overwrite captures with blank files. The [Chrome 64 recipe](../core-v1.3/CHROME64.FLM) belongs at `EXSPARK/FILM/CHROME64.FLM`.

The C-720UZ no longer needs a trigger JPEG for its menu. The [optional leaf](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/P1010010.JPG) still arms one shot when opened in full playback. Copy the original file to `DCIM/100OLYMP` only if that filename is free. Do not edit the image or strip its metadata.

**Core V1.4 RAW conversion.** [RAWSpark V0.4 Build 0016](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016) accepts both EXSpark capture formats regardless of Core version. Use **Add files** to select multiple C-2 BIN and C-720UZ RAW files, then **Convert all**. To inspect the two original C-2 fields separately, run the following from the extracted card package root with a local copy of a BIN and a new output directory.

```powershell
python -B tools/raw.py extract RAW0001.BIN output
```

This verifies the completed slot and exports the two fields and a preview. Keep a separate backup of the original.
