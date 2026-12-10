"""Package the audited card core; never include or rewrite a firmware image."""
from hashlib import sha256
import json
from pathlib import Path
import shutil
import sys
import zipfile

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
ROOT=LOADER.parent
sys.path.insert(0,str(LOADER))
from verify_release import verify
from verify_frozen import verify as verify_earlier
from preserve import verify as verify_chunked

NAME='EXSPARK-CORE-V0.1.1'
V1=LOADER/'releases/C2-EXSPARK-LOADER-V1'
V1_MANIFEST='7a30dba08d3e10a34952f2809fe07f72bea7e26f80303404d0c67395a5a75514'
BUILD=HERE/'build/a'
REBUILD=HERE/'build/b'
EVIDENCE=HERE/'evidence'
OUT=LOADER/'releases'/NAME
ARCHIVE=OUT.parent/(OUT.name+'.zip')
HANDOFF=OUT.parent/(OUT.name+'.handoff.json')


def digest(p):return sha256(p.read_bytes()).hexdigest()


def baseline():
    verify(V1,V1.with_suffix('.zip'),V1_MANIFEST)
    handoff=json.loads(V1.with_suffix('.handoff.json').read_text())
    assert digest(V1.with_suffix('.zip'))==handoff['archive_sha256']
    assert digest(V1/'Firmware/firmware.bin')==handoff['firmware_sha256']
    assert digest(V1/'card/EXSPARK/CORE/CORE.BIN')==handoff['core_sha256']
    for folder,pin in [('exsharness','c603831decd9e5e37697812263568a4ed7c747d69b56a2b2b76431c6c8ab73e2'),
        ('exsharness-full','a00ba6c640a83f171d0ac105c81de503d0ab5a1f0b65f3c6abc3b37edbebe667')]:
        path=ROOT/folder;manifest=path/'MANIFEST.json'
        assert digest(manifest)==pin
        expected=json.loads(manifest.read_text())['files_sha256']
        actual={p.relative_to(path).as_posix():digest(p) for p in path.rglob('*') if p.is_file() and p!=manifest}
        assert actual==expected,folder
    return {'V1':handoff,'earlier_dumpers':verify_earlier(),'chunked':verify_chunked()}


def main():
    assert not OUT.exists() and not ARCHIVE.exists() and not HANDOFF.exists()
    before=baseline()
    cfg=json.loads((BUILD/'build.json').read_text())
    for name,pin in cfg['sources'].items():assert digest(LOADER/name)==pin,name
    for name in ('CORE.BIN','core.bin','panel_runs.h'):
        assert (BUILD/name).read_bytes()==(REBUILD/name).read_bytes(),name
    audit=json.loads((EVIDENCE/'audit-a.json').read_text())
    native=json.loads((EVIDENCE/'native-release/checks.json').read_text())
    core_hash=digest(BUILD/'CORE.BIN')
    assert audit['status']==native['status']=='passed'
    assert audit['core_sha256']==native['core_sha256']==core_hash
    assert native['verifier_sha256']==digest(HERE/'verify_core.py')
    assert len(native['cases'])==3 and len(native['extra_fixtures'])==3
    assert native['loader_negative_cases'] and all(p['status']=='passed' for p in native['loader_negative_cases'])
    def copy(src,dest):
        target=OUT/dest;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,target)
    copy(BUILD/'CORE.BIN','card/EXSPARK/CORE/CORE.BIN')
    copy(HERE/'README.md','README.md')
    copy(LOADER/'verify_release.py','tools/verify_release.py')
    for p in sorted(BUILD.iterdir()):
        if p.is_file():copy(p,'build/'+p.name)
    for name in ('core.c','build_core.py','make_panel.py','verify_core.py','audit_core.py','package_core.py'):
        copy(HERE/name,'source/core-v0.1.1/'+name)
    for name in ('abi.h','build.py','verify_native.py','candidate.py','trigger.py'):
        copy(LOADER/name,'source/'+name)
    copy(LOADER/'core/core.ld','source/core/core.ld')
    for p in sorted((EVIDENCE/'native-release').iterdir()):
        if p.is_file():copy(p,'evidence/native/'+p.name)
    copy(EVIDENCE/'audit-a.json','evidence/core-audit.json')
    copy(EVIDENCE/'v01-regressions.json','evidence/v01-regressions.json')
    copy(LOADER/'camera-returns/loader-v1-observation-2026-12-10.json','evidence/V1-camera-observation.json')
    # Pin the existing exact NOR patch map as a reference, without a new NOR image.
    copy(V1/'patch-map.json','evidence/unchanged-V1-firmware-patch-map.json')
    result={'name':NAME,'version':'0.1.1','date':'2026-12-10','status':'offline-validated core-only camera test build',
        'core_sha256':core_hash,'core_file_bytes':audit['file_bytes'],'image_bytes':audit['image_bytes'],
        'core_memory_bytes':audit['memory_bytes'],'allocation_request_bytes':808+80+audit['memory_bytes']+31,
        'required_firmware_sha256':audit['firmware_sha256'],'firmware_changed':False,'new_NOR_patch_spans':[],
        'V1_manifest_sha256':V1_MANIFEST,'V1_archive_sha256':before['V1']['archive_sha256'],
        'firmware_patch_map_sha256':audit['firmware_patch_map_sha256'],
        'build_reproducible':True,'native_playback_paths':3,'extra_native_fixtures':3,
        'negative_loader_cases':len(native['loader_negative_cases']),
        'reports':{p:digest(OUT/p) for p in ('evidence/core-audit.json','evidence/native/checks.json','evidence/v01-regressions.json')},
        'camera_observations_for_v011':None,
        'input_contract':'Each UP notification from V1 toggles once; physical press/repeat equivalence remains unverified.',
        'display_limit':'Stock pixel writes identical to overlay values are unobservable by the core-only compositor.'}
    (OUT/'release.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    files={p.relative_to(OUT).as_posix():{'bytes':p.stat().st_size,'sha256':digest(p)}
           for p in sorted(OUT.rglob('*')) if p.is_file()}
    assert not any(Path(n).name.lower() in ('firmware.bin','candidate.bin','bridge.bin','bridge.elf') for n in files)
    (OUT/'MANIFEST.json').write_text(json.dumps({'name':NAME,'files':files},indent=2)+'\n',encoding='utf-8')
    archive=ARCHIVE
    with zipfile.ZipFile(archive,'x',compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(OUT.rglob('*')):
            if p.is_file():z.write(p,p.relative_to(OUT).as_posix())
    verify(OUT,archive,digest(OUT/'MANIFEST.json'))
    after=baseline();assert before==after,'Preserved baseline changed'
    handoff={'release':str(OUT.relative_to(ROOT)),'archive':str(archive.relative_to(ROOT)),
        'core_sha256':core_hash,'manifest_sha256':digest(OUT/'MANIFEST.json'),'archive_sha256':digest(archive),
        'required_firmware_sha256':audit['firmware_sha256'],'firmware_changed':False,'status':result['status']}
    HANDOFF.write_text(json.dumps(handoff,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(handoff,indent=2))


if __name__=='__main__':main()
