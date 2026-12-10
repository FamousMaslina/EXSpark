"""Preserve the complete chunked dumper; never write into its source tree."""
from hashlib import sha256
import argparse
import json
from pathlib import Path
import shutil
import zipfile

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / 'c2-sdram8m-chunked-update'
SNAPSHOT = ROOT / 'third fw-exspark revision'
HANDOFF = ROOT / 'third-fw-freeze.handoff.json'
ARCHIVE = ROOT / 'third-fw-exspark-sdram8m-chunk512k-v1.zip'
HANDOFF_SHA256 = 'd30a702afc51fc2dca9fc2d71653083bdaed3baf3050cad9415255b29038c15f'


def inventory(folder):
    return {p.relative_to(folder).as_posix():
            {'bytes': p.stat().st_size, 'sha256': sha256(p.read_bytes()).hexdigest()}
            for p in sorted(folder.rglob('*')) if p.is_file()}


def verify():
    assert sha256(HANDOFF.read_bytes()).hexdigest() == HANDOFF_SHA256, 'Pinned third handoff changed'
    pin = json.loads(HANDOFF.read_text())
    assert inventory(SOURCE) == pin['original_files'], 'Chunked source changed'
    manifest = SNAPSHOT / 'MANIFEST.json'
    assert sha256(manifest.read_bytes()).hexdigest() == pin['manifest_sha256']
    expected = json.loads(manifest.read_text())['files']
    actual = inventory(SNAPSHOT)
    del actual['MANIFEST.json']
    assert actual == expected, 'Snapshot changed'
    assert sha256(ARCHIVE.read_bytes()).hexdigest() == pin['zip_sha256']
    with zipfile.ZipFile(ARCHIVE) as z:
        files = inventory(SNAPSHOT)
        assert len(z.namelist()) == len(files) and set(z.namelist()) == set(files)
        for name, info in files.items():
            assert sha256(z.read(name)).hexdigest() == info['sha256'], name
    result = {'status': 'passed', 'original_files': len(pin['original_files']),
              'manifest_sha256': pin['manifest_sha256'],
              'handoff_sha256': sha256(HANDOFF.read_bytes()).hexdigest(),
              'archive_sha256': pin['zip_sha256']}
    print(json.dumps(result, indent=2))
    return result


def create():
    assert not any(p.exists() for p in (SNAPSHOT, HANDOFF, ARCHIVE)), 'Existing preservation; verify instead'
    before = inventory(SOURCE)
    SNAPSHOT.mkdir()
    shutil.copytree(SOURCE, SNAPSHOT / SOURCE.name)
    assert inventory(SNAPSHOT / SOURCE.name) == before
    manifest = SNAPSHOT / 'MANIFEST.json'
    manifest.write_text(json.dumps({'date': '2026-12-10',
        'reason': 'User requested preservation before first Exspark loader',
        'files': inventory(SNAPSHOT)}, indent=2) + '\n', encoding='utf-8')
    with zipfile.ZipFile(ARCHIVE, 'x', compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(SNAPSHOT.rglob('*')):
            if p.is_file():
                z.write(p, p.relative_to(SNAPSHOT).as_posix())
    assert inventory(SOURCE) == before
    HANDOFF.write_text(json.dumps({'date': '2026-12-10',
        'original_directory': SOURCE.name, 'original_files': before,
        'snapshot_directory': SNAPSHOT.name,
        'manifest_sha256': sha256(manifest.read_bytes()).hexdigest(),
        'archive': ARCHIVE.name, 'zip_sha256': sha256(ARCHIVE.read_bytes()).hexdigest()
    }, indent=2) + '\n', encoding='utf-8')
    return verify()


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--create', action='store_true')
    args = parser.parse_args()
    create() if args.create else verify()
