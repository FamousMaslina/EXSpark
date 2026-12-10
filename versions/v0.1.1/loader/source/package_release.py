"""Package only the audited bridge/core with independently pinned gate reports."""
from hashlib import sha256
import json
from pathlib import Path
import shutil
import zipfile
from preserve import verify as verify_third
from verify_frozen import verify as verify_earlier
from verify_release import verify as verify_release

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
NAME='C2-EXSPARK-LOADER-V1'
BUILD=HERE/'build/v1-e'
REBUILD=HERE/'build/v1-f'
CANDIDATE=HERE/'candidates/v1-e'
OUT=HERE/'releases'/NAME


def digest(p):return sha256(p.read_bytes()).hexdigest()


def main():
    before={'first_and_second':verify_earlier(),'third':verify_third()}
    harnesses={}
    for folder,pin in [('exsharness','c603831decd9e5e37697812263568a4ed7c747d69b56a2b2b76431c6c8ab73e2'),
                       ('exsharness-full','a00ba6c640a83f171d0ac105c81de503d0ab5a1f0b65f3c6abc3b37edbebe667')]:
        base=ROOT/folder;manifest=base/'MANIFEST.json'
        assert digest(manifest)==pin,'Frozen harness manifest changed'
        document=json.loads(manifest.read_text())
        inv=document.get('files_sha256',document.get('files'))
        assert isinstance(inv,dict),'Unknown harness manifest format'
        actual={p.relative_to(base).as_posix():p for p in base.rglob('*') if p.is_file() and p!=manifest}
        assert set(inv)==set(actual),'Harness inventory changed'
        for n,v in inv.items():
            if isinstance(v,str):assert digest(actual[n])==v,n
            else:assert digest(actual[n])==v['sha256'] and actual[n].stat().st_size==v['bytes'],n
        harnesses[folder]={'manifest_sha256':pin,'files':len(inv)}
    cfg=json.loads((BUILD/'build.json').read_text())
    for n,h in cfg['sources'].items():assert digest(HERE/n)==h,('Source differs',n)
    for n in ('bridge.bin','core.bin','CORE.BIN'):
        assert (BUILD/n).read_bytes()==(REBUILD/n).read_bytes(),('Repeat build differs',n)
    firmware=CANDIDATE/'candidate.bin'
    fw_hash=digest(firmware);core_hash=digest(BUILD/'CORE.BIN')
    reports={}
    gates=[('patch-audit','v1-e-patch-audit.json'),('native-matrix','native-v1-final/report.json'),
           ('JPEG-continuation','v1-e-jpeg-continuation.json'),('JPEG-pixels','v1-trigger.json'),
           ('updater-and-restoration','updater-v1-e-resident/checks.json')]
    for name,file in gates:
        p=HERE/'evidence'/file;v=json.loads(p.read_text())
        assert v['status']=='passed',(name,v.get('status'))
        if 'candidate_sha256' in v:assert v['candidate_sha256']==fw_hash,name
        if 'core_sha256' in v:assert v['core_sha256']==core_hash,name
        reports[name]={'path':'evidence/'+file,'sha256':digest(p)}
    native=json.loads((HERE/'evidence/native-v1-final/report.json').read_text())
    assert native['cases']==34 and native['verifier_sha256']==digest(HERE/'verify_native.py')
    u=json.loads((HERE/'evidence/updater-v1-e-resident/checks.json').read_text())
    assert len(u['stock_restore_parser_with_poisoned_resident_pointer'])==3
    controls=HERE/'evidence/parser-controls-v1-e/cases.json'
    assert len(json.loads(controls.read_text())['cases'])==6
    reports['parser-controls']={'path':'evidence/parser-controls-v1-e/cases.json','sha256':digest(controls)}
    assert not OUT.exists()
    def copy(src,dest):
        target=OUT/dest;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,target)
    copy(firmware,'Firmware/firmware.bin')
    copy(BUILD/'CORE.BIN','card/EXSPARK/CORE/CORE.BIN')
    copy(HERE/'trigger/P7100009.JPG','trigger/P7100009.JPG')
    copy(ROOT/'fw/OLYMPUS_C-2/C-2/Firmware v973u-75/Firmware.bin','stock-original-v973u-75.bin')
    copy(CANDIDATE/'patch-map.json','patch-map.json')
    for n in ('README.md','TESTING.md','ENGINEERING.md'):copy(HERE/n,n)
    copy(HERE/'verify_release.py','tools/verify_release.py')
    for p in sorted(BUILD.iterdir()):
        if p.is_file():copy(p,'build/'+p.name)
    source_names=('abi.h','bridge.h','bridge.ld','fat.c','hooks.c','loader.c','build.py','candidate.py',
        'audit_patch.py','audit_updater.py','verify_updater.py','verify_native.py','verify_flow.py',
        'trigger.py','verify_trigger.py','verify_release.py','render_panel.py','package_release.py',
        'preserve.py','verify_frozen.py','inspect_ram.py')
    for n in source_names:copy(HERE/n,'source/'+n)
    for p in sorted((HERE/'core').iterdir()):
        if p.is_file():copy(p,'source/core/'+p.name)
    # Keep gate logs/JSON, not private RAM or calibration data.
    for rel in ('native-v1-final','updater-v1-e-resident','parser-controls-v1-e'):
        for p in sorted((HERE/'evidence'/rel).iterdir()):
            if p.is_file():copy(p,'evidence/'+rel+'/'+p.name)
    for rel in ('v1-e-patch-audit.json','v1-e-jpeg-continuation.json','v1-trigger.json','panel-preview.png'):
        copy(HERE/'evidence'/rel,'evidence/'+rel)
    result={'name':NAME,'date':'2026-12-10','status':'offline-validated; camera test pending',
        'firmware_sha256':fw_hash,'core_sha256':core_hash,
        'bridge_bytes':cfg['bridge_bytes'],'DPOF_available_bytes':8588,
        'DPOF_remaining_bytes':8588-cfg['bridge_bytes'],
        'core_file_bytes':cfg['core']['file_bytes'],'core_memory_bytes':cfg['core']['memory_bytes'],
        'native_cases':34,'reports':reports,'harnesses':harnesses,
        'repeat_build':{'bridge_identical':True,'core_identical':True},
        'frozen_inventories':before,
        'camera_observations':None,
        'artifact_notes':'Menu is in the card core. No private RAM/NOR dump is bundled. Twelve CALL words, two DPOF stubs, DPOF bridge and header SUM only.'}
    (OUT/'release.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    inv={p.relative_to(OUT).as_posix():{'bytes':p.stat().st_size,'sha256':digest(p)}
         for p in sorted(OUT.rglob('*')) if p.is_file()}
    (OUT/'MANIFEST.json').write_text(json.dumps({'name':NAME,'files':inv},indent=2)+'\n',encoding='utf-8')
    archive=OUT.with_suffix('.zip')
    with zipfile.ZipFile(archive,'x',compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(OUT.rglob('*')):
            if p.is_file():z.write(p,p.relative_to(OUT).as_posix())
    verify_release(OUT,archive,digest(OUT/'MANIFEST.json'))
    handoff={'release':str(OUT.relative_to(ROOT)),'firmware_sha256':fw_hash,'core_sha256':core_hash,
        'manifest_sha256':digest(OUT/'MANIFEST.json'),'archive_sha256':digest(archive),
        'archive':str(archive.relative_to(ROOT)),'status':result['status']}
    OUT.with_suffix('.handoff.json').write_text(json.dumps(handoff,indent=2)+'\n',encoding='utf-8')
    after={'first_and_second':verify_earlier(),'third':verify_third()}
    assert before==after,'Frozen evidence changed while packaging'
    print(json.dumps(handoff,indent=2))


if __name__=='__main__':main()
