"""Verify the frozen v0.1.1 development tree, release and preservation archive."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import zipfile
from verify_release import verify as release_verify

HERE = Path(__file__).resolve().parent
HANDOFF = HERE / 'freezes/core-v0.1.1.freeze.json'
ARCHIVE = HERE / 'freezes/core-v0.1.1.zip'
HANDOFF_SHA256 = '07ef834af42bd806334992c13f579ca9f50d7b0f49d77282ca92a2eab9c34feb'
CORE_SHA256 = 'eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29'


def digest(p):
    return sha256(p.read_bytes()).hexdigest()


def inventory():
    files = []
    for folder in ('core-v0.1.1', 'releases/EXSPARK-CORE-V0.1.1'):
        files.extend(p for p in (HERE / folder).rglob('*') if p.is_file())
    files += [HERE / ('releases/EXSPARK-CORE-V0.1.1' + suffix)
              for suffix in ('.zip', '.handoff.json')]
    return {p.relative_to(HERE).as_posix(): {'bytes': p.stat().st_size, 'sha256': digest(p)}
            for p in sorted(files)}


def baseline():
    release = HERE / 'releases/EXSPARK-CORE-V0.1.1'
    release_verify(release, release.parent / (release.name + '.zip'),
                   'fa911b3a0dc161e982bf39e9cda2c3a06d19c4557077d02c3967e28becc761cc')
    assert digest(release / 'card/EXSPARK/CORE/CORE.BIN') == CORE_SHA256
    assert digest(release.parent / (release.name + '.zip')) == '10e5dfe43c3a7d168bc388039443d40b284c0544c4efbf71f3455b76d607b6c7'


def verify(pin=HANDOFF_SHA256):
    assert pin and digest(HANDOFF) == pin, 'Frozen core handoff differs'
    expected = json.loads(HANDOFF.read_text())
    baseline()
    assert inventory() == expected['files'], 'Frozen v0.1.1 files differ'
    assert digest(ARCHIVE) == expected['archive_sha256']
    with zipfile.ZipFile(ARCHIVE) as z:
        assert len(z.namelist()) == len(expected['files'])
        assert set(z.namelist()) == set(expected['files'])
        for name, info in expected['files'].items():
            data = z.read(name)
            assert len(data) == info['bytes'] and sha256(data).hexdigest() == info['sha256'], name
    result = {'status': 'passed', 'files': len(expected['files']),
              'handoff_sha256': digest(HANDOFF), 'archive_sha256': digest(ARCHIVE)}
    print(json.dumps(result, indent=2))
    return result


def create():
    assert not HANDOFF.exists() and not ARCHIVE.exists()
    baseline()
    before = inventory()
    ARCHIVE.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(ARCHIVE, 'x', compression=zipfile.ZIP_DEFLATED) as z:
        for name in before:
            z.write(HERE / name, name)
    assert inventory() == before
    HANDOFF.write_text(json.dumps({'date': '2026-12-10',
        'reason': 'User froze v0.1.1; successor changes must use a separate directory.',
        'core_sha256': CORE_SHA256, 'files': before,
        'archive_sha256': digest(ARCHIVE)}, indent=2) + '\n', encoding='utf-8')
    return verify(digest(HANDOFF))


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--create', action='store_true')
    create() if p.parse_args().create else verify()
