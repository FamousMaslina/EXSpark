"""Exact stock identities and checked address conversion, independent of cwd."""
from dataclasses import dataclass
from hashlib import sha256
from pathlib import Path
import os
import re

ROOT = Path(os.environ.get("EXS_WORKSPACE", Path(__file__).resolve().parents[2])).resolve()
HEADER_SIZE = 0x60
LOAD_BASE = 0x10000
VERSIONS = {"japan": "v973-75", "global": "v973u-75"}
HEADER = re.compile(rb"LENGTH=(\d+) +([A-Z0-9]+) +VER=([^ ]+) +DVR=(\d+) +SUM=(\d+)\r\n *")


def read_update(path):
    image = path.read_bytes()
    match = HEADER.fullmatch(image[:HEADER_SIZE])
    if match is None:
        raise ValueError(f"Unrecognized update header: {path}")
    length, model, version, revision, checksum = match.groups()
    payload = image[HEADER_SIZE:]
    if len(payload) != int(length) or sum(payload) != int(checksum):
        raise ValueError(f"Payload length/checksum mismatch: {path}")
    return image, payload, model.decode(), version.decode(), int(revision), int(checksum)

PACKAGE_HASHES = {
    "global": "9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8",
    "japan": "cbd87f969cdf70ce70698ca91bca5bb325648af31512463e7bf5f1d349c78394",
}


@dataclass(frozen=True)
class Firmware:
    region: str
    path: Path
    package: bytes
    payload: bytes

    def offset(self, va, size=1, *, package=False):
        offset = va - LOAD_BASE
        if size <= 0 or offset < 0 or offset + size > len(self.payload):
            raise ValueError(f"Range {va:#x}+{size:#x} is outside the update payload")
        return offset + (HEADER_SIZE if package else 0)

    def read(self, va, size):
        offset = self.offset(va, size)
        return self.payload[offset:offset + size]

    def identity(self):
        return {"region": self.region, "version": VERSIONS[self.region],
                "path": str(self.path.relative_to(ROOT)),
                "package_sha256": sha256(self.package).hexdigest(),
                "payload_sha256": sha256(self.payload).hexdigest(),
                "package_bytes": len(self.package), "header_bytes": HEADER_SIZE,
                "load_base": hex(LOAD_BASE), "payload_bytes": len(self.payload),
                "end_exclusive": hex(LOAD_BASE + len(self.payload))}


def load_firmware(region):
    if region not in VERSIONS:
        raise ValueError(f"Unknown stock region: {region!r}")
    path = ROOT / "fw/OLYMPUS_C-2/C-2" / f"Firmware {VERSIONS[region]}" / "Firmware.bin"
    image, payload, model, version, _, _ = read_update(path)
    if (sha256(image).hexdigest() != PACKAGE_HASHES[region]
            or model != "SR973" or version != VERSIONS[region]):
        raise ValueError(f"Stock identity mismatch for {region}: {path}")
    return Firmware(region, path, image, payload)
