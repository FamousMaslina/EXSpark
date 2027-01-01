# C-720UZ V3.0 Windows client

This package requires the V3.0 build with USER 70B83444 and RAW EXIF
enabled by default. The earlier V2.1 client checks a different checksum.

Use the extracted archive and keep its PC and update directories together.
This client requires Windows, Python 3 and Tk for the live window. It checks
the local firmware hash, the connected camera identity and the USER checksum.
It never mounts the camera's picture storage for transfer. Use a trusted PC.
The inherited diagnostic protocol exposes camera RAM without authentication.

On V3.0, select a single still, lower the flash, disable Bulb and manual focus,
then enable DISPLAY / PC LINK locally. Close the menu. Connect the camera.
Replace X: below with the drive assigned to the **camera**, never the reader.
These examples assume a PowerShell prompt in pc-client.

~~~powershell
python -B pc.py X:
python -B pc.py X: --gui
~~~

**PC LINK stays on after disconnect.** Wait for SAVED after changing it.
With two valid C720 settings files, V3.0 reloads this choice at shooting idle.
Fresh or older settings default to off. A failed save can leave the previous
choice on the card. Check the switch after restarting. To stop remote access,
turn it off locally and verify SAVED. Use only a trusted USB connection.

## Checking V3.0

Start with EXSGUI, an arrow and Back. Then try Olympus. Test Half press
and Release separately before requesting a photo. If a button times out,
leave the camera idle and inspect the log before any further shot.

Each session now writes monitor.jsonl as it runs. The client records
request submissions, changes in screen and shutter state and a status
sample roughly every five seconds while polling. This adds no camera
requests. The after_drain flag indicates that V3.0 checked the pending
action after collecting native events. On other paths the flag stays
false. Look for done matching last, result 0 and the expected screen
or shutter stage. The first event alone does not identify a failure.

## Navigation

Click **Olympus** to enter the Camera tab. Use the arrow buttons or keyboard,
OK or Enter, and Back or Escape. Each click requests one tap. The native
overlay is a 320 x 215 grayscale interpretation of the camera graphics plane.
Check the row label and the camera during testing. The normal live preview
is 128 x 84 in four shades. EXSGUI has its own panel.

| From | Keys | Destination |
| --- | --- | --- |
| Camera tab | Right, Right | Olympus ISO choices even with an EXSpark override |
| Camera tab | Down, Right, Down, Right | Picture tab, quality row, WB row, WB choices |
| Shooting | Olympus ISO | Direct ISO list when EXSpark ISO is OLYMPUS |
| ISO or WB list | Up or Down | Change the live Olympus setting |
| ISO or WB list | OK or Back | Parent row |
| Parent row | Back | Corresponding tab |
| Parent row or tab | OK | Exit to shooting |
| Any tab | Back | Exit to shooting |

All four arrow buttons and keyboard arrows are available on every supported
row. Olympus controls wrapping. With an ISO override, the Olympus picker
still edits the underlying stock value. The EXSpark override stays active.
Use Down on the ISO row to reach the next Camera row, then Up to return.
Check the overlay as well as the row number. V3.0 can report an EXSGUI exit
due to a mode or dial change, local input or a stock overlay conflict.

**Back leaves a list without undoing changes.** Scroll to the original value
before leaving. The quality list can change native settings. Leave EXSpark WB
on OLYMPUS for native WB edits. Card and Setup tab labels are reachable. Entry into those menus and
untracked nested dialogs is blocked. Remote format, reset and deletion
are unavailable. If the screen is unsupported, use local controls to exit. If a button
is refused, check the event log before trying again. Preview continues after
an ordinary refusal.

Use **EXSGUI** for the custom menu. Arrows navigate and OK selects on the
IMAGE rows through JPEG QUAL and FEATURES / RAW EXIF. Back closes it. PC LINK itself requires
a physical button.

**Half press** tries AF without firing. It reports locked or focus
unconfirmed. Press it again to release the held focus and try again.
This uses two consecutive IDs starting at the requested ID. **Release**
cancels the hold. **Take one** uses either held result, or starts AF
itself when there is no hold. A completed miss still permits one full
press at native readiness. The focus warning stays with the outcome.
A saved reply reports the record worker result. Check the card file on
the camera. A reset save code of zero alone proves nothing.

Flash head up, manual focus, Bulb, playback, local shutter input or a busy
capture can prevent a request. Preview pauses during a remote shot. Cable loss cancels
pending input and releases a remote hold. Wait for the
camera to finish writing before touching the card. Treat any timeout as an
unknown outcome. Check status and the camera before requesting another shot.
Close the client if a warning appears.

## Scripted checks

Use one client at a time. Running without switches prints status. The next
request ID must exceed last and fit in 24 bits. The camera remembers accepted
IDs during the current power cycle. Never replay a script after power loss
without checking the actual files. With ID 101 unused and the menu closed,
the following command requests one photograph.

~~~powershell
python -B pc.py X: --shutter shot --id 101
~~~

Use half and release with their own increasing IDs for a focus-only test.
The camera times a held request out after about 12 seconds of modeled ticks.
Status codes 1 to 5 mean focusing, locked, triggered, saving and saved.
Codes 6 to 8 mean focus failure, release or cancellation, and camera or
card error. A successful record-worker return is the basis for saved.
Hardware behavior and actual files still need checking.

For an automated menu check, start on Olympus ISO 200 with ISO STD at
OLYMPUS, H-ISO off and a mode that allows Auto. Run the example below.
It selects Auto and then restores ISO 200. It takes no picture.

~~~powershell
python -B pc.py X: --script iso-example.json
~~~

For a second no-shot check, start in P with the Olympus WB set to Auto,
EXSpark WB on OLYMPUS and both menus closed. The test expects the native
Auto pair 0,4. If the inactive preset differs it stops before changing WB.
The script selects preset 4, verifies it and restores Auto. A timeout or mismatch
stops the script without further edits. Check and restore WB on the camera
if interrupted.

~~~powershell
python -B pc.py X: --script wb-example.json
~~~

A step contains a key name, expected starting screen, expected ending screen
and optionally the expected settings word and expected native property
after the action. Use null to skip the settings check. Screen zero
means closed. EXSGUI encodes 1 + 256 times tab + 65536 times row, counting
from zero. Olympus ISO uses 2147483648 plus row 30 through 33 for Auto,
100, 200 or 400 and row 4 for the parent. For the same high bit, 128 and
129 mean Camera and Picture tabs, 11 and 12 are the Picture rows and
46 through 50 are WB choices. WB encodes property 13 plus 256 times
property 14. The preset number is the native code. Settings bytes from least to most
significant are ISO ID, EXT AUTO, MIN rank, MAX rank. Ranks 2 through 15
represent 80 through 1600 in menu order. A shutter step contains just half,
release or shot and the request ID. Scripts stop on mismatches and timeouts.
Each pc-* folder records inputs, responses, diagnostics and the last
available overlay. Event is the first idle event seen, an intervening local
key or the emitted native key. Age is in camera ticks, approximately three
million per second. Guard identifies cancellation or refusal. No physical frame rate or exposure accuracy is claimed.
