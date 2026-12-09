# V0.1 evidence and limits

## Exact image

- Modified update: 950,156 bytes,
  `b50ab05a49c8beab48726b5d76e915703b2faa181e2129c800c102dabc79c9b2`.
- Original Global update:
  `9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8`.
- Payload: 4,652 bytes in the original DPOF formatter body.
- Six native payload source/linker files and original build logic are copied
  byte-for-byte; the standalone host adapters do not alter the flash image.

## Original offline results

The original final package recorded 32 native integration cases and 22 host
protocol/filesystem cases, initial/step/mode-transition playback paths,
malformed and missing markers, repeated viewing, allocation/write/readback
failures, updater checks and byte-identical repeated builds. It also checked
the preserved updater, file-driver and runtime ranges against stock.

The original summary is retained as
[`offline-validation-original.json`](../evidence/offline-validation-original.json).
Its referenced full traces belong to the historical research workspace and
are not all bundled here. Its pre-hardware wording is historical; the later
camera observations below are separate evidence.

Native fixtures substituted raw filesystem and NAND services and did not model
complete boot, ASIC/JPEG processing, interrupts, cache or power-loss behavior.
The frozen Standard V1.3 and Full V3.3 harness folders were not modified to
prepare this standalone release.

## Camera observations, 9 December 2026

The project owner reported successful installation and triggered execution on
the owned Olympus C-2 SR973 Global camera. The actual returned files were
independently accepted by the packaged PC completion verifier: matching
session, final phase, counts and source/readback/file CRC32s. This establishes
successful software completion of that capture.

The captured boot window contained coherent SPARC startup code with embedded
`v973u-70`. Settings identified Global application `v973u-75`; both calibration
and settings passed their stock first-1-KiB checksums, and their loaded records
matched the corresponding captured RAM copies. The marker area was erased.
Private returned RAM, calibration/settings binaries and unit-identifying
verification records are not bundled in this release.

The owner additionally confirmed normal photography with V0.1 installed and
no additional trigger or dump files on the card. This is a user-reported
hardware observation, not an exhaustive camera regression test.

## Remaining limits

- Quick View triggering is not established by the mode-transition fixture.
- Stock restoration and forced boot recovery have not been demonstrated on
  the owned camera; preserved updater bytes are not a recovery guarantee.
- The 512 KiB RAM slice is live and includes the dumper's working memory.
- The 96 KiB NOR preservation file omits application NOR and is not a full backup.
- CPU-visible data does not establish every physical address-decode/cache property.
- DPOF print-order saving is disabled.
- Inherited firmware error logging/NAND recovery can cause persistent writes.

## Standalone repository checks

`python -B tools/verify_release.py` checks the repository manifest, pinned stock
and modified update identities, exact patch spans and preserved ranges, payload
bytes, recorded build-source hashes and the marked JPEG's insertion.

`python -B tools/rebuild.py ...` additionally compiles and packages the copied
sources and requires byte-for-byte equality with the camera-tested release.
The preparation result is recorded in [`reproduction.json`](../evidence/reproduction.json).
The original 22 host protocol/FAT cases can also be rerun independently using
`tests/verify_host.py`; their standalone result is retained in
[`standalone-host.json`](../evidence/standalone-host.json).
