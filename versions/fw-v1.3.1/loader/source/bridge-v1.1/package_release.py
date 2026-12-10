"""Package the UP bridge successor after independent preservation/native gates."""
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
from verify_release import verify as release_verify
from verify_frozen import verify as earlier_verify
from preserve import verify as chunked_verify
from preserve_core011 import verify as core_verify

NAME='C2-EXSPARK-LOADER-V1.1'
OUT=LOADER/'releases'/NAME
ARCHIVE=OUT.parent/(NAME+'.zip')
HANDOFF=OUT.parent/(NAME+'.handoff.json')
BUILD=HERE/'build/a'
REBUILD=HERE/'build/b'
CANDIDATE=HERE/'candidates/a'
EVIDENCE=HERE/'evidence'
V1=LOADER/'releases/C2-EXSPARK-LOADER-V1'
CORE='eca9d547b90842d7c1841b29e486cfd2c6cf8226abcd16839b1b1f048a16bf29'


def digest(p):return sha256(p.read_bytes()).hexdigest()


def baseline():
    release_verify(V1,V1.with_suffix('.zip'),
        '7a30dba08d3e10a34952f2809fe07f72bea7e26f80303404d0c67395a5a75514')
    assert digest(V1.with_suffix('.zip'))=='3ae129a152f1bc8265035a54b642ca0856f214485a2f18d2aaf0d8ac18626601'
    harnesses={}
    for folder,pin in [('exsharness','c603831decd9e5e37697812263568a4ed7c747d69b56a2b2b76431c6c8ab73e2'),
        ('exsharness-full','a00ba6c640a83f171d0ac105c81de503d0ab5a1f0b65f3c6abc3b37edbebe667')]:
        path=ROOT/folder;manifest=path/'MANIFEST.json'
        assert digest(manifest)==pin
        expected=json.loads(manifest.read_text())['files_sha256']
        actual={p.relative_to(path).as_posix():digest(p) for p in path.rglob('*') if p.is_file() and p!=manifest}
        assert actual==expected,folder
        harnesses[folder]={'manifest_sha256':pin,'files':len(actual)}
    return {'earlier_dumpers':earlier_verify(),'chunked':chunked_verify(),
            'core_v011':core_verify(),'harnesses':harnesses}


