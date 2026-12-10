# Exspark loader V1

First experimental native-core loader for the owned Olympus C-2 / SR973,
exact Global `v973u-75`. This is a separate successor to the frozen dumpers and
the public `exspark/` V0.1 dumper. Camera execution of this loader is pending.

The **entire panel, its text/font, version, visibility and UP press latch are in
SmartMedia `EXSPARK/CORE/CORE.BIN`**. The firmware contains loading, validation
and playback callbacks. Changing the core and restarting requires no reflash
while the core remains within ABI 1 and the documented size limits.

The marked JPEG requests activation. The JPEG parser and close return first;
loading waits for the foreground playback idle callback, closed file state,
empty write queue and the stock image-operation completion word. File discovery
has a 256-sector read budget; subsequent ticks read at most one payload sector.
The core initializes, draws the panel and returns. Each UP gesture toggles it
once; repeated press messages are ignored until the stock gesture-end event.
Viewing the marker again reopens the existing core. Other navigation hides the
panel and continues to the original dispatcher. Supported context is ordinary
single-image playback, state 1, without live capture/index/USB activity.

Files and first camera test: [TESTING.md](TESTING.md).
Address evidence, ABI, limits and validation: [ENGINEERING.md](ENGINEERING.md).
Use only a packaged release under `releases/` for the camera.

The bridge fits entirely in the previously audited DPOF formatter space. Twelve
four-byte CALL hooks and two DPOF failure stubs are the other application
changes. The header changes only SUM. DPOF saving remains disabled; the stock
DPOF reader, original updater and its services/copy records remain unchanged.
The patch map hashes every declared span, and the independent audit compares
every application byte outside those spans with stock. Native offline checks
cover updater acceptance and modeled stock restoration. Physical flashing,
boot recovery, cache publication, input delivery and panel scanout are separate
camera observations; no forced recovery is established.

The chunked 512 KiB dumper and its returned 8 MiB capture are frozen unchanged
in `c2-sdram8m-chunked-update/`, with a verified complete snapshot in
`third fw-exspark revision/` and an archive/handoff at the workspace root.
`preserve.py` verifies all 506 source files and every snapshot/ZIP byte.
Earlier frozen firmware trees and both EXS-Harness releases are preserved too.

Native C only. Exposure controls, custom exposure OSD, RAW, Lua, bracketing and
persistent card preferences remain research targets.
