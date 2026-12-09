# Reproduce the V0.1 image

The payload is freestanding, big-endian SPARC32 code for the camera's SPARClite
CPU. The tested toolchain is **Gaisler BCC2 2.3.1, GCC 13.2.1 / Binutils 2.42,
Windows x64**, using `-mcpu=sparclite -msoft-float`. Its LEON startup and board
libraries are not used. Compiler/runtime redistributions are not bundled.

The publisher archive is:
<https://download.gaisler.com/anonftp/bcc2/bin/bcc-2.3.1-gcc-sparc-mingw64.zip>

Extract it to a toolchain directory. The `bin` folder must contain
`sparc-gaisler-elf-gcc.exe`, `objcopy.exe`, `objdump.exe`, `readelf.exe` and
`nm.exe`, with the same `sparc-gaisler-elf-` prefix on every executable.

Python 3.10+ is needed for host tools; no Python packages are needed for this
standalone build. The original host used CPython 3.13.17. Linux/other compiler
builds have not been validated by this repository.

## Build and compare

From the repository root, using the actual toolchain `bin` path:

```powershell
python -B tools/rebuild.py --toolchain C:\Toolchains\sparc-bcc-2.3.1-gcc\bin --out work/rebuild-001
```

Use a new output directory. This compiles the original copied sources, packages
a candidate using the included pinned Global image, and requires the complete
candidate to be byte-identical to the released image. It writes no camera or
card. A mismatch fails rather than silently replacing the release.

The lower-level equivalent is:

```powershell
python -B tools/build.py --toolchain C:\Toolchains\sparc-bcc-2.3.1-gcc\bin --out work/build-001
python -B src/candidate.py --build work/build-001 --out work/candidate-001
```

`src/build.py` is preserved unchanged from the successful development source.
`tools/build.py` supplies the chosen toolchain location without changing that
source. `src/candidate.py` differs only in its host support-library import path.
The `.c`, `.h`, `.S` and linker-script inputs are exact copies of the release's
source hashes.

The payload must be 4,652 bytes. The exact modified update must be 950,156 bytes
with SHA-256:

```text
b50ab05a49c8beab48726b5d76e915703b2faa181e2129c800c102dabc79c9b2
```

The released `build/build.json` is the recorded build profile with workstation
command paths removed; it is also used to prepare dump sessions. New local
build reports retain their actual compiler arguments and source hashes.

## What reproducing proves

A byte-identical rebuild establishes that these payload sources and packaging
logic reproduce the camera-tested file with the tested compiler. It does not
validate a changed patch or replace hardware testing.

The original EXS-Harness execution fixtures and full research workspace are not
required to build this release and are not bundled. The historical offline
validation summary is retained separately from this repository's integrity and
reproduction checks. New firmware changes need new validation and a new release;
do not overwrite the V0.1 binary or reuse its camera-test claims.

## Host protocol and allocation checks

The original 22 host cases are included with a standalone copy of their
synthetic FAT fixture builder. They need only Python's standard library:

```powershell
python -B tests/verify_host.py --out work/host-checks.json
```

These exercise valid and corrupted completion records, session mismatches,
partial counts, placeholders, FAT12/FAT16 ownership, cross-links, read-only
outputs and incorrect prepared logs. They do not model hardware execution.
