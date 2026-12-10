# Changelog

## V0.1.1 - 10 December 2026

- Add the C-2 loader firmware, matching launcher JPEG and SmartMedia Core V0.1.1.
- The loader firmware was developed for Core V0.1 and supports the ABI-compatible V0.1.1 core.
- Camera test: the panel is stable and opens automatically; UP hides it, but reopening requires holding UP.
- Preserve the stock updater path; DPOF print-order saving remains disabled.
- Keep the V0.1 dumper and its camera evidence as a separate historical release.

## V0.1 - 9 December 2026

- First working C-2 SR973 Global v973u-75 RAM + NOR preservation firmware.
- One marked JPEG triggers a live 512 KiB RAM dump and 96 KiB NOR preservation.
- Preallocated FAT12/16 files, checked allocations, per-sector readback and CRC32s.
- A unique prepared session and completion record distinguish success from placeholders.
- Once-per-power-cycle attempt, deferred until the selected JPEG closes.
- DPOF print-order saving disabled; stock updater and shared driver bytes retained.
- Successful dump and ordinary photography reported by the project owner.
- Standalone source/build/usage repository; exact camera-tested image retained.

Full 8 MiB RAM dumping and the later card-loaded EXSpark core are outside the V0.1 dumper.