def main():
    assert not any(p.exists() for p in (OUT,ARCHIVE,HANDOFF))
    before=baseline()
    cfg=json.loads((BUILD/'build.json').read_text())
    for name,pin in cfg['sources'].items():assert digest(HERE/name)==pin,name
    assert cfg['profile']=='exspark-loader-v1.1' and cfg['bridge_bytes']==6496
    for name in ('bridge.bin','CORE.BIN'):assert (BUILD/name).read_bytes()==(REBUILD/name).read_bytes(),name
    assert digest(BUILD/'CORE.BIN')==CORE
    firmware=CANDIDATE/'candidate.bin';firmware_hash=digest(firmware)
    assert firmware_hash=='c43604364ed73779f7e7a4f0d00491ef797e554652930e34798b0010afa280bb'
    reports={}
    for name,rel in [('patch','patch-audit-a.json'),('input','input-final/checks.json'),
        ('loader','native-a/report.json'),('updater','updater-a/checks.json'),
        ('JPEG','jpeg-continuation.json'),('stock-keys','stock-key-probe.json')]:
        path=EVIDENCE/rel;data=json.loads(path.read_text())
        assert data['status']=='passed',name
        if 'candidate_sha256' in data:assert data['candidate_sha256']==firmware_hash,name
        if 'core_sha256' in data:assert data['core_sha256']==CORE,name
        reports[name]={'path':'evidence/'+rel,'sha256':digest(path)}
    native=json.loads((EVIDENCE/'native-a/report.json').read_text())
    assert native['cases']==34 and native['verifier_sha256']==digest(HERE/'verify_native.py')
    inputs=json.loads((EVIDENCE/'input-final/checks.json').read_text())
    assert inputs['verifier_sha256']==digest(HERE/'verify_input.py')
    assert len(inputs['new_bridge'])==3 and inputs['old_bridge_regression_reproduced']
    updater=json.loads((EVIDENCE/'updater-a/checks.json').read_text())
    assert len(updater['stock_restore_parser_with_poisoned_resident_pointer'])==3
    # Bound the delta from the already-tested V1, independently of stock map.
    old=(V1/'Firmware/firmware.bin').read_bytes();new=firmware.read_bytes()
    changed=[i for i,(a,b) in enumerate(zip(old,new)) if a!=b]
    hooks=(0x4555c,0x45598,0x9644c,0x96458,0x98350,0x9835c,
           0x9b810,0x9b81c,0x9add8,0x9ade8,0x9adfc,0x9b364)
    spans=[(0,96),(0x86d94-0x10000+96,0x88f20-0x10000+96)]
    spans += [(a-0x10000+96,a-0x10000+100) for a in hooks]
    assert len(old)==len(new) and all(any(a<=i<b for a,b in spans) for i in changed)
    delta={'V1_sha256':sha256(old).hexdigest(),'V1_1_sha256':firmware_hash,
        'changed_package_bytes':len(changed),'all_changes_within_same_DPOF_and_hook_spans':True,
        'new_hook_sites':[], 'core_unchanged':True,
        'CALL_words_changed_from_V1':[hex(a) for a in hooks
            if old[a-0x10000+96:a-0x10000+100]!=new[a-0x10000+96:a-0x10000+100]]}
    def copy(src,dest):
        target=OUT/dest;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,target)
    copy(firmware,'Firmware/firmware.bin')
    copy(BUILD/'CORE.BIN','card/EXSPARK/CORE/CORE.BIN')
    copy(V1/'trigger/P7100009.JPG','trigger/P7100009.JPG')
    copy(V1/'stock-original-v973u-75.bin','stock-original-v973u-75.bin')
    copy(CANDIDATE/'patch-map.json','patch-map.json')
    for name in ('README.md','TESTING.md'):copy(HERE/name,name)
    copy(V1/'ENGINEERING.md','V1-ENGINEERING.md')
    copy(LOADER/'verify_release.py','tools/verify_release.py')
    for p in sorted(BUILD.iterdir()):
        if p.is_file():copy(p,'build/'+p.name)
    for p in sorted(HERE.iterdir()):
        if p.suffix in ('.py','.c','.h','.ld'):copy(p,'source/bridge-v1.1/'+p.name)
    # Preserve the frozen core implementation and independent pixel reference.
    for name in ('core.c','make_panel.py','build_core.py','README.md'):
        copy(LOADER/'core-v0.1.1'/name,'source/core-v0.1.1/'+name)
    copy(LOADER/'core/core.ld','source/core/core.ld')
    copy(LOADER/'build.py','source/build.py')
    for name in ('preserve.py','verify_frozen.py','preserve_core011.py','verify_release.py'):
        copy(LOADER/name,'source/'+name)
    for folder in ('input-final','native-a','updater-a','stock-up-disasm','stock-playback-keys'):
        for p in sorted((EVIDENCE/folder).rglob('*')):
            if p.is_file():copy(p,'evidence/'+p.relative_to(EVIDENCE).as_posix())
    for name in ('patch-audit-a.json','jpeg-continuation.json','stock-key-probe.json','INPUT-FINDINGS.md'):
        copy(EVIDENCE/name,'evidence/'+name)
    copy(LOADER/'camera-returns/core-v0.1.1-observation-2026-12-10.json',
         'evidence/previous-v011-camera-observation.json')
    (OUT/'evidence/delta-from-V1.json').write_text(json.dumps(delta,indent=2)+'\n',encoding='utf-8')
    after=baseline();assert before==after,'Preserved baseline changed'
    result={'name':NAME,'date':'2026-12-10','status':'offline-validated camera test build; camera test pending',
        'bridge_version':'1.1','core_version':'0.1.1','core_changed':False,
        'firmware_sha256':firmware_hash,'core_sha256':CORE,
        'bridge_bytes':6496,'DPOF_capacity_bytes':8588,'DPOF_remaining_bytes':2092,
        'bridge_growth_from_V1_bytes':64,'persistent_RAM_growth_bytes':0,
        'core_file_bytes':3808,'core_memory_bytes':14176,'bridge_state_bytes':808,
        'repeat_build_identical':True,'loader_cases':34,'input_playback_paths':3,
        'reports':reports,'preservation_before_and_after':before,'camera_observations':None,
        'limits':'MCU messages supplied by fixtures; physical UP/release/hold and quick view require camera test. No forced recovery proof.'}
    (OUT/'release.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    files={p.relative_to(OUT).as_posix():{'bytes':p.stat().st_size,'sha256':digest(p)}
           for p in sorted(OUT.rglob('*')) if p.is_file()}
    manifest=OUT/'MANIFEST.json'
    manifest.write_text(json.dumps({'name':NAME,'files':files},indent=2)+'\n',encoding='utf-8')
    with zipfile.ZipFile(ARCHIVE,'x',compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(OUT.rglob('*')):
            if p.is_file():z.write(p,p.relative_to(OUT).as_posix())
    release_verify(OUT,ARCHIVE,digest(manifest))
    handoff={'release':str(OUT.relative_to(ROOT)),'archive':str(ARCHIVE.relative_to(ROOT)),
        'manifest_sha256':digest(manifest),'archive_sha256':digest(ARCHIVE),
        'firmware_sha256':firmware_hash,'core_sha256':CORE,'core_changed':False,'status':result['status']}
    HANDOFF.write_text(json.dumps(handoff,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(handoff,indent=2))


if __name__=='__main__':main()
