# Rebuild the C-720UZ V3.0 USER update

Use CPython 3.13 on Windows with ziglang 0.15.2 and llvmlite 0.46.0.
From this directory run `python -B rebuild.py path/to/E0031030.bin` with the V3.0 download or the matching stock USER update. The tool reconstructs the stock USER input in memory, checks its hash, compiles the runtime and assembles the extension. It verifies the complete output against the released SHA-256. Use `--out rebuilt.bin` to save a new copy. No camera is required.

Run `python -B build_core.py` from this directory in the complete repository to rebuild Core V1.6 in memory from the V1.5 card and compare it with the packaged Core.

The interpreter lives in vm.h. The camera adapter uses scripts.h, script_hal.h and services.h. Run the compiler one directory above with Python 3 and the standard library. See [the language and bytecode guide](../EXSLUA3.md).
