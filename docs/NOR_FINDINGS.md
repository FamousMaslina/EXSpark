# Early NOR capture research

## What the first 96 KiB NOR capture revealed

The first returned capture, collected on **9 December 2026**, contained coherent
boot code and camera-specific calibration/settings records:

| CPU source addresses, inclusive | Size | Observed contents |
| --- | ---: | --- |
| `0x00000..0x0FFFF` | 64 KiB | SPARC boot/startup code with embedded version `v973u-70`; startup includes a conditional handoff to the application at `0x10000` |
| `0xF8000..0xF9FFF` | 8 KiB | Factory calibration: white balance, gain, shutter/color fields and sensor correction tables |
| `0xFA000..0xFBFFF` | 8 KiB | Persistent settings and identity: `OLYMPUS DIGITAL CAMERA`, `SR973`, `C-2(E)`, revision `1.00`, application version `v973u-75` |
| `0xFC000..0xFFFFF` | 16 KiB | Entirely erased bytes (`FF`) in the update-marker area |

The different boot/application version strings support a separately retained
older boot component alongside the newer application. Static boot analysis is
useful recovery research, but a working forced-recovery procedure has not been
demonstrated. The erased marker area is consistent with the stock startup's
marker-erasure path; the capture does not establish when erasure occurred.

Examples decoded from this camera's calibration record:

| Firmware field | Raw saved values |
| --- | --- |
| White balance (`WB`) | 307, 128, 292 |
| Gain calibration (`AGC`) | 294, 446, 578 |
| `PAGC` | 6, 18, 18, 11 |
| Color calibration (`COLOR`) | 93, 1, 212, 101 |
| Shutter calibration (`SHUTTER`) | `0x097109EF` |

These are observations from one camera, not universal calibration defaults.
The AGC-to-ISO mapping remains unresolved, and the shutter calibration word is
not a decoded exposure time. The correction tables contained 512 populated
`CCDDEFECT` slots, 23 of 200 `CCDBLACK` slots and 54 of 200 `CCDBRIGHT` slots.
Here populated means the coordinate pair differs from `(FFFF, FFFF)`; those
counts alone do not establish the number of physically defective pixels.

Both stored factory checksums matched independent recomputation: calibration
`0x001DFB64` and settings `0x01154DAC`. Their coverage is sector offsets
`0x004..0x3FF`, within the first 1 KiB of each sector, rather than the complete
8 KiB records. Separately, the dumper's source/readback CRC checks covered all
98,304 preserved bytes. The entire startup-copied calibration record (3,784
bytes) and settings record (496 bytes) also matched their captured RAM copies
byte for byte.

These findings support a coherent capture of the CPU-visible regions. They do
not establish a full physical NOR decode, a complete firmware backup or a
restoration guarantee. Unit serial numbers and raw RAM/calibration dumps are
omitted from this public repository.
