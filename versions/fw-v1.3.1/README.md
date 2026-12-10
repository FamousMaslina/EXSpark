# EXSpark Firmware V1.3.1 + Core V0.1.1

Firmware V1.3.1 corrects the UP-button handling in the camera bridge. It keeps
the exact Core V0.1.1 and its stable panel. This update requires installing the
new firmware; an existing matching CORE.BIN can stay on the card.

UP release no longer takes the generic close-panel path. The bridge sends one
toggle per UP gesture and suppresses repeated notifications while held. The
same hook sites and allocated RAM state are used. The bridge grows by 64 bytes
to 6,496 of the existing 8,588 DPOF bytes. DPOF saving remains disabled.

The owner reported “its perfect.” for this version pair. That overall feedback
is retained in `camera-observation.json`; no mode-by-mode input trace, video or
new binary camera capture was supplied. Offline native input tests, 34 loader
cases, exact patch-boundary checks, repeat-build identity, native updater
acceptance and modeled exact-stock restoration passed.

## Install

Use the owned Olympus C-2 / SR973 with Global v973u-75 and a healthy card.
Install `loader/Firmware/firmware.bin` through the same original Olympus update
procedure used previously. Remove the update file after successful installation.
Keep the existing Core V0.1.1 and launcher, or use these unchanged copies:

| Card destination | Package source |
| --- | --- |
| `Firmware/firmware.bin` during installation | `loader/Firmware/firmware.bin` |
| `EXSPARK/CORE/CORE.BIN` | `loader/card/EXSPARK/CORE/CORE.BIN` |
| Existing recognized photo directory | `loader/trigger/P7100009.JPG` |

View the launcher in playback. Tap and release UP to hide; tap and release again
to reopen. A hold should toggle once. See `loader/TESTING.md` for detailed checks.

## Identity and preserved history

| Component | Version | SHA-256 |
| --- | --- | --- |
| Firmware | V1.3.1 | `c43604364ed73779f7e7a4f0d00491ef797e554652930e34798b0010afa280bb` |
| Core | V0.1.1 (unchanged) | `eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29` |

The exact development package is preserved under `loader/`. Its historical name
is C2-EXSPARK-LOADER-V1.1 and its manifest is `d5e006a8cc7b9ca473c15ecb0c200bf5e6a674f4cb9d95136692e8cf849238ad`.
Its source, hashes, patch map and offline evidence are unchanged. Its original
documentation describes camera testing as pending at packaging time; the later
owner feedback is the separate observation above. The displayed Olympus version
remains v973u-75. Firmware V1.3 is the preceding C2-EXSPARK-LOADER-V1 image.

Check the preserved package from this directory with:

```text
python -B loader/tools/verify_release.py --release loader --manifest-sha256 d5e006a8cc7b9ca473c15ecb0c200bf5e6a674f4cb9d95136692e8cf849238ad
```

Source and build instructions are in `loader/source/` and `loader/README.md`.
The core menu remains on SmartMedia; no exposure, RAW or Lua feature is added.
`exsapi` remains a future goal. The stock updater and its dependencies remain
byte-identical to stock, but modeled restoration does not establish forced
recovery or physical restoration. Read the included license/exception and
NOTICE for the separate rights in EXSpark and Olympus material.
