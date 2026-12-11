"""Reproduce the exact published firmware/Core with retained original builders.

Copyright (C) 2026 FamousMaslina. GPL-2.0-only; see LICENSE-EXCEPTION.
"""
import argparse
import contextlib
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import sys

PACKAGE=Path(__file__).resolve().parents[1]
REPO=PACKAGE.parents[1]
SOURCE=PACKAGE/'source'


def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    result=importlib.util.module_from_spec(spec);sys.modules[name]=result
    spec.loader.exec_module(result);return result


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--toolchain',type=Path,required=True);p.add_argument('--out',type=Path,required=True)
    a=p.parse_args();out=a.out.resolve();toolchain=a.toolchain.resolve()
    if not out.is_relative_to(REPO/'work'):
        p.error('Choose a fresh output directory under this checkout\'s work/ folder')
    for tool in ('gcc','objcopy','objdump','readelf','nm'):
        if not (toolchain/f'sparc-gaisler-elf-{tool}.exe').is_file():p.error('Missing SPARC tool: '+tool)
    out.mkdir(parents=True,exist_ok=False)
    sys.path.insert(0,str(REPO/'support'))
    builder=module('build',SOURCE/'fw-v1.4.2/build.py')
    builder.BIN=toolchain;builder.ROOT=REPO
    sys.path.insert(0,str(SOURCE/'core-v0.2.2'))
    core=module('exspark_core_build',SOURCE/'core-v0.2.2/build_core.py')
    candidate=module('exspark_candidate',SOURCE/'fw-v1.4.2/candidate.py');candidate.ROOT=REPO
    with (out/'build.log').open('x',encoding='utf-8') as log,contextlib.redirect_stdout(log):
        core.build(out/'core')
        builder.build(out/'firmware',out/'core/CORE.BIN')
        candidate.create(out/'firmware',out/'candidate')
    hashes={}
    for name,built,released in (
        ('firmware',out/'candidate/candidate.bin',PACKAGE/'Firmware/firmware.bin'),
        ('core',out/'core/CORE.BIN',PACKAGE/'card/EXSPARK/CORE/CORE.BIN')):
        if built.read_bytes()!=released.read_bytes():raise ValueError('Rebuilt '+name+' differs from the published binary')
        hashes[name+'_sha256']=sha256(built.read_bytes()).hexdigest()
    result={'status':'passed','firmware_version':'1.4.2','core_version':'0.2.2',**hashes,
            'byte_identical_to_published_pair':True,'scope':'Compiler/source reproduction; no emulator or hardware execution'}
    # These are fresh integration outputs. Retain the original builders' source
    # while making their companion metadata identify the new integration pair.
    for path in (out/'firmware/build.json',out/'candidate/patch-map.json'):
        data=json.loads(path.read_text());data['core_version']='0.2.2'
        if isinstance(data.get('core'),dict):data['core']['version']='0.2.2'
        path.write_text(json.dumps(data,indent=2)+'\n',encoding='utf-8')
    for folder in (out/'core',out/'firmware',out/'candidate'):
        (folder/'PAIR.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    (out/'reproduction.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
