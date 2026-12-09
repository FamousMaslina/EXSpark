"""Read-only integrity, patch-boundary and source checks for the V0.1 release.

Copyright (C) 2026 FamousMaslina. GPL-2.0-only; see LICENSE-EXCEPTION.
"""
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "support"))
sys.path.insert(0, str(ROOT / "src"))
from c2re.firmware import load_firmware, read_update
from trigger import insert

EXPECTED = "b50ab05a49c8beab48726b5d76e915703b2faa181e2129c800c102dabc79c9b2"


def require(value, message):
    if not value:
        raise ValueError(message)


def main():
    manifest = json.loads((ROOT / "MANIFEST.json").read_bytes())
    for name, info in manifest["files"].items():
        path = (ROOT / name).resolve()
        require(path.is_relative_to(ROOT), f"Manifest path escapes repository: {name}")
        data = path.read_bytes()
        require(len(data) == info["bytes"] and sha256(data).hexdigest() == info["sha256"],
                f"Manifest mismatch: {name}")
    stock = load_firmware("global")
    package, payload, model, version, revision, _ = read_update(ROOT / "release/Firmware/firmware.bin")
    require(sha256(package).hexdigest() == EXPECTED, "Wrong modified firmware identity")
    require((model, version, revision) == ("SR973", "v973u-75", 75), "Wrong target/header version")
    require(len(payload) == len(stock.payload), "Update payload length changed")
    normalize = lambda h: re.sub(rb"SUM=\d+", b"SUM=", h).rstrip(b" ")
    require(normalize(package[:96]) == normalize(stock.package[:96]), "Header changed outside SUM")
    patch_map = json.loads((ROOT / "release/patch-map.json").read_bytes())
    expected = bytearray(stock.payload)
    spans = []
    for patch in patch_map["patches"]:
        address, size = int(patch["address"], 16), patch["bytes"]
        offset = stock.offset(address, size)
        require(all(address + size <= lo or address >= hi for lo, hi in spans), "Overlapping patches")
        spans.append((address, address + size))
        require(sha256(stock.payload[offset:offset + size]).hexdigest() == patch["original_sha256"],
                f"Original patch span mismatch: {address:#x}")
        require(sha256(payload[offset:offset + size]).hexdigest() == patch["patched_sha256"],
                f"Modified patch span mismatch: {address:#x}")
        expected[offset:offset + size] = payload[offset:offset + size]
    require(bytes(expected) == payload, "Bytes differ outside recorded patch spans")
    for region in patch_map["protected_ranges_unchanged"]:
        address = int(region["start"], 16)
        size = int(region["end_exclusive"], 16) - address
        offset = stock.offset(address, size)
        require(payload[offset:offset + size] == stock.read(address, size),
                f"Protected range differs: {region['name']}")
    profile = json.loads((ROOT / "release/build/build.json").read_bytes())
    for name, digest in profile["sources"].items():
        require(sha256((ROOT / "src" / name).read_bytes()).hexdigest() == digest,
                f"Original payload build source differs: {name}")
    blob = (ROOT / "release/build/payload.bin").read_bytes()
    require(len(blob) == 4652 and payload[stock.offset(0x86d94, len(blob)):stock.offset(0x86d94, len(blob)) + len(blob)] == blob,
            "Payload artifact differs from firmware")
    marked, offset = insert((ROOT / "samples/P7100009.JPG").read_bytes())
    require(marked == (ROOT / "release/trigger/P7100009.JPG").read_bytes(), "Marked JPEG differs")
    print(json.dumps({"status": "passed", "manifest_files": len(manifest["files"]),
                      "firmware_sha256": EXPECTED, "patch_spans": len(spans),
                      "payload_bytes": len(blob), "trigger_insert_offset": offset,
                      "scope": "read-only release integrity; no camera/device access"}, indent=2))


if __name__ == "__main__":
    main()
