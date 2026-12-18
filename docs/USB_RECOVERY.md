# Potential USB recovery mode on the Olympus C-2

**19 December 2026 · Static analysis · Camera testing planned soon**

The Olympus C-2 boot code contains a USB service path that could restore the
camera after some interrupted firmware updates. It lives in the first 64 KiB
of NOR flash, separate from the main camera software. The code can receive a
firmware file, check it and call its own flash writer.

> [!WARNING]
> **USB recovery is untested on hardware.** A failed update can still leave
> the camera unusable. Never interrupt an update to try to enter recovery.
> There is no verified recovery procedure or compatible PC utility yet.

## What happens after a failed update?

At startup, the C-2 checks the first two words of the application, a completion
word near the end of the application area and a hardware input. If any check
fails, the boot code takes a service path. A separate event from the camera's
controller is still required before the USB service starts.

| What the boot code finds | What the code can do |
| --- | --- |
| The application starts with unexpected data, or its completion word is still erased | Enter the service path before launching the application |
| The opening words look right, the completion word is partly or fully written, and the hardware check passes | Launch the application even if other parts are damaged |
| The application starts and later freezes | No automatic return to USB recovery has been identified |

This explains why the timing of an interruption matters. The startup check
doesn't verify the entire application. Entering the service path also doesn't
automatically reinstall firmware from SmartMedia.

## How the USB device might appear

The [captured boot code](NOR_FINDINGS.md) contains a different USB identity
from the one used for normal photo transfers. The following values come from
firmware descriptors. They have yet to be confirmed in a recovery session.

| USB identity | Normal C-2 application | Boot service |
| --- | --- | --- |
| Vendor and product IDs | `07B4:0105` | `0474:0001` |
| Interface | Mass storage | Vendor-specific |
| Expected use | Accessing photos on SmartMedia | Receiving a firmware file from a host |

The boot product string is **`SANYO DSC (for BOOT)`**. A computer could
recognize this device without showing a removable drive. Seeing the name
would be useful evidence of USB startup, but would leave firmware transfer
and restoration unproven.

## What still needs testing

The first question is whether a real C-2 can enter the service path and
present the expected USB identity. Further work needs to establish which
host software can communicate with it and whether a restored camera boots
normally with its original calibration and settings intact.

Normal rollback to Olympus firmware worked on a C-2 with an earlier EXSpark
release. That test used the working camera updater. USB recovery would matter
when the camera can no longer reach that updater.

[Back to EXSpark installation and warnings](../README.md#get-started)
