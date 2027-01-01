# EXSpark C-720UZ V3.0 with shared Core V1.6

Firmware V3.0 with Core V1.6 targets
Olympus S0031000 / E0031030. Keep the existing preference files. The
C-720UZ adapter uses HAL V1.3 and still reads GUI3 ABI 0x0101. Use Core V1.6 to enable scripting. Use a trusted PC only.
USB debugging exposes camera RAM.

## Get to SCRIPTS

From FEATURES press LEFT once. Choose one script with OK, then press OK on RUN. Keep PC LINK off. See README.md and EXSLUA3.md for the format, limits and examples.

## Get to IMAGE

In live single-shot shooting with the flash head down, hold Flash for one second
with the default bindings. From FEATURES press **RIGHT once**. Use UP or DOWN
for rows, OK to change a setting and CLOSE to return to shooting.

The complete tab order is **FEATURES / IMAGE / STATUS / HELP / DISPLAY / MF / SCRIPTS**.
DISPLAY is three LEFT presses from FEATURES. AF LABEL follows REOPEN.

## Choose a Quick ISO shortcut

Under FEATURES select FLASH TAP, DOUBLE TAP or FLASH HOLD. Press OK to cycle
through NONE, RAW, EXSGUI, OLY ISO, RAW+JPEG and EXS ISO. You can give different
gestures different destinations.

- **OLY ISO** opens the normal Olympus picker and clears the EXSpark ISO override.
  It retains the Olympus value underneath. Existing ISO bindings use this action.
- **EXS ISO** opens IMAGE on ISO STD, even with REOPEN set to LAST. It preserves
  the current setting. Repeat the shortcut from IMAGE to close it.
- For example, leave FLASH TAP on RAW and FLASH HOLD on EXSGUI. Set DOUBLE TAP
  to EXS ISO. Tap Flash twice within about 0.35 seconds. Enabling a double tap
  delays the single tap until the window closes and an event arrives.
- If no gesture opens EXSGUI, hold Flash for three seconds to recover the menu.

## IMAGE settings

| Row | Choices | On restart with saved preferences |
| --- | --- | --- |
| ISO STD | OLYMPUS, 80, 100, 125, 160, 200, 250, 320, 400, 500, 640, 800, 1000, 1250, 1600 | Restores the selection |
| H-ISO 1800 | OFF or ON | Restores the switch and underlying ISO STD selection |
| EXT AUTO | OFF or ON | Restores the switch. Defaults to OFF |
| MIN AUTO | 80 through 1600 | Restores the lower bound. Defaults to 100 |
| MAX AUTO | 80 through 1600 | Restores the upper bound. Defaults to 400 |
| JPEG QUAL | AUTO, SMALL, NORMAL, FINE, BEST | Returns to AUTO |
| [EXS AF Tune 1.0] | OFF or ON | Restores the switch only. Fresh defaults are OFF |
| AF RETRY | AUTO or OFF, shown when Tune is ON | Restores the preference. Defaults to AUTO |

**LEFT and RIGHT change ISO STD** only while that row is highlighted.
OK advances. The list wraps in both directions. Press DOWN before using
RIGHT for STATUS. With H-ISO active, OK or RIGHT returns to OLYMPUS
and LEFT selects 1600. Turning off H-ISO restores the underlying choice.
Old B3 low-gain index 15 falls back to OLYMPUS.

V3.0 upgrades saved ISO 64 to 80, including either Auto limit.
**ISO 80 remains experimental**, including as an Auto bound. The
firmware requests lower gain and reports the intended numeric value.
Highlight colour, clipping, sensitivity and noise still need camera tests.
Use ISO 100 as the first reference.

Use OK on each Auto row. Limits can be equal. Crossing a limit moves
the other limit to match. ON ACTIVE requires OLYMPUS, H-ISO off and
Olympus ISO Auto. ON M means suspended in Manual. ON OLY means Olympus
has a fixed ISO. ON FIXED or ON HIGH means an EXSpark choice has priority.
The limits survive mode changes. Setting OFF restores native Auto.
When active, the scene modes use the Olympus fixed-ISO Program exposure
calculation. Shutter and aperture choices can differ from their scene defaults.

The Olympus menu shows its own setting. JPEG quality applies to the primary
single-shot HQ or SHQ image, including paired RAW+JPEG. The camera can increase
compression to fit its original budget. A wide RAW stays at 6,048,000 bytes.

## RAW EXIF

On FEATURES, move down to **RAW EXIF** below SET WB. Press OK to toggle.
CLOSE is one more row down. The default is ON, including when upgrading from B6.
An explicit V2.1 or V3.0 OFF selection persists and keeps the original RAW layout.
ON stores shutter time, aperture, ISO and exposure mode
with both RAW and RAW+JPEG. The file size and ten-bit samples stay the same.
Use **RAWSpark V0.6.1 Build 0021** for tagged files. Older versions can reject
them. No JPEG is needed for conversion. Bulb time is estimated from the
camera timer and includes dispatch overhead.

## Saving and restoring

Use the existing **C7200.CFG and C7201.CFG** files in the root of the 32 MB
shooting card. If both are absent, the optional defaults in this package
provide a fresh pair with RAW EXIF enabled. Preserve existing files. Each is a 512-byte mirror.
With both valid, Flash bindings, ISO STD, H-ISO, all three Auto settings, AF Tune, AF RETRY, AF LABEL, RAW EXIF and PC LINK save on each change.
Wait for SAVED. SESSION ONLY means the change is temporary. SAVE FAILED means
the camera could not verify the write. A single valid mirror can still restore
its other settings. PC LINK requires two valid mirrors to restore. Leave the card in place while the camera is writing.

