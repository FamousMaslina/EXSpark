# Install EXSpark V1.1 on the Konica Minolta DiMAGE Z2

> [!WARNING]
> **DiMAGE Z2 only.** This is an independent modification of the SX745 1.02 application. An interrupted or failed installation can leave the camera unusable. Recovery has not been demonstrated. Stop if the model or base revision is uncertain, the card connection is unreliable or power is unstable.

## Prepare one SD card

1. Check the camera model and base version. In Setup, highlight tab 1 and press Macro to see the version. Read the [manufacturer’s 1.02 update guide](https://www.konicaminoltasupport.com/fileadmin/camera_minolta/Firmware/Install_Manual/oi2725firmware102e.pdf) for power, switch positions and reset instructions. The manufacturer’s guide covers stock firmware.
2. Back up the entire card to a PC. Use a clean, writable, camera-compatible FAT16 SD card. A 32 MB card was tested. Use fresh alkaline batteries, fully charged Ni-MH batteries or a reliable dedicated AC adapter.
3. Extract the [Z2 and Core ZIP](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/EXSpark-Z2-V1.1-Core-V1.5.zip) on your PC. Check the extracted files against `SHA256SUMS.txt` in the ZIP and verify the [release checksums](https://github.com/FamousMaslina/EXSpark/releases/tag/z2-fw-v1.1). On a fresh card copy the contents of **card** to the root. If you already use Z2 V1.0 with Core V1.5, replace only `FIRMWARE/FIRMWARE.BIN`. Keep both Z2PREF files. Do not copy the parent folder. Keep existing photographs and DCIM folders.

~~~text
FIRMWARE/FIRMWARE.BIN
EXSPARK/CORE/CORE.BIN
Z2PREF0.CFG
Z2PREF1.CFG
~~~

The two CFG files are initial settings. Replacing both resets EXSpark preferences. Leave other firmware updates, including SUB_FIRM.HEX, off this card.

## Install and test

1. Safely eject the card and insert it with the camera off. Set the switch to playback and turn on the camera. Check the update prompt before confirming with the centre button.
2. Leave power and the card connected until the camera confirms completion. Follow its shutdown instructions. Switch to recording before powering up again.
3. Follow the manufacturer’s reset instructions in Setup tab 3. Reset Default clears camera settings. The stock version display alone does not identify EXSpark.
4. In still live view on the rear LCD or in the electronic viewfinder, tap **OK** and check **Status** for EXSpark V1.1 and Core V1.5. Select **Features → Save As → RAW+JPG** and test a shot with enough free space. Wait for the write to finish before removing the card.

**The update folder can stay on the card.** Normal recording loads Core with the updater present. Starting in playback may show the update prompt again. Choose **No** to decline a repeat installation.

## Existing Olympus installations

On a C-720 Ultra Zoom V2.0 or C-2 V3.3 shooting card, back up the old Core and replace only `EXSPARK/CORE/CORE.BIN` with [Core V1.5](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/CORE.BIN). Keep existing launchers, RAW slots, scripts and settings. The Z2 firmware and Z2PREF files are for the Z2 SD card only.
