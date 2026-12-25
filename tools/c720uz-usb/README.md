# EXSpark USB Monitor for the Olympus C-720 Ultra Zoom

**Firmware V0.2 · Windows x64 · 64-bit Python 3.12 or later · standard library**

Use the camera normally while the computer samples its status. The receiver can show the RAW phase, EXSGUI state and physical Flash contacts. It can also save a rolling trace for development. It has no remote shutter, menu commands, file browser or live video.

> [!WARNING]
> Only connect a camera you own to a trusted computer. Firmware V0.2 allows a connected host to read camera RAM, including private pictures and settings. Do not share captures or put the tool in a cloud-synced folder. Use a SmartMedia reader to transfer photos.

## First connection

1. Check that the **C-720 Ultra Zoom** is running EXSpark V0.2 for BOOT 1.000 and USER 1.030. The embedded V0.2-RC1 label is correct. The stock 1.030 display by itself does not identify EXSpark.
2. Extract the complete tools ZIP to a writable folder on a fixed PC drive. Leave `monitor.py` and `camera_usb.py` together. Check `python --version`. No driver replacement or pip packages are needed.
3. Start the camera normally with reliable power. Connect its USB cable. Close any other program using the camera. Windows may show a removable drive with no readable medium. **Cancel any format or initialise prompt.**
4. Identify the drive letter Windows assigned to the **camera**, for example by checking Disk Management before and after connecting. If you cannot identify a letter, stop. Do not select the SmartMedia reader or another drive.
5. Open PowerShell in the extracted folder. Substitute that letter for `X:` in every command. Windows may require an administrator terminal for the storage pass-through handle.

```powershell
python -B monitor.py probe --volume X:
```

A successful probe reports `C720UZ`, `V0.2` and checksum `B80EFB9B`. It checks the Windows disk identity, Olympus inquiry, firmware marker and memory geometry. It does not read back the installed firmware image. The USB manager can answer before the Core menu has been opened.

## Watch a shot or button press

```powershell
python -B monitor.py status --volume X: --count 30
python -B monitor.py buttons --volume X: --count 100 --interval 0.1
```

- **status** shows RAW arming, phase, writer counters, the live workspace state, Core readiness and menu position. Open EXSGUI with a one-second hold of rear Flash with the head down, unless remapped. `core_ready` can be false before the first successful load. The tab and row indices start at zero. They are null while the menu is closed.
- **buttons** reports the rear button separately from the pop-up head. For example, `flash_button=down` with `flash_head=down` means the button was pressed with the flash closed. Use the actual camera controls. A short tap can fall between samples.
- Both commands print one JSON record per sample without saving RAM pages. The default is 30 samples spaced at least 0.25 seconds apart. `--count` accepts 1 through 1,000. Timings are approximate. INFO and the following page are separate reads.

Press **Ctrl+C** to stop. Wait for the process to exit and for camera card activity to finish before disconnecting. A return to live view can precede the end of a RAW write.

## Optional developer captures

```powershell
python -B monitor.py watch --volume X: --sweeps 2
python -B monitor.py dump --volume X:
```

| Mode | Output per sweep | Purpose |
| --- | --- | --- |
| watch | 1 MiB | Compare the live workspace between samples in a continuous reservation. One sweep by default, up to 24. |
| dump | 16 MiB | One sweep of all 2,048 SDRAM pages. |

Captures go into a new UTC-stamped folder under `private` beside the script. Keep at least 128 MiB of free space beyond the requested data. `trace.jsonl` records status, timing, SHA-256 values and coverage. Complete files end in `.bin`. Keep interrupted `.partial` files separate. A comparison requires two observations of the same page in the same live interval. A zero warning count cannot prove exclusive ownership or safe reuse.

A sweep is a sequence of reads. Data can change within a page or between pages. One early Diag1 sweep took 106.1 seconds. Elapsed time varies with the camera, host and polling. No speed or responsiveness guarantee applies.

## Troubleshooting

| Symptom | Action |
| --- | --- |
| Wrong camera, revision or INFO response | Check the selected letter and firmware. A card reader, stock firmware, V0.1 or another USER revision will fail the check. |
| Access denied | Close competing programs and use an elevated PowerShell window if Windows requires it. |
| Short transfer, timeout or disconnect | Stop, allow camera writes to finish, check power and cable, then probe again. Do not concatenate partial captures. |
| Windows offers to format a disk | Cancel. The camera retains its card and normal USB storage browsing is unavailable. |

The tool uses Windows storage pass-through with both handle access flags. Camera requests are limited to data-in inquiry, EXSpark identity and fixed-size diagnostic reads. The receiver temporarily suspends Windows media-change notifications on the identified device and releases that request on exit. It makes no permanent registry changes.

Earlier camera sessions demonstrated USB reads while navigating and shooting. The V0.2 client was checked against the firmware in EXS-Harness Full 3.6 with a simulated Windows transport. Physical USB verification of this packaged client is pending. Run `python -B -m unittest -v test_monitor` for offline checks without connecting a camera.
