# Install Firmware V1.4.2 and Core V0.2.2

The supported camera observation is the owner's Olympus C-2 / SR973 with Global
v973u-75. The owner confirmed Firmware V1.4.2 / Core V0.2.2 works, including
the corrected GUI buttons. The earlier Core V0.2.1 direction issue is resolved
by this Core update.

## Update an existing V1.4.2 installation

1. Switch the camera off and back up the card.
2. Replace `EXSPARK/CORE/CORE.BIN` with the release's `CORE.BIN` or the file under
   `versions/fw-v1.4.2-core-v0.2.2/card/EXSPARK/CORE/`.
3. Keep the existing firmware, launcher JPEG and scripts. Power cycle.
4. Confirm **CORE V0.2.2**. RIGHT should move SCRIPTS -> FEATURES -> EXIT;
   LEFT moves in reverse. Test a checkmark and single-press DISPLAY close.

This update does not require flashing firmware.

## Install or upgrade from an older firmware

First installation and upgrading older firmware require the original Olympus
update procedure. Use reliable power and a healthy card. Physical restoration
and forced recovery are not established; the preserved updater is not a guarantee
that a camera which cannot reach it can recover.

| Card destination | Release input |
| --- | --- |
| `Firmware/firmware.bin` during firmware installation | `Firmware/firmware.bin` or the separate firmware asset |
| `EXSPARK/CORE/CORE.BIN` | `card/EXSPARK/CORE/CORE.BIN` or the separate Core asset |
| Existing recognized photo directory | `trigger/P7100009.JPG` |

Install Firmware V1.4.2 by the original Olympus updater, remove its update file
after success, then install the Core and launcher and restart. The Olympus
displayed firmware version remains v973u-75; the EXSpark release labels do not
change its VER/DVR fields. DPOF print-order saving is disabled.

Create `EXSPARK/SCRIPTS/` to add short-name files for the SCRIPTS list. FEATURES
lists files beside CORE.BIN in `EXSPARK/CORE/`, excluding CORE.BIN itself.
Neither category executes its files. The combined download includes a Core file;
an empty SCRIPTS directory is optional and may be absent from a Git checkout.

## Controls and verification

Open the launcher in ordinary playback. UP hides/reopens the message;
OK/MENU opens the navigator from the visible message. LEFT/RIGHT change
categories; UP/DOWN select; OK/MENU toggles a checkmark. EXIT plus OK/MENU
closes the navigator; DISPLAY closes it from any category with one press.
Choices persist for the current powered session only.

Check [the exact component hashes](../versions/fw-v1.4.2-core-v0.2.2/README.md)
and the release's `SHA256SUMS.txt`. Offline regression covers category direction
and wrapping, scrolling, toggles, empty and fragmented directories, all three
playback entry paths, native stock receiver/completion, stock repaint, bounded
rendering and exact binary reproduction. These tests are separate from physical
camera behavior; no new timed uptime measurement was supplied.

Source reproduction instructions are in the [technical README](../versions/fw-v1.4.2-core-v0.2.2/README.md).
