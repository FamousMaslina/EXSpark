# C2-EXSPARK-LOADER-V1 camera test

This package is an **offline-validated first prototype**, with no camera result
yet. Use the owned C-2 / SR973, Global v973u-75 and a healthy camera-formatted
32 MB SmartMedia card. The loader's physical UP mapping, release/repeat delivery,
cache behavior, display and continued playback are the first test's questions.

| Card destination | Package source | Purpose |
| --- | --- | --- |
| `Firmware/firmware.bin` | `Firmware/firmware.bin` | Install the bridge, once |
| `EXSPARK/CORE/CORE.BIN` | `card/EXSPARK/CORE/CORE.BIN` | Native menu core |
| Existing photo directory, e.g. `DCIM/100OLYMP/P7100009.JPG` | `trigger/P7100009.JPG` | Launcher JPEG |

Keep the PC reports and `stock-original-v973u-75.bin` off the card during ordinary
testing. No RAM-dump placeholders or DUMP.LOG are required. The earlier dumper
JPEG marker does not activate this loader. Preserve any same-named photo before
copying the new launcher.

1. Verify the release with `python -B tools/verify_release.py --release .`
   from its extracted root. Back up the card's photos and existing dumper files.
   Install the supplied Firmware folder with the same original Olympus update
   procedure used successfully for the dumper. Keep power stable through the
   update; switch off normally when it has finished.
2. Remove `Firmware/firmware.bin` from the card. Copy the core to the exact path
   above and the launcher JPEG into an existing recognized camera photo folder.
   Retain an ordinary camera JPEG for navigation. Eject the card cleanly.
3. Start in playback and view the launcher. Allow the JPEG to finish. Expected:
   Exspark's basic panel opens automatically, with `CORE V0.1`, `CORE LOADED`
   and `UP - HIDE OR SHOW`. Record time to complete JPEG and time to panel.
4. Tap UP: the panel should hide and its covered stock screen should return.
   Release, tap again: it should reopen. Hold UP for several seconds in each
   state: it should change once, then stay in that state until another distinct
   press. Verify that UP does not start stock zoom in this supported context.
5. Hide the panel and navigate to an ordinary JPEG. Verify a complete image and
   responsive normal navigation. Return to the launcher: the same resident core
   should reopen. Check that the normal camera menu can be opened and closed.
6. Power off normally. For the failure control, rename/remove CORE.BIN on the
   PC, then restart and view the launcher. Ordinary playback and stock UP should
   remain available. Restore the exact core and restart for another attempt.
   A failed attempt is not retried until power cycling.
7. Record results in a fresh directory under this tree's `camera-returns/`.
   Include the firmware/core hashes, exact card paths, which physical button
   acted, tap/hold/release behavior, complete image display, ordinary navigation,
   camera-menu return and normal power-off. A video of those steps is useful.
   The loader writes no diagnostic file; the card files do not prove execution.

If the panel never opens, the display hangs or keys do not behave as above,
preserve the observations before trying a revised core. A native core crash is
not caught by this prototype. Replacing a compatible CORE.BIN and restarting
uses the installed bridge; changes to event translation or bridge callbacks
still require a bridge revision.

The updater and its dependencies are preserved byte-for-byte, and modeled stock
restoration passes offline. To restore stock using a reachable updater, copy
`stock-original-v973u-75.bin` as `Firmware/firmware.bin` on a separate prepared
card and use the original update procedure. This does not establish recovery
from a camera that cannot reach the updater. No camera restoration test is
claimed. DPOF print-order saving stays disabled in the loader firmware.
