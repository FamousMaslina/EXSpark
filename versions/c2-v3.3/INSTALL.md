# Install C-2 V3.3 and shared Core V1.4.1

| Camera | Firmware | Compatible Core | Tested on camera |
| --- | --- | --- | --- |
| C-2 / D-230 | [V3.3](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) | [V1.4.1](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) | ✅ Yes |
| C-720 Ultra Zoom | [V2.0](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.0) | [V1.4](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) and [V1.4.1](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) | ✅ Both |

**C-2 V3.3 requires Core V1.4.1.** If the C-720UZ already runs V2.0, skip the firmware steps. For a new C-720UZ installation use [its own guide](../c720uz-v2.0/INSTALL.md) and choose V1.4.1 for a shared shooting card.

> [!WARNING]
> The [C-2 firmware](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/firmware.bin) is for Global SR973 `v973u-75` only. Stop if the model or revision is uncertain. Use reliable power and camera-formatted SmartMedia. A failed or interrupted update can leave the camera unusable. Never interrupt programming, remove power or open the card door while writing.

Back up both cards and [verify the file hashes](RELEASE-NOTES.md#downloads). The tested setup uses an 8 MB update card and a 32 MB shooting card. Keep firmware update folders off the shooting card. Never put `Firmware` and `DCOLYMP` on the same update card. Prepare the shooting card before starting the firmware update.

## C-2 / D-230 only

1. Place `firmware.bin` in `Firmware` on the update card. Safely eject the card and insert it with the camera off.
2. With the lens cover closed, start in playback. Follow the Olympus update prompts. Leave the card and power connected until programming completes. Decline a repeat update and power down.
3. Switch to the prepared shooting card. Open the marked launcher photo in playback and press **OK/MENU**. The tab order is **Features · AF · WB · FILM · Scripts · Misc**. Use **DISPLAY** to close.

Normal stock rollback worked on a physical C-2 with an earlier release. Recovery requires access to the stock updater. Shooting digital zoom, burst, Movie recording and playback, Panorama, 2 in 1 and DPOF print-order writing remain disabled.

## Prepare the shooting card

**Existing EXSpark installations.** Update [CORE.BIN](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) at `EXSPARK/CORE/CORE.BIN`. Keep settings, startup files, launchers, recipes, scripts, RAW slots and pictures. Add the optional files below only where needed.

**Fresh installations.** Use short filenames. Copy resources from the extracted [Core V1.4.1 card package](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/EXSpark-Core-V1.4.1.zip). A shared card can contain both cameras’ shooting resources.

| Folder in the package | What to copy to the card root |
| --- | --- |
| `shared` | The `EXSPARK` folder containing `CORE/CORE.BIN`. |
| `C720UZ-defaults` | `C7200.CFG` and `C7201.CFG` if both are missing. These mirrors save the button assignment. |
| `C2-defaults` | The marked launcher, startup file, preferences, four blank RAW slots, example scripts and the Chrome 64 recipe. Only use defaults on an empty card. Merge the two `EXSPARK` directories. |
| `tools` | Keep this folder on the PC. |

The C-2 expects FAT12 or FAT16 with two matching FATs and clusters of at least four 512-byte sectors. Back up completed `RAW0001.BIN` through `RAW0004.BIN` with their matching JPEGs before reusing slots. Never overwrite captures with blank files. The [Chrome 64 recipe](CHROME64.FLM) belongs at `EXSPARK/FILM/CHROME64.FLM`.

The C-720UZ no longer needs a trigger JPEG for its menu. The [optional leaf](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/P1010010.JPG) still arms one shot when opened in full playback. Copy the original file to `DCIM/100OLYMP` only if that filename is free. Do not edit the image or strip its metadata.

**Core V1.4.1 RAW conversion.** [RAWSpark V0.4 Build 0016](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.4-b0016) accepts both EXSpark capture formats regardless of Core version. Use **Add files** to select multiple C-2 BIN and C-720UZ RAW files, then **Convert all**. To inspect the two original C-2 fields separately, run the following from the extracted card package root with a local copy of a V1.4.1 BIN and a new output directory.

```powershell
python -B tools/raw.py extract RAW0001.BIN output
```

This verifies the completed slot and exports the two fields and a preview. Keep a separate backup of the original.
