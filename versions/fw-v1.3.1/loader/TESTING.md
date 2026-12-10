# V1.1 camera test

Install the **new firmware bridge** using the same original Olympus update
procedure used for the previous loader. Keep **Core v0.1.1**; its file is included
unchanged. This build has offline results only, with physical UP delivery still
to be tested. Use the owned C-2 / SR973 with exact Global v973u-75 and the healthy
camera-formatted SmartMedia card used for the preceding tests.

| Card destination | Package source |
| --- | --- |
| `Firmware/firmware.bin` during installation | `Firmware/firmware.bin` |
| `EXSPARK/CORE/CORE.BIN` | `card/EXSPARK/CORE/CORE.BIN` — exact v0.1.1 |
| Existing photo directory, e.g. `DCIM/100OLYMP/P7100009.JPG` | `trigger/P7100009.JPG` — existing launcher |

1. Verify the extracted package using `python -B tools/verify_release.py --release .`.
   Preserve existing card photos. Install the supplied firmware with stable power
   through the established stock update procedure. When finished, power off
   normally and remove the update file from the card before ordinary testing.
2. Keep the existing v0.1.1 core and launcher, or copy the identical included
   files to the paths above. Start in **direct playback, cover closed**. View the
   launcher and let the JPEG finish. The stable `CORE V0.1.1` panel should open.
3. Tap and release UP: the panel should hide and stay hidden. Tap and release
   again: it should show and **stay visible after release**. Repeat several times.
4. From visible, hold UP for a few seconds: it should hide once and stay hidden
   throughout the hold and release. Repeat from hidden: it should show once and
   stay visible throughout the hold and release. Check that stock zoom does not
   start in this supported playback context.
5. Move to a clean image and back to the launcher. Check normal image display,
   navigation, automatic reopening, stock-menu return and normal power-off.
   Repeat the tap/hold sequence in **quick view** as a separate observation.
   Camera shooting mode is outside the current panel activation context.
6. If desired, repeat the earlier missing-file control: power off, temporarily
   remove/rename CORE.BIN, restart and view the launcher. Playback and stock UP
   should remain available. Restore the core and restart for subsequent tests.

Record direct playback and quick-view results separately, especially visibility
after **release**, behavior while holding, navigation and power-off. There is no
automatic diagnostic file. Keep new returned data under the loader's
`camera-returns/`, outside every frozen tree.

The original stock updater and dependencies are byte-identical; candidate
acceptance and exact-stock restoration passed offline with native code and
modeled NOR. For restoration through a reachable updater, use the included
`stock-original-v973u-75.bin` as `Firmware/firmware.bin` with the established
Olympus procedure. This is not a forced recovery mechanism. No physical V1.1
update, boot or restoration result is claimed yet. DPOF saving stays disabled.
