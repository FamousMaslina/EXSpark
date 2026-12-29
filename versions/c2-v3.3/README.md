# EXSpark V3.3 · Olympus CAMEDIA C-2 / D-230

**EXSpark FW V3.3 unlocks ISO 1600 on the C-2 / D-230, up from the stock ISO 400 limit.**

[Installation](INSTALL.md) · [Release notes and checksums](RELEASE-NOTES.md) · [Source](source/) · [Patch map](patch-map.json)

| Camera | Firmware | Compatible Core | Tested on camera |
| --- | --- | --- | --- |
| C-2 / D-230 | [V3.3](https://github.com/FamousMaslina/EXSpark/releases/tag/fw-v3.3-core-v1.4.1) | [V1.4.1](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) · [V1.5](../z2-v1.0/card/EXSPARK/CORE/CORE.BIN) | ✅ Yes |
| C-720 Ultra Zoom | [V2.0](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v2.0) | [V1.4](https://github.com/FamousMaslina/EXSpark/releases/download/c720uz-fw-v2.0/CORE.BIN) · [V1.4.1](https://github.com/FamousMaslina/EXSpark/releases/download/fw-v3.3-core-v1.4.1/CORE.BIN) · [V1.5](../z2-v1.0/card/EXSPARK/CORE/CORE.BIN) | ✅ Yes |

## Using High ISO

Open the marked launcher photo in playback and press **OK/MENU**. In **Features**, turn on **High ISO**. Press **DISPLAY** to close EXSGUI. Back in live view, press **Down**, scroll past ISO 400 and press **OK** to confirm.

High ISO starts off. It adds **500, 640, 800, 1000, 1250 and 1600** to the EXSpark manual ISO picker. Auto keeps its original 100–400 range. The camera saves the switch when the preference files are available. Turning it off while using an extended value returns the picker to Auto.

| High ISO enabled | ISO 1600 selected |
| :---: | :---: |
| ![High ISO on the Features tab](screens/high-enabled.png) | ![Manual picker showing ISO 1600](screens/picker-1600.png) |

*Emulated screens.* Enabling High ISO turns on ISO Mapping. Disabling ISO Mapping clears High ISO and the current manual request. Starting a new session resets the selected ISO.

## Fixed exposure test

The camera took six 1600 × 1200 JPEGs at **1/50 s, f/2.8 and 5.5 mm**, with flash off. The exposure readout showed the high ISO settings, the M-mode EV meter responded to them and all six Exif values matched the selections.

[![Six photographs from ISO 500 to 1600](samples/iso-inspection.png)](samples/iso-inspection.png)

[![Matching crops of the wall and cabinet, with increasing shadow noise](samples/iso-detail.png)](samples/iso-detail.png)

*Both panels run left to right. Top row · ISO 500, 640, 800. Bottom row · ISO 1000, 1250, 1600.* The first panel shows the whole frame at reduced size. The second uses 440 × 320 crops at one image pixel per source pixel. Select it to inspect the grain.

The wall brightens at each step. The cabinet shows more colour noise as ISO rises, and the window loses highlight detail. Framing shifts slightly. The JPEGs demonstrate a brightness response. Measuring the exact gain relative to ISO 400 would require a matching reference and linear RAW samples.

## Shared Core

Use **Core V1.4.1 or V1.5** for a shooting card shared by C-2 V3.3 and C-720UZ V2.0. To upgrade, back up and replace only `EXSPARK/CORE/CORE.BIN`. Keep the launcher, scripts, film recipes, preferences and RAW slots. Stay with Core V1.4 if the C-2 still runs V3.2.

[Core V1.5](../z2-v1.0/README.md#core-v15-and-hal-v12) adds the DiMAGE Z2’s ARM menu for HAL V1.2. The C-2 continues to load the `C2SP` program through HAL V1.1. Firmware V3.3 draws the longer ISO list and four-digit meter labels. No Olympus firmware update is needed to switch from Core V1.4.1 to V1.5.

The table below describes the original 60,636-byte **Core V1.4.1** [EXC5](../core-v1.3/FORMAT.md) file included with this release. See the [Core V1.5 directory](../z2-v1.0/release.json) for the updated offsets and checksums.

| Section | ABI | Offset | Bytes | CRC32 |
| --- | ---: | ---: | ---: | --- |
| C7IQ | 3 | 512 | 1,334 | `899132DD` |
| C7MF | 3 | 2,048 | 1,318 | `DC3FE0C9` |
| C7UI | 3 | 3,584 | 1,122 | `58AB813D` |
| C2SP | 4 | 5,120 | 55,516 | `924BCA63` |

RAWSpark V0.4 Build 0016 decoded two simulated C-2 EXR1 captures with producer ID `924BCA63`. EXR1 does not store ISO. Keep the matching JPEG for that information.

## Memory and validation

The C-2 reserves 55 KiB for the native program, 100 KiB for display storage and 32 KiB for the monitor. That leaves **325 KiB** in the 512 KiB partition before app allocations. The separate Olympus heap request remains 14,647 bytes. The largest stored bank uses 8,636 of 8,704 bytes. Across 18 existing application regions, 41,041 of 43,956 bytes are occupied. The largest unused tail is 380 bytes.

The [firmware changes](source/fw-v3.3/raw.S) use the camera’s calibration and preserve the stock updater. The [patch map](patch-map.json) lists 152 spans. Offline tests checked 31 groups including picker controls, the manual exposure path, playback, RAW slots and normal stock restoration on simulated NOR. A previous release was restored to stock on a physical C-2. Recovery depends on the Olympus updater remaining accessible.

## Reproduce the binaries

From the repository root on Windows x64, use Python 3.13 and the Gaisler BCC2 2.3.1 SPARC toolchain with GCC 13.2.1. Supply its bin directory and a new output directory. The script compares the firmware, shared Core and patch map with this release.

```powershell
python -B versions/c2-v3.3/tools/rebuild.py --toolchain C:/tools/sparc-bcc-2.3.1-gcc/bin --out work/c2-v33
```

| Component | SHA-256 |
| --- | --- |
| C-2 V3.3 | `129a08c3c577e74d145b986dd4f8662272c0dcbc531eecd56962addd39cb2b48` |
| Shared Core V1.4.1 | `4f27417e7f6c2c7e040cec1bbd0ec3ef6371d3bc7e36249faaba29482538c47c` |
| C-720UZ V2.0, unchanged | `d1ea10ecef9408347adc6e75cf29aa0ab425693362edf7bd9de4ddcad69165c5` |
