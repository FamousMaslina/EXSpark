"""Build the unchanged V0.1 sources with an explicitly chosen Windows toolchain.

Copyright (C) 2026 FamousMaslina. GPL-2.0-only; see LICENSE-EXCEPTION.
"""
import argparse
import importlib.util
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--toolchain", type=Path, required=True, help="BCC2 bin directory")
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    toolchain = args.toolchain.resolve()
    for tool in ("gcc", "objcopy", "objdump", "readelf", "nm"):
        path = toolchain / f"sparc-gaisler-elf-{tool}.exe"
        if not path.is_file():
            parser.error(f"Missing tested Windows compiler tool: {path}")
    spec = importlib.util.spec_from_file_location("exspark_original_build", ROOT / "src/build.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    module.BIN = toolchain
    module.build(args.out.resolve())


if __name__ == "__main__":
    main()
