# EXSpark RAW 1 · Extracting the fields

Work on a local copy. Preserve each original RAW0001.BIN through RAW0004.BIN and the corresponding JPEG. From the extracted package directory with Python 3, give the tool an input file and a new output directory.

```powershell
python -B tools/raw.py extract ..\shot-01\RAW0001.BIN ..\shot-01\decoded
if ($LASTEXITCODE) { throw 'Keep the original file for review' }
```

Open **preview-A-first.png** for a quick look. This grayscale preview alternates A then B rows, ending with A. It displays the high eight bits without color conversion. A-first is a working hypothesis. The independent ten-bit PGM planes A.pgm and B.pgm retain values 0–1023. A.bin and B.bin keep the original row padding. The output also preserves the complete input and records hashes, extrema, exposure words and the two earlier Diag5 sample positions in info.json.

After archiving and verifying a successful return, create a new empty slot on the PC with a new slot ID. This command refuses an existing path.

```powershell
python -B tools/raw.py blank ..\RAW0001.BIN
if ($LASTEXITCODE) { throw 'Choose an unused path' }
```

Use the file name of the selected slot in either command. Use the original matching Core package when decoding files from a previous build. The extractor checks the paired body CRC and preserves a numbered input name.

## Flushed slots

After a confirmed flush, a valid EXR1 header becomes EXF1 with an updated header CRC. The prior slot ID, layout and payload checksum remain. The capture writer verifies that checksum before reusing the file. The extractor only accepts completed EXR1 captures. Flush cannot reset an incomplete write or correct fragmentation. Preserve the affected file for review after any failure.

## Format

The preallocated root file is 4,813 sectors of 512 bytes. Each fresh sector begins with four big-endian words, ASCII EXB1, zero-based sector index, nonzero slot ID and its bitwise complement. The other 496 bytes are zero. The same ID occurs in all sectors. Reusing the distributed blank repeats its ID. Use the complete file SHA-256 to distinguish captures.

The first sector changes to EXR1 only after payload verification. It contains 128 big-endian 32-bit words. CRCs use the standard CRC-32 returned by Python zlib.crc32.

| Words | Meaning |
|---|---|
| 0–3 | EXR1, slot ID, payload bytes 2,463,744, payload CRC |
| 4–7 | A base 0x010AE800, 602 rows, B base 0x011DD800, 601 rows |
| 8–11 | Stride 2,048, scanner width 1,616, ten bits per sample, hook 0x9365C |
| 12–15 | Original shutter, aperture and mode words, paired Core body CRC |
| 16–126 | Zero |
| 127 | CRC of the preceding 508 header bytes |

Sector 1 starts A. Sector 2,409 starts B. The 8,192-byte gap in SDRAM is absent. Each row begins with 2,020 bytes of MSB-first samples and ends with 28 unclassified bytes. Sensor processing may already have applied black and defect correction. The sampled colors support A even/odd yellow/cyan and B green/magenta. Exact crop, physical field order and the full sensor extent remain open. No DNG tags or invented edge pixels are added.

A valid CRC establishes agreement with the captured bytes. It does not establish that the camera acquired a fresh, complete optical frame or paired the file with a particular JPEG. Review the photograph and field structure together.
