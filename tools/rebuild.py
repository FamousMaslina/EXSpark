"""Compile/package V0.1 in a fresh directory and require exact released bytes.

Copyright (C) 2026 FamousMaslina. GPL-2.0-only; see LICENSE-EXCEPTION.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--toolchain", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=False)
    payload, candidate = out / "payload", out / "candidate"
    commands = [
        [sys.executable, "-B", str(ROOT / "tools/build.py"), "--toolchain",
         str(args.toolchain.resolve()), "--out", str(payload)],
        [sys.executable, "-B", str(ROOT / "src/candidate.py"),
         "--build", str(payload), "--out", str(candidate)],
    ]
    for argv in commands:
        subprocess.run(argv, cwd=ROOT, check=True)
    actual = (candidate / "candidate.bin").read_bytes()
    released = (ROOT / "release/Firmware/firmware.bin").read_bytes()
    if actual != released:
        raise SystemExit("FAIL: rebuilt firmware differs from the camera-tested V0.1 image")
    result = {"status": "passed", "bytes": len(actual),
              "firmware_sha256": sha256(actual).hexdigest(),
              "byte_identical_to_release": True,
              "payload_bytes": (payload / "payload.bin").stat().st_size,
              "scope": "source/toolchain reproduction, not a new hardware test"}
    (out / "reproduction.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