Restoration runs at the first eligible shooting-idle event with the card mounted,
or on the first EXSpark gesture. Start in single shot with the flash head down,
let live view settle and check IMAGE before relying on a restored setting.
Without configuration files the defaults are Olympus ISO, H-ISO off and AF Tune off.

## What AF Tune does

OFF uses the normal Olympus AF search. ON keeps the first half-press stock.
Use P/A/S/M on the dial, single shot, full optical telephoto, digital zoom off,
flash head down, normal autofocus and MANUAL off on the MF tab. After a successful
lock, release the shutter fully and half-press again within about eight seconds.
With unchanged tracking and a recent lock between counts 380 and 450,
EXSpark shortens the first sweep. Olympus still evaluates fresh scores, refines
the peak and moves to the result. EXSpark checks contrast on both sides.
An ambiguous result can cost one additional full search. The camera never saves
the focus position to the preference files.

V3.0 can learn from a successful full sweep that started at 545. The stored
position must still be in the eligible range. A failed search or a retry
clears the shortcut for the next press. Wide and middle zoom retain Olympus
AF. The manual focus range is unchanged.

**IMAGE / AF RETRY** appears when Tune is on. AUTO allows one full Olympus
retry for a doubtful shortcut if the first attempt used at most 24 rows and
less than about three seconds. OFF prevents that extra search. A weak or
changed subject can produce a no-lock, especially with OFF. Release and
half-press again for a stock search. Neither choice limits stock search time.
A simulated flat target used 35 rows with stock, 61 with B2, 45 with AUTO
and 10 with OFF. All four failed to lock. Row counts do not measure seconds.

**DISPLAY / AF LABEL** defaults to OFF. Switch it on for the half-press
indicator and diagnostic timestamps. AF means a standard Olympus search,
AF+ a shortened search, AF-R a full retry, and MF a manual PRESET hold.
These labels describe the path. Use the Olympus confirmation for lock status.
The label can disappear during a preview stop or when other graphics occupy
its space. Physical visibility and V3.0 focus performance remain unverified.

For the first comparison, alternate OFF and ON at full optical zoom. Compare
repeated half-presses, changes in subject distance and low contrast. Check
saved image detail as well as time to lock and time until shooting is possible.
Check release during a search and the next press. If focus becomes unreliable,
turn AF Tune off. Avoid repeated operation against a mechanical stop.

## PC preview and single shots

Use the matching V3.0 Windows client in pc-client. V3.0 services input after
Olympus collects incoming events, including during recurring display updates.
The request deadline remains about one second. Hardware testing is pending.
The client records live progress in monitor.jsonl. On camera, disable manual focus,
select single shot with flash down, then enable DISPLAY / PC LINK and close
EXSGUI. Wait for SAVED to keep this choice after restart. Keep the controls clear. Read
pc-client/README.md before connecting. Remote control is experimental.
The Olympus button enters the Camera tab. DOWN, RIGHT, DOWN, RIGHT
opens white balance through Picture. The separate Olympus ISO button
opens the stock ISO list when ISO STD is OLYMPUS. Use the four arrows
for native navigation. Card, Setup and unsupported dialogs stay guarded.
Half press attempts focus without firing. Press it again after a lock or
miss to refocus. Take one requests a single shot after either result.
A focus warning can accompany a saved photo. Check the file before
considering another shot if the outcome is uncertain. Switch PC LINK
off locally before using manual focus or connecting to an untrusted PC.
Use Core V1.6 to enable SCRIPTS. Keep both settings files.

AF Tune remains telephoto only. A B3 distance change raised a possible
false lock. Use Tune OFF when checking focus and for the first PC runs.
No wide or mid zoom timing reduction is claimed.

## Files and identity

Keep the archive on the PC. The two trees belong to separate cards.

- The 8 MB updater uses only `update-8MB/DCOLYMP/E0031030.bin`. Keep S files
  and the C-2 updater off this card.
- The 32 MB shooting tree contains `shooting-32MB/EXSPARK/CORE/CORE.BIN`.
  Preserve photos, existing preference files and other EXSpark content.
- The shared Core retains the C-2 V3.3 payload with updated version labels
  and checksums. The Z2 section is byte-identical to Core V1.5 because
  the ARM firmware checks its CRC. The Z2 status page still displays V1.5.
  No C-2 or Z2 firmware is supplied.

| Component | SHA-256 |
| --- | --- |
| C-720UZ V3.0, USER 70B83444 | 763652c756e02d7a0dab74a53363f4f257abd27c20f2079ad7331e3017e997d8 |
| Core V1.6 | 314a5a7234be4b5c06dee655643fef37838d2cd8f472929464d1d21dee402dc7 |
| C-2 V3.3 comparison firmware | 129a08c3c577e74d145b986dd4f8662272c0dcbc531eecd56962addd39cb2b48 |

An interrupted update can leave the camera unusable. Preserve the verified backup
and follow the Olympus repair procedure D-2 for the exact body and power setup.
The copied NOR tests cannot establish successful physical installation or boot.
