# EXSpark C-720UZ V3.0 · Core V1.6 · HAL V1.3

For Olympus C-720 Ultra Zoom BOOT 1.000 / USER 1.030 only. Back up both cards first. Read the [installation guide](https://famousmaslina.github.io/EXSpark/install-olympus-c720uz.html) before proceeding. The updater starts without confirmation. The Olympus procedure warns of cleared shutter and flash counts and damage history. Physical recovery remains unverified.

## Update card

Copy only the DCOLYMP folder from update-8MB to the card root. It must contain only E0031030.bin. Never add an S file. With the camera off, USB disconnected and batteries removed, connect the correct Olympus AC adapter. Insert the update card and close the cover.

Hold OK before pressing POWER. Keep holding OK until the red card-access lamp is steady. Release OK and leave power connected through completion. A blinking lamp follows the steady programming phase. Wait for automatic shutdown before switching cards. The stock USER revision remains 1.030.

## Shooting card

Merge both folders from shooting-32MB into the shooting card root. Copy the two optional defaults to the root only for a fresh installation. Preserve existing settings and photos.

## Try TEST first

1. Keep the two card trees separate. The 8 MB updater has only `DCOLYMP/E0031030.bin`. It must have no S file or C-2 updater. Never put this updater on the 32 MB shooting card.
2. The shooting tree supplies `EXSPARK/CORE/CORE.BIN` and three files in `SCRIPTS`. Keep existing photos and settings. The two optional defaults are for a fresh setup. Replacing existing settings loses saved choices.
3. In live single-shot mode lower the flash head. Keep DISPLAY / PC LINK off. With default bindings hold Flash for one second, then press LEFT from FEATURES. Select TEST with OK, then confirm RUN with OK. Reopen SCRIPTS to check for DONE and OUTPUT 55.
4. INTERVAL and BRACKET take photos. Start with enough free card space and a stationary target. INTERVAL waits three seconds and takes three photos, with a five-second pause after each of the first two saves. BRACKET uses an integer array to select ISO 100, 200 and 400. It restores the previous ISO on normal completion. An arrow stops further script execution. A submitted exposure may still finish.

Check [EXSLUA3.md](EXSLUA3.md) for the compiler, arrays, HAL calls, limits and optional memory rules. [BUTTONS.md](BUTTONS.md) covers existing controls, RAW EXIF, AF and ISO. [PC client](pc-client/README.md) covers the separate USB controls.

## Scope

- The PC compiles ASCII Lua source to portable .XL3 files. Startup scans the directory. Programs stream from the shooting card. One selection, no autorun and no write access to script files.
- 64 KiB source by default, 256 KiB with `--@extended 1`. Essential script data uses up to 3,072 bytes inside fixed USER memory while EXSGUI is closed. No access to the live MiB is needed. This build denies all grants there.
- Core V1.6 adds a scripting descriptor. The older C-2 and Z2 firmware paths retain their existing behavior. Only the C-720UZ with V3.0 runs EXSLUA3. The Z2 status page still displays its pinned V1.5 profile.
- The script language is an integer Lua subset. Timing depends on the Olympus event loop and storage. The 64 KiB and 256 KiB source limits were tested in emulation.

## Camera checks

The C-720UZ ran TEST, INTERVAL and BRACKET. Manual mode held 1/30 s and f/2.8 at ISO 100, 200 and 400. The C-2 V3.3, DiMAGE Z2 V1.1 and C-720UZ V2.1 also ran Core V1.6. Z2 V1.0 compatibility was checked in emulation. See [the scripting guide and HAL reference](https://famousmaslina.github.io/EXSpark/olympus-c720uz-exslua3.html).

| Component | SHA-256 |
| --- | --- |
| Firmware V3.0, USER 70B83444 | `763652c756e02d7a0dab74a53363f4f257abd27c20f2079ad7331e3017e997d8` |
| Core V1.6 | `314a5a7234be4b5c06dee655643fef37838d2cd8f472929464d1d21dee402dc7` |

The release manifest lists individual file hashes. The update and shooting payloads, sample sources, compiler and PC client are separate parts of the archive.
