"""Reproduce the published EXSpark V3.2-RC2 and V1.2-RC2-B3 pair from this checkout.

Copyright (C) 2026 FamousMaslina. GPL-2.0-only. See LICENSE-EXCEPTION.
"""
from pathlib import Path
import argparse
from hashlib import sha256
import json
import os
import subprocess
import sys

PACKAGE = Path(__file__).resolve().parents[1]
ROOT = PACKAGE.parents[1]
SRC = PACKAGE / 'source'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--toolchain', type=Path, required=True)
    args = parser.parse_args()
    out, tools = args.out.resolve(), args.toolchain.resolve()
    if not __debug__:
        parser.error('Use Python without optimization')
    if not out.is_relative_to(ROOT / 'work'):
        parser.error('Use a new directory inside work/ in this checkout')
    for tool in ('gcc', 'objcopy', 'objdump', 'readelf', 'nm'):
        if not (tools / f'sparc-gaisler-elf-{tool}.exe').is_file():
            parser.error('Missing SPARC tool ' + tool)
    env = dict(os.environ, EXS_WORKSPACE=str(ROOT), EXS_TOOLCHAIN=str(tools),
               PYTHONPATH=str(ROOT / 'support'))
    out.mkdir(parents=True, exist_ok=False)
    with (out / 'build.log').open('xb') as log:
        def run(script, *argv):
            subprocess.run([sys.executable, '-B', SRC/script, *argv], env=env,
                           cwd=ROOT, stdout=log, stderr=subprocess.STDOUT, check=True)

        run('core-v1.2-rc2-b3/build_core.py', '--out', out/'core',
            '--against', PACKAGE/'Firmware/firmware.bin')
        run('fw-v3.2-rc2/build.py', '--core', out/'core/CORE.BIN', '--out', out/'fw')
        run('fw-v3.2-rc2/candidate.py', '--build', out/'fw', '--out', out/'update')

    expected = json.loads((PACKAGE/'patch-map.json').read_bytes())
    actual = json.loads((out/'update/patch-map.json').read_bytes())
    del actual['build']
    if actual != expected:
        raise ValueError('Rebuilt patch map differs from the release')
    result = dict(firmware_version='3.2-RC2', core_version='1.2-RC2-B3',
                  scope='Source and binary reproduction only')
    for name, rebuilt, published, key in (
            ('firmware', 'update/candidate.bin', 'Firmware/firmware.bin', 'candidate_sha256'),
            ('core', 'core/CORE.BIN', 'card/EXSPARK/CORE/CORE.BIN', 'core_sha256')):
        data = (out/rebuilt).read_bytes()
        digest = sha256(data).hexdigest()
        if data != (PACKAGE/published).read_bytes() or digest != expected[key]:
            raise ValueError('Rebuilt ' + name + ' differs from the release')
        result[name + '_sha256'] = digest
    result.update(status='passed', byte_identical_to_published_pair=True)
    (out/'reproduction.json').write_text(json.dumps(result, indent=2)+'\n', encoding='utf-8')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
