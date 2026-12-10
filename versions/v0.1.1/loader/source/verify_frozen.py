"""Read-only verification of both frozen firmware trees, tests and archives."""
from hashlib import sha256
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
HANDOFF_SHA256="4e0794cfccfcbb101f25411e7098272b3009bcee0200e8e80aff1f2e7c9bab70"


def inventory(folder,exclude=()):
    return {p.relative_to(folder).as_posix():{"bytes":p.stat().st_size,"sha256":sha256(p.read_bytes()).hexdigest()}
            for p in sorted(folder.rglob("*")) if p.is_file() and p.relative_to(folder).as_posix() not in exclude}


def verify():
    handoff=ROOT/"first-fw-freeze.handoff.json"
    if sha256(handoff.read_bytes()).hexdigest()!=HANDOFF_SHA256:
        raise ValueError("Frozen handoff hash changed")
    baseline=json.loads(handoff.read_text())
    if inventory(ROOT/baseline["original_directory"])!=baseline["original_files"]:
        raise ValueError("Original c2-dump-update tree changed")
    for name,pin in baseline["snapshots"].items():
        folder=ROOT/name;manifest=folder/"MANIFEST.json"
        if sha256(manifest.read_bytes()).hexdigest()!=pin["manifest_sha256"]:
            raise ValueError(f"Frozen manifest changed: {name}")
        if inventory(folder,("MANIFEST.json",))!=json.loads(manifest.read_text())["files"]:
            raise ValueError(f"Frozen files changed: {name}")
    second_path=ROOT/"second-fw-freeze.handoff.json"
    second_pin="47548940d66f4a68f7cbd948028ad32a9e1e774caa42475434fb2d0eb47345e6"
    if sha256(second_path.read_bytes()).hexdigest()!=second_pin:
        raise ValueError("Second frozen handoff hash changed")
    second=json.loads(second_path.read_text())
    if inventory(ROOT/second["original_directory"])!=second["original_files"]:
        raise ValueError("Original continuous 8 MiB tree changed")
    folder=ROOT/second["snapshot_directory"];manifest=folder/"MANIFEST.json"
    if sha256(manifest.read_bytes()).hexdigest()!=second["manifest_sha256"]:
        raise ValueError("Second frozen snapshot manifest changed")
    if inventory(folder,("MANIFEST.json",))!=json.loads(manifest.read_text())["files"]:
        raise ValueError("Second frozen snapshot bytes changed")
    if sha256((ROOT/second["archive"]).read_bytes()).hexdigest()!=second["zip_sha256"]:
        raise ValueError("Second frozen archive changed")
    return {"status":"passed","second_original_files":len(second["original_files"]),
            "second_handoff_sha256":second_pin,"second_manifest_sha256":second["manifest_sha256"],
            "original_files":len(baseline["original_files"]),
            "snapshots":baseline["snapshots"],"handoff_sha256":HANDOFF_SHA256}


if __name__=="__main__":
    print(json.dumps(verify(),indent=2))
