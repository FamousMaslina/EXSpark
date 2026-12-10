# Exspark Core v0.1.1

**Core-only test update for the installed C2-EXSPARK-LOADER-V1 firmware.**
Replace `EXSPARK/CORE/CORE.BIN` and restart the camera. No firmware update is
included or needed. Keep the existing launcher JPEG. The original V1 release
folder, archive, bridge, old core and stock updater remain unchanged.

This revision addresses the two reported V0.1 symptoms:

- The panel stays drawn during preparation/idle callbacks. It no longer
  restores the stock background and then draws itself again on every loop.
- Every UP notification delivered by the V1 bridge toggles the panel. It no
  longer stays locked after the first UP while waiting for a release callback
  that was not observed on the camera.

The core compares the packed display with its own panel, retains observable
stock pixel changes in its saved background and writes only changed halfwords.
It restores the background when hidden or when navigation leaves the panel.
All panel lettering and rendering remain inside CORE.BIN. ABI version stays 1.

**Camera verification is pending.** V1's interface does not identify whether
successive UP notifications represent distinct presses or physical autorepeat.
This core deliberately treats each as a press. If holding UP now makes the
panel toggle repeatedly, a reliable press/release or repeat distinction is
still needed in the bridge. The native tests do not establish that distinction.

## Install and test

1. Switch the camera off and back up the existing `EXSPARK/CORE/CORE.BIN`.
2. Copy the file from this package's `card/EXSPARK/CORE/CORE.BIN` over that
   exact card path. Keep the installed V1 firmware and existing launcher JPEG.
3. Eject the card, restart in playback with the cover closed, and select the
   launcher. Confirm that the panel says **CORE V0.1.1**.
4. Observe whether it remains stable. Tap and release UP several times: each
   separate press should alternate hidden/visible. Then hold UP for several
   seconds and report whether it changes only once or keeps toggling.
5. View an ordinary image and return to the launcher. Check normal image
   display and navigation. Repeat the panel/tap/hold checks in Quick View.
   Live camera-mode activation remains outside V1's supported context.

Reverting requires restoring the backed-up V0.1 CORE.BIN and restarting.
Changing a card file while the core is resident does not replace the running
program until a power cycle. No dump placeholders or configuration files are
required, and the core writes no log to the card.

The file is **3,808 bytes**. Core code/data/BSS occupy **14,176 bytes** at
runtime, including the 10,752-byte saved screen area. Loader state, header,
alignment and allocator bookkeeping add to this; the allocation request is
15,095 bytes. Exact hashes and sizes are in `release.json`.

## Offline evidence and limits

Native SPARC checks use the exact released V1 firmware and real loader, parser,
sector wrappers and allocator. They cover all three selected-image paths,
repeated UP notifications without an invented release, every intermediate
preparation callback, unchanged-idle zero framebuffer writes, partial-word
stock updates, high-bit preservation, complete observable repaints, reopening
the resident core, FAT16 fragmentation/MBR, a different heap placement and the
loader's negative file/format matrix. Repeated builds match. The core's image
and read-only data remain unchanged during these tests.

MCU input delivery, physical scanout, NAND dispatch and cache ASIs retain the
explicit fixtures used by the frozen Full V3.3 harness. Physical timing and
the camera's hold/repeat behavior remain unverified. A stock pixel write that
exactly equals the overlaid pixel cannot be distinguished from an unchanged
overlay by this compositor; exact restoration of such an unobservable update
would require an appropriate bridge/display callback.

The unchanged V1 firmware retains its independent patch audit and modeled
updater/restoration checks. This core adds no NOR patch spans, stock calls,
MCU requests, timer waits, card writes or stock-global writes. The package
contains no firmware BIN. The old V1 camera report is retained separately from
new offline results; V0.1.1 has no camera result yet.

Build in the original workspace, with fresh output paths:

```powershell
& .\.venv\Scripts\python.exe -B c2-exspark-loader/core-v0.1.1/build_core.py --out tmp/exspark-core-011
if ($LASTEXITCODE -ne 0) { throw 'Core build failed' }
```

The archived source requires the workspace's pinned firmware/helpers and BCC2
compiler; it does not install or modify either frozen EXS-Harness release.
