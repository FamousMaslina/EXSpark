# Reproducing V2.0 and Core V1.4

Keep the repository layout. The build reuses the C-2 V1.3 card program and font. Use 64-bit CPython 3.13 on Windows with ziglang 0.15.2 and llvmlite 0.46.0. From this directory, supply the downloaded E0031030.bin or the exact original USER file identified in [the patch map](../patch-map.json).

```powershell
python -B check_core.py
python -B rebuild.py E0031030.bin
```

The checks run on the PC. The second command validates the base image, assembles the extension and checks all 51 spans and the final USER file hash. It writes no image unless given a new output path with `--out`.

## What the RAM figures mean

The 16 MiB SDRAM contains two separate areas relevant to EXSpark.

| Area | Address range, inclusive | Lifetime and use |
| --- | --- | --- |
| Fixed USER state | `0xC01222A8–0xC01247FF` | 9,560 bytes reserved at startup. Holds capture state, controls, card I/O, display and focus data, and the menu cache. The layout ends with 20 bytes of padding before the Olympus FAT area. |
| Live shooting workspace | `0xC0900000–0xC09FFFFF` | 1 MiB. V2.0 does not write to this area. The reservation yields to Olympus and is released for review and playback. |

The 1,344-byte menu cache is inside the first area. Only the selected C-720UZ layout is loaded from the 60,280-byte shared Core file. The V2.0 layout takes 122 bytes for the header, 96 for six tabs and 1,116 for 31 rows. That leaves 10 bytes inside the cache. The firmware also provides the three extra MF rows directly in `runtime.c`. The always-resident menu and focus state cannot rely on the temporary workspace.
