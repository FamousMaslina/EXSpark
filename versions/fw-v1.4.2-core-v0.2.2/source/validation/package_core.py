"""Package the Core-only V0.2.2 direction correction for exact Firmware V1.4.2."""
from hashlib import sha256
import json
from pathlib import Path
import shutil
import sys
import zipfile

HERE=Path(__file__).resolve().parent
L=HERE.parent
sys.path.insert(0,str(L/'fw-v1.4.2'))
from package_release import preserved
sys.path.insert(0,str(L))
from preserve_v142 import verify as preserve142
from verify_package import verify

CORE=L/'core-v0.2.2'
BUILD=CORE/'build/final'
NAME='EXSPARK-CORE-V0.2.2'
OUT=L/'releases'/NAME
ARCHIVE=OUT.parent/(NAME+'.zip')
HANDOFF=OUT.parent/(NAME+'.handoff.json')
PAIR={'firmware_version':'1.4.2',
      'firmware_sha256':'0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070',
      'core_version':'0.2.2',
      'core_sha256':'796618c3092f5d23f864e5d5463fcd096a4b873fd9b9dc150ee70b1a846e4a2d',
      'interface_ABI':1,'validation':'offline checked; Core V0.2.2 camera retest pending'}


def digest(p):return sha256(p.read_bytes()).hexdigest()


def main():
    assert not any(p.exists() for p in (OUT,ARCHIVE,HANDOFF))
    before={'earlier':preserved(),'v142':preserve142()}
    config=json.loads((BUILD/'build.json').read_text())
    assert config['version']=='0.2.2' and config['ABI']==1
    assert digest(BUILD/'CORE.BIN')==PAIR['core_sha256']
    assert (BUILD/'CORE.BIN').read_bytes()==(CORE/'build/repeat/CORE.BIN').read_bytes()
    for name,pin in config['sources'].items():assert digest(L/name)==pin,name
    assert digest(L/'fw-v1.4.2/candidates/final/candidate.bin')==PAIR['firmware_sha256']
    reports={}
    for name,relative,source in (
        ('GUI','gui-final/checks.json','verify_gui.py'),
        ('input','input-final-b/checks.json','verify_input.py'),
        ('responsive','responsive-final/checks.json','verify_responsive.py'),
        ('repaint','repaint-final/checks.json','verify_repaint.py'),
        ('delta','core-delta.json','verify_delta.py')):
        p=HERE/'evidence'/relative;data=json.loads(p.read_text())
        assert data['status']=='passed' and data['core_sha256']==PAIR['core_sha256'],name
        for key in ('candidate_sha256','firmware_sha256'):
            if key in data:assert data[key]==PAIR['firmware_sha256'],name
        assert data['verifier_sha256']==digest(HERE/source),name
        reports[name]={'path':'evidence/'+relative,'sha256':digest(p)}
    gui=json.loads((HERE/'evidence/gui-final/checks.json').read_text())
    assert len(gui['navigation'])==3 and len(gui['catalogues'])==7
    def copy(p,name):
        dest=OUT/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dest)
    pairtext=json.dumps(PAIR,indent=2)+'\n'
    for folder in (BUILD,CORE/'build/repeat',HERE/'integration'):
        p=folder/'PAIR.json';assert not p.exists();p.write_text(pairtext,encoding='utf-8')
    copy(BUILD/'CORE.BIN','card/EXSPARK/CORE/CORE.BIN')
    copy(CORE/'README.md','README.md')
    copy(HERE/'verify_package.py','tools/verify_package.py')
    copy(HERE/'evidence/core-delta.json','core-delta.json')
    for p in sorted(BUILD.iterdir()):
        if p.is_file():copy(p,'build/core/'+p.name)
    for p in sorted(CORE.iterdir()):
        if p.is_file():copy(p,'source/core-v0.2.2/'+p.name)
    for p in sorted(HERE.glob('*.py')):copy(p,'source/validation/'+p.name)
    for folder in ('gui-final','input-final-b','responsive-final','repaint-final'):
        for p in sorted((HERE/'evidence'/folder).rglob('*')):
            if p.is_file():copy(p,'evidence/'+p.relative_to(HERE/'evidence').as_posix())
    copy(HERE/'evidence/core-delta.json','evidence/core-delta.json')
    previous=L/'releases/EXSPARK-FW-V1.4.2-CORE-V0.2.1'
    for name in ('patch-map.json','release.json','EXS-HARNESS-ISSUES-AND-LIMITATIONS.md'):
        copy(previous/name,'unchanged-firmware-evidence/'+name)
    for name in ('patch-final.json','updater-final/checks.json'):
        copy(previous/'evidence'/name,'unchanged-firmware-evidence/'+name)
    copy(L/'camera-returns/fw-v1.4.2-core-v0.2.1-observation-2026-12-10.json',
         'evidence/camera-accepted-previous-pair.json')
    copy(L/'freezes/fw-v1.4.2-core-v0.2.1.freeze.json','preservation/fw-v1.4.2-core-v0.2.1.freeze.json')
    after={'earlier':preserved(),'v142':preserve142()}
    assert before==after
    metadata={**PAIR,'name':NAME,'date':'2026-12-10',
        'status':'offline-validated Core-only direction correction; camera retest pending',
        'firmware_distributed':False,'firmware_change':False,'firmware_flash_required':False,
        'install':'With camera off replace EXSPARK/CORE/CORE.BIN, then power cycle',
        'physical_MCU_keys':{'LEFT':4,'RIGHT':3},
        'mapping_basis':'Existing firmware translates E3 to EXS_LEFT and E4 to EXS_RIGHT; camera reports GUI directions inverted. Core reverses category comparison.',
        'right_categories':['SCRIPTS','FEATURES','EXIT','SCRIPTS'],
        'left_categories':['SCRIPTS','EXIT','FEATURES','SCRIPTS'],
        'core_file_bytes':9168,'core_image_bytes':7352,'core_memory_bytes':19800,
        'core_changed_file_bytes':10,'repeat_build_identical':True,
        'reports':reports,'preservation_before_and_after':before,
        'camera_observation':'Previous Core V0.2.1 accepted with GUI horizontal directions inverted; no Core V0.2.2 camera test yet',
        'harness_versions':{'Standard':'1.3','Full':'3.3'},
        'limits':'Synthetic MCU/card and drawing fixtures; no new timed camera observation or binary physical key capture.'}
    (OUT/'release.json').write_text(json.dumps(metadata,indent=2)+'\n',encoding='utf-8')
    files={p.relative_to(OUT).as_posix():{'bytes':p.stat().st_size,'sha256':digest(p)}
           for p in sorted(OUT.rglob('*')) if p.is_file()}
    manifest=OUT/'MANIFEST.json'
    manifest.write_text(json.dumps({'name':NAME,'files':files,'empty_directories':[]},indent=2)+'\n',encoding='utf-8')
    with zipfile.ZipFile(ARCHIVE,'x',compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(OUT.rglob('*')):
            if p.is_file():z.write(p,p.relative_to(OUT).as_posix())
    verify(OUT,ARCHIVE,digest(manifest))
    handoff={**PAIR,'release':str(OUT),'archive':str(ARCHIVE),
             'manifest_sha256':digest(manifest),'archive_sha256':digest(ARCHIVE),'status':metadata['status']}
    HANDOFF.write_text(json.dumps(handoff,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(handoff,indent=2))


if __name__=='__main__':main()
