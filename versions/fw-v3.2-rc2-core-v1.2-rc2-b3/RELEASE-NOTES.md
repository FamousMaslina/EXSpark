# Firmware V3.2-RC2 + Core V1.2-RC2-B3

**Custom white balance and AF Visualization for the Olympus CAMEDIA C-2 / D-230.** Use both downloads when upgrading from RC1 or stable. If V3.2-RC2 is already installed, update only the Core.

- Open the new **WB** tab for manual gains, six starting points, two colour shifts and Reset WB.
- Enable **White Paper**, enter live view normally and aim at evenly lit white paper. Press **OK** at **[SET WB]**, hold still through **READING**, then return to playback and wait for **SAVED**.
- Enable **AF Visualization** to see an estimated central check area after a successful half-press. The outline does not identify the exact subject. Manual focus remains available in A, S and M.
- Convert B3 RAW files with [RAWSpark V0.2.7 Build 0014](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.2.7-b0014). Earlier versions reject producer `C06DF66E`. Back up all four slots and their JPEGs before reuse.

**Camera testing** · The original RC2 White Paper routine froze on the C-2. B2 replaced the automatic mode switches with a live prompt and worked on camera. B3 retains that workflow and adds the WB tab and reset confirmation. Ten targeted offline test groups passed for B3. Camera validation of B3 is pending.

[Olympus Auto WB](samples/auto-wb.JPG) · [White Paper on B2](samples/white-paper.JPG) · [Controls, limitations and source](README.md) · [Patch map](patch-map.json)

## Installing the pair

**Global SR973 v973u-75 only.** Back up the entire SmartMedia card and use reliable power. Interrupted programming can leave a camera unusable. Normal stock rollback worked on an earlier build. Forced recovery remains unverified.

1. If V3.2-RC2 is already installed, skip the firmware update. Otherwise place `firmware.bin` at `Firmware/firmware.bin` on the card. Safely eject it, insert it with the camera off, and start in playback with the lens cover closed. Follow the normal Olympus update prompts. Leave the card and power in place until writing completes. Decline any repeat update and power down. Remove the update file if it remains.
2. With the camera off, put `CORE.BIN` at `EXSPARK/CORE/CORE.BIN`. Preserve existing settings, launcher, scripts, photos and RAW files. For an empty card, follow the [fresh card instructions](README.md#fresh-card).
3. Open the marked launcher in playback and press **OK/MENU**. The tab order is **Features · AF · WB · Scripts · Misc**.

DPOF print-order writing, shooting digital zoom, burst, Movie recording and playback, Panorama and 2 in 1 remain disabled.

## SHA-256

| Download | SHA-256 |
| --- | --- |
| Firmware V3.2-RC2 · `firmware.bin` | `8ab3617aefe0255f821388f38ce9f28186081884d223213e0e53489d52694606` |
| Core V1.2-RC2-B3 · `CORE.BIN` | `6ccefcb699031dce392429eb6f9e948ae81fe8e38db0859fc4640de675fea47e` |
