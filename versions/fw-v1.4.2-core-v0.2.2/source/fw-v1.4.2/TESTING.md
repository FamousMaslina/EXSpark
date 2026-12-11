# V1.4.2 / unchanged V0.2.1 camera retest

Firmware SHA-256: `0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070`.
Core SHA-256: `3f7cf662e6a09bd89bd4c80ac751a7ed3d717b4844ad5c2b79d4d5eff32a7bcd`.

The latest camera failure listed HELLO.LUA and then ignored all buttons.
This candidate changes firmware input completion; it keeps the exact same Core.
Keep HELLO.LUA present for the first comparison. Offline tests have passed;
the camera outcome is pending.

1. Install **Firmware V1.4.2** by the original Olympus updater, remove its update
   file after success, and power cycle. The startup label remains CORE V0.2.1.
2. View the trigger. Confirm the black message and UP hide/reopen behavior.
3. Press OK/MENU. Once HELLO.LUA appears, press OK/MENU again and confirm its
   checkmark changes. Press RIGHT to FEATURES, LEFT to SCRIPTS, and DISPLAY
   once to close. Confirm normal playback and OSD resume without image overlap.
4. Reopen with UP then OK/MENU. Test EXIT plus OK/MENU and DISPLAY during
   initial scanning. Keep navigating and reopening beyond **two minutes**.
5. After that works, power off and try an empty SCRIPTS directory. Confirm
   empty-list text, category changes and DISPLAY. Then test at least nine
   disposable short-name files for UP/DOWN scrolling and independent toggles.
   FEATURES lists regular files beside CORE.BIN, excluding CORE.BIN itself.
   These files are only listed; none execute.
6. Check ordinary picture navigation, return to the trigger, and Quick View
   after ordinary playback works. Keep returned evidence outside frozen folders.

If the failure persists, record the last visible text, which key was last
pressed, whether any GUI key or DISPLAY ever worked, whether the photo covered
the GUI, and the time to power-off. A repeated 90-second cutoff alone does not
identify a watchdog. The provided stock image restores stock firmware through
the original update path when that path is reachable; forced recovery is unproven.
