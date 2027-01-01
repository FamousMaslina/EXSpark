# EXSpark C-720UZ V2.1 with Core V1.5.1

For Olympus C-720 Ultra Zoom BOOT 1.000 / USER 1.030 only. Back up both cards first. Read the [installation guide](https://famousmaslina.github.io/EXSpark/install-olympus-c720uz.html) before proceeding. The updater starts without confirmation. The Olympus procedure warns of cleared shutter and flash counts and damage history. Physical recovery remains unverified.

## Update card

Copy only the DCOLYMP folder from update-8MB to the card root. It must contain only E0031030.bin. Never add an S file. With the camera off, USB disconnected and batteries removed, connect the correct Olympus AC adapter. Insert the update card and close the cover.

Hold OK before pressing POWER. Keep holding OK until the red card-access lamp is steady. Release OK and leave power connected through completion. A blinking lamp follows the steady programming phase. Wait for automatic shutdown before switching cards. The stock USER revision remains 1.030.

## Shooting card

Copy shooting-32MB/EXSPARK/CORE/CORE.BIN to EXSPARK/CORE/CORE.BIN. Preserve your existing settings and photos. For a fresh installation copy both files from optional-defaults to the shooting card root. Keep update folders off this card.

In still live view lower the flash and hold Flash for one second to open EXSGUI. Press Right once for Image. RAW EXIF starts on. Use RAWSpark V0.6.1 or later for tagged captures.

## Windows

Keep pc-client and update-8MB together on your PC. Use a trusted PC only. The diagnostic protocol exposes camera memory. See [the Windows guide](pc-client/README.md). If EXSGUI closes immediately when opened remotely, open it using the camera's Flash button.
