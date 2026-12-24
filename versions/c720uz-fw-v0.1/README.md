# EXSpark for Olympus CAMEDIA C-720 Ultra Zoom

**Firmware V0.1 · 10-bit RAW · No separate Core**

[Release downloads](https://github.com/FamousMaslina/EXSpark/releases/tag/c720uz-fw-v0.1) · [Compatibility, USB privacy and installation](RELEASE-NOTES.md) · [RAWSpark V0.3](https://github.com/FamousMaslina/RAWSpark/releases/tag/V0.3-b0015)

Open the leaf picture in full playback to arm the next exposure. Look for **RAW ARMED** before shooting. The C-720UZ uses its own ST20 application code. It has an independent release sequence and requires the exact BOOT 1.000 / USER 1.030 baseline. The C-2 firmware, Core, menu system and card layout do not apply.

## RAW file

| Field | Value |
| --- | --- |
| File size | 6,048,000 bytes, no header or paired JPEG |
| Geometry | 2,016 × 1,500, 4,032 bytes per row |
| Sample words | Little-endian unsigned 16-bit. Shift right by six to recover the ten stored bits. |
| Suggested DNG crop | 1,984 × 1,488 at (16, 6), provisional |
| CFA | Provisional RGGB, full native plane retained |

The ordinary shutter worker reserves two consecutive Bayer slots. The driver uses its wider acquisition format. Before saving, EXSpark checks the job, selector, format, dimensions, driver programming, return status and replacement of three probes per row. It checks those samples again at the writer. These checks cover sampled positions. One damaged or incomplete file can still pass a structural test.

Three camera files contained 1,015, 1,013 and 1,008 distinct codes. Each RAW round-tripped across all 3,024,000 samples through DNG. The stored codes alone do not measure sensor noise, dynamic range or ADC accuracy. The camera returned to live view during a monitored save while the writer still held both Bayer slots.

## Firmware and checks

The [assembly](source/) includes the RAW worker hooks, playback badge, live memory reservation and diagnostic USB task. USB exposes RAM to a physically connected PC. Keep the camera disconnected from untrusted computers. The camera retains the card. Live allocation reduces two stock buffer groups to two entries each. A conflicting direct lookup relinquishes the reservation before returning the address.

[Release metadata](release.json) · [Decoded USER patch map](patch-map.json) · [Exact build script](source/rebuild.py)

The 28 spans change 3,699 decoded bytes. BOOT, the stock updater, the reserved diagnostic sector, USER data and the three trailing storage sectors are unchanged. The update contains only the two USER sections. The exact stock input is the reconstructed E0031030 with SHA-256 `e125e9d5d10f7fec39396c882787eb18630bf51b3e65dde72bbe645b60f58f3d`. Full 3.6 replay compared all 27 USER blocks during update and restoration and checked 57 calibration fields through modeled settings saves and cold reload. Hardware rollback remains unverified.

### Reproduce locally

From this directory, with Python 3.10+ and both downloaded files on your PC, run

```sh
python -B source/rebuild.py E0031030.bin --trigger P1010010.JPG
```

The script accepts the exact release or stock update. For a release input it reconstructs the stock sections in memory using the patch map. It verifies the original hash, assembles the extension and branches, recomputes the sum and checks the packed output. Use `--out rebuilt.bin` for a new local copy. No device connection or extra dependencies are needed.

The expected V0.1 SHA-256 is `04d88f6096ce467b61d89e25786917f1384f3453a09a80343e401bd9fb6f4a87`. There is no Core file or Core digest. The installed camera hash has not been read back. The checked-in assembler uses the ST20-C1 names and signed operand convention from [EXS-Harness](https://github.com/FamousMaslina/EXS-Harness).
