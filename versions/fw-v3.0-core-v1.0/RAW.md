# Core V1.0 RAW files

Use four preallocated root files named RAW0001.BIN through RAW0004.BIN. Preserve the current contents. On a local staging tree, `python -B tools/raw.py blank NEWFILE.BIN` creates a fresh file without replacement. Give a new file the intended RAW name only when the corresponding slot is missing. Each file must be 2,464,256 bytes with a contiguous FAT chain. The camera checks both FATs and the full markers or released payload before reuse.

From this package directory, use the matching extractor on a local copy. For example, run `python -B tools/raw.py extract C:\captures\RAW0001.BIN C:\captures\shot1` with a fresh output directory. It verifies the packaged Core and its EXR1 body CRC 3D4569EF, preserves the input and writes both fields, sample images and a preview. For DNG conversion use [RAWSpark V0.2.1 or later](https://github.com/FamousMaslina/RAWSpark/releases/latest). Earlier versions cannot read this Core.

EXB1 is a blank marker. EXF1 is released and may still contain an older payload. EXR1 is the completed header, committed only after payload verification. A damaged or partial slot needs preservation for inspection. The live badge identifies the next slot, not the last picture. On exhaustion photography continues in JPEG. Flush begins at NO and only explicit YES plus OK releases all completed slots.

The direct read-only source fields at 0x010AE800 and 0x011DD800 contain 602 and 601 rows of 2,048 bytes. Each row has 1,616 ten-bit values and 28 padding bytes. The field gap is excluded. No RAW payload, transfer pointer or slot authorization depends on the display cache.
