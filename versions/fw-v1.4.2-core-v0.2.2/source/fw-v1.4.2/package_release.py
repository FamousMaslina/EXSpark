"""Package the independently versioned V1.4.2 / V0.2.1 pair after all final gates."""
from hashlib import sha256
import json
from pathlib import Path
import shutil
import sys
import zipfile

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
ROOT=LOADER.parent
sys.path.append(str(LOADER))
from preserve_v14 import verify as preserve_v14
from preserve_v141 import verify as preserve_v141
from preserve_fw131 import verify as preserve_fw
from preserve_core011 import verify as preserve_core
from preserve import verify as preserve_chunked
from verify_frozen import verify as preserve_earlier
from verify_release import verify as verify_old_release
from verify_package import verify

NAME='EXSPARK-FW-V1.4.2-CORE-V0.2.1'
OUT=LOADER/'releases'/NAME
ARCHIVE=OUT.parent/(NAME+'.zip')
HANDOFF=OUT.parent/(NAME+'.handoff.json')
BUILD=HERE/'build/final'
REPEAT=HERE/'build/repeat'
CORE_BUILD=LOADER/'core-v0.2.1/build/final'
CORE_REPEAT=LOADER/'core-v0.2.1/build/repeat'
CANDIDATE=HERE/'candidates/final'
EVIDENCE=LOADER/'work-v0.2.2/evidence'
FW_HASH='0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070'
CORE_HASH='3f7cf662e6a09bd89bd4c80ac751a7ed3d717b4844ad5c2b79d4d5eff32a7bcd'


def digest(path):return sha256(path.read_bytes()).hexdigest()


def preserved():
    result={'v141_failed_baseline':preserve_v141(),'v14_failed_baseline':preserve_v14(),'firmware_v131':preserve_fw(),'core_v011':preserve_core(),
            'chunked':preserve_chunked(),'earlier':preserve_earlier()}
    result['harnesses']={}
    for folder,pin in [('exsharness','c603831decd9e5e37697812263568a4ed7c747d69b56a2b2b76431c6c8ab73e2'),
        ('exsharness-full','a00ba6c640a83f171d0ac105c81de503d0ab5a1f0b65f3c6abc3b37edbebe667')]:
        path=ROOT/folder;manifest=path/'MANIFEST.json'
        assert digest(manifest)==pin
        files={p.relative_to(path).as_posix():digest(p) for p in path.rglob('*') if p.is_file() and p!=manifest}
        assert files==json.loads(manifest.read_text())['files_sha256']
        result['harnesses'][folder]={'manifest_sha256':pin,'files':len(files)}
    old=LOADER/'releases/C2-EXSPARK-LOADER-V1'
    verify_old_release(old,old.parent/(old.name+'.zip'),
        '7a30dba08d3e10a34952f2809fe07f72bea7e26f80303404d0c67395a5a75514')
    assert digest(old.parent/(old.name+'.zip'))=='3ae129a152f1bc8265035a54b642ca0856f214485a2f18d2aaf0d8ac18626601'
    return result


def main():
    assert not any(p.exists() for p in (OUT,ARCHIVE,HANDOFF)),'Existing release must remain unchanged'
    before=preserved()
    config=json.loads((BUILD/'build.json').read_text())
    core=json.loads((CORE_BUILD/'build.json').read_text())
    assert config['profile']=='exspark-fw-v1.4.2' and config['bridge_bytes']==7368
    assert core['version']=='0.2.1' and core['ABI']==1
    for name,pin in config['sources'].items():assert digest(HERE/name)==pin,name
    for name,pin in core['sources'].items():assert digest(LOADER/name)==pin,name
    for name in ('bridge.bin','CORE.BIN'):assert (BUILD/name).read_bytes()==(REPEAT/name).read_bytes(),name
    assert (CORE_BUILD/'CORE.BIN').read_bytes()==(CORE_REPEAT/'CORE.BIN').read_bytes()
    assert digest(BUILD/'CORE.BIN')==CORE_HASH and digest(CANDIDATE/'candidate.bin')==FW_HASH
    assert digest(CORE_BUILD/'CORE.BIN')==CORE_HASH
    assert (CANDIDATE/'candidate.bin').read_bytes()==(HERE/'candidates/repeat/candidate.bin').read_bytes()
    reports={}
    for name,relative,verifier in [
        ('patch','patch-final.json','audit_patch.py'),
        ('loader','native-final-b/report.json','verify_native.py'),
        ('GUI','gui-final/checks.json','verify_gui.py'),
        ('repaint','repaint-final/checks.json','verify_repaint.py'),
        ('updater','updater-final/checks.json','verify_updater.py'),
        ('JPEG','jpeg-final.json','verify_flow.py'),
        ('responsive','responsive-final/checks.json','verify_responsive.py'),
        ('input','input-final/checks.json','verify_input.py')]:
        path=EVIDENCE/relative;data=json.loads(path.read_text())
        assert data['status']=='passed',name
        if 'candidate_sha256' in data:assert data['candidate_sha256']==FW_HASH,name
        if 'firmware_sha256' in data:assert data['firmware_sha256']==FW_HASH,name
        if 'core_sha256' in data:assert data['core_sha256']==CORE_HASH,name
        if 'verifier_sha256' in data:assert data['verifier_sha256']==digest(HERE/verifier),name
        reports[name]={'path':'evidence/'+relative,'sha256':digest(path)}
    assert json.loads((EVIDENCE/'native-final-b/report.json').read_text())['cases']==34
    inputs=json.loads((EVIDENCE/'input-final/checks.json').read_text())
    assert inputs['old_binary_negative_control'] and inputs['native_receiver']
    gui=json.loads((EVIDENCE/'gui-final/checks.json').read_text())
    assert len(gui['navigation'])==3 and len(gui['catalogues'])==7 and gui['legacy_core_compatible']
    old=(LOADER/'releases/C2-EXSPARK-LOADER-V1.1/Firmware/firmware.bin').read_bytes()
    new=(CANDIDATE/'candidate.bin').read_bytes()
    hooks=(0x4555c,0x45598,0x9644c,0x96458,0x98350,0x9835c,0x9b810,0x9b81c,
           0x9add8,0x9ade8,0x9adfc,0x9afd4,0x9b364)
    spans=[(0,96),(0x86d94-0x10000+96,0x88f20-0x10000+96)]
    spans += [(a-0x10000+96,a-0x10000+100) for a in hooks]
    changed=[i for i,(a,b) in enumerate(zip(old,new)) if a!=b]
    assert len(old)==len(new) and all(any(a<=i<b for a,b in spans) for i in changed)
    previous=(LOADER/'fw-v1.4.1/candidates/final/candidate.bin').read_bytes()
    assert digest(LOADER/'fw-v1.4.1/candidates/final/candidate.bin')=='629a1535ae5cd47a59e15d13cc741447ab723c97058e2a4cdae8f3ef7998691a'
    previous_spans=[(0,96),(0x86d94-0x10000+96,0x88f20-0x10000+96),
                    (0x9afd4-0x10000+96,0x9afd8-0x10000+96),
                    (0x9b364-0x10000+96,0x9b368-0x10000+96)]
    delta=[i for i,(a,b) in enumerate(zip(previous,new)) if a!=b]
    assert len(previous)==len(new) and all(any(a<=i<b for a,b in previous_spans) for i in delta)
    pair={'firmware_version':'1.4.2','firmware_sha256':FW_HASH,'core_version':'0.2.1','core_sha256':CORE_HASH,
          'validation':'offline only; no camera observations for this pair','interface_ABI':1}
    # Companion metadata identifies each final/repeat build by both components.
    for folder in (BUILD,REPEAT):
        path=folder/'PAIR.json'
        text=json.dumps(pair,indent=2)+'\n'
        if path.exists():assert path.read_text()==text
        else:path.write_text(text,encoding='utf-8')
    def copy(src,dest):
        target=OUT/dest;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,target)
    copy(CANDIDATE/'candidate.bin','Firmware/firmware.bin')
    copy(BUILD/'CORE.BIN','card/EXSPARK/CORE/CORE.BIN')
    (OUT/'card/EXSPARK/SCRIPTS').mkdir(parents=True)
    v1=LOADER/'releases/C2-EXSPARK-LOADER-V1'
    copy(v1/'trigger/P7100009.JPG','trigger/P7100009.JPG')
    copy(v1/'stock-original-v973u-75.bin','stock-original-v973u-75.bin')
    copy(CANDIDATE/'patch-map.json','patch-map.json')
    (OUT/'component-delta.json').write_text(json.dumps({
        'previous_firmware_version':'1.4.1','previous_firmware_sha256':sha256(previous).hexdigest(),
        **pair,'core_binary_identical':True,'changed_package_bytes':len(delta),
        'spans':[{'package_start':hex(a),'package_end_exclusive':hex(b),
            'previous_sha256':sha256(previous[a:b]).hexdigest(),
            'candidate_sha256':sha256(new[a:b]).hexdigest()}
            for a,b in previous_spans],
        'reason':'SUM, existing DPOF payload, new class-E dispatch CALL, existing UP/DOWN CALL retargeted to relocated handler',
        'all_other_bytes_identical':True},indent=2)+'\n',encoding='utf-8')
    for name in ('README.md','TESTING.md'):copy(HERE/name,name)
    copy(HERE/'verify_package.py','tools/verify_package.py')
    for folder,label in [(BUILD,'build/firmware'),(CORE_BUILD,'build/core')]:
        for p in sorted(folder.iterdir()):
            if p.is_file() and not (folder==CORE_BUILD and p.name=='PAIR.json'):copy(p,label+'/'+p.name)
    (OUT/'build/core/INTEGRATION-PAIR.json').write_text(json.dumps({**pair,
        'core_build_provenance':'Exact preserved Core V0.2.1 build; no rebuild or source change'},indent=2)+'\n',encoding='utf-8')
    for folder in (HERE,LOADER/'core-v0.2.1'):
        for p in sorted(folder.iterdir()):
            if p.is_file() and p.suffix in ('.py','.c','.h','.S','.ld','.md'):
                copy(p,'source/'+folder.name+'/'+p.name)
    for name in ('preserve.py','verify_frozen.py','preserve_core011.py','preserve_fw131.py','preserve_v14.py','preserve_v141.py','verify_release.py'):
        copy(LOADER/name,'source/'+name)
    for name in ('fw-v1.3.1.freeze.json','core-v0.1.1.freeze.json','fw-v1.4-core-v0.2.freeze.json','fw-v1.4.1-core-v0.2.1.freeze.json'):
        copy(LOADER/'freezes'/name,'preservation/'+name)
    for folder in ('gui-final','native-final-b','repaint-final','updater-final','responsive-final','input-final'):
        for p in sorted((EVIDENCE/folder).rglob('*')):
            if p.is_file():copy(p,'evidence/'+p.relative_to(EVIDENCE).as_posix())
    for name in ('patch-final.json','jpeg-final.json'):
        copy(EVIDENCE/name,'evidence/'+name)
    copy(LOADER/'work-v0.2.1/evidence/palette-native.json','evidence/palette-native.json')
    work=LOADER/'work-v0.2.1'
    copy(LOADER/'work-v0.2.2/EXS-HARNESS-ISSUES-AND-LIMITATIONS.md','EXS-HARNESS-ISSUES-AND-LIMITATIONS.md')
    copy(work/'EXS-HARNESS-ISSUES-AND-LIMITATIONS.md','evidence/previous-investigation/EXS-HARNESS-ISSUES-AND-LIMITATIONS.md')
    for folder in ('main-loop','palette','palette-disasm'):
        for p in sorted((work/folder).rglob('*')):
            if p.is_file():copy(p,'evidence/'+p.relative_to(work).as_posix())
    for name in ('probe_runtime.py','baseline-runtime.json','baseline-runtime-v2.json','successor-runtime-a.json'):
        copy(work/name,'evidence/previous-investigation/'+name)
    for p in sorted((work/'evidence').glob('failure-*.json')):
        copy(p,'evidence/previous-investigation/'+p.name)
    copy(work/'evidence/responsive-b/responsive.log','evidence/previous-investigation/block-observer-after-translation.log')
    for folder in ('foreground','completion-disasm','completion-tail-disasm','button-call-disasm','mcu-control'):
        for p in sorted((LOADER/'work-v0.2.2'/folder).rglob('*')):
            if p.is_file():copy(p,'evidence/foreground-investigation/'+p.relative_to(LOADER/'work-v0.2.2').as_posix())
    for folder in ('input-a','native-final'):
        for p in sorted((EVIDENCE/folder).rglob('*')):
            if p.is_file():copy(p,'evidence/local-test-corrections/'+p.relative_to(EVIDENCE).as_posix())
    for name in ('fw-v1.4.1-core-v0.2.1-observation-2026-12-10.json',
                 'fw-v1.4.1-core-v0.2.1-one-script-observation-2026-12-10.json'):
        copy(LOADER/'camera-returns'/name,'evidence/camera-returns/'+name)
    copy(LOADER/'camera-returns/fw-v1.4-core-v0.2-observation-2026-12-10.json',
         'evidence/previous-camera-failure.json')
    after=preserved();assert before==after,'A preserved inventory changed during packaging'
    metadata={**pair,'name':NAME,'date':'2026-12-10',
        'status':'offline-validated camera test build; camera test pending',
        'firmware_bytes':len(new),'core_file_bytes':9168,'core_image_bytes':7352,'core_memory_bytes':19800,
        'bridge_bytes':7368,'DPOF_capacity_bytes':8588,'DPOF_remaining_bytes':1220,
        'bridge_growth_from_V1_3_1_bytes':872,'bridge_growth_from_V1_4_bytes':376,'bridge_growth_from_V1_4_1_bytes':32,'bridge_state_bytes':808,'persistent_bridge_RAM_growth_bytes':0,
        'core_allocation_request_bytes':20719,'repeat_build_identical':True,
        'new_hook_sites':[{'address':'0x9afd4','package_offset':'0x8b034','bytes':4,
            'original_target':'0xb6bc8','target':'c2_button','original_delay_slot_unchanged':True}],
        'changed_bytes_from_V1_3_1':len(changed),'changed_bytes_from_V1_4_1':len(delta),
        'changes_from_V1_3_1_only_in_DPOF_declared_hooks_SUM':True,
        'existing_hook_retargeted':[{'address':'0x9b364','bytes':4,'reason':'c2_key moved by 32 bytes; behavior unchanged'}],
        'changes_from_V1_4_1_only_in_DPOF_new_CALL_retargeted_CALL_SUM':True,'core_binary_unchanged_from_V1_4_1':True,
        'native_input_completion_and_old_binary_negative_control':True,
        'loader_cases':34,'GUI_playback_paths':3,'catalogue_cases':7,'catalogue_capacity_per_category':32,
        'catalogue_reads_per_idle_max':1,'render_rows_per_idle_max':16,'physical_read_context':'after core callback returns, leaf tail continuation', 'steady_idle_ticks_tested':600,'scripts_or_features_executed':False,
        'enabled_choices':'RAM only; survive GUI reopen; reset at power cycle',
        'camera_observations':None,'reports':reports,'preservation_before_and_after':before,
        'limits':'Synthetic MCU/card fixtures and scoped stock drawing substitutes; physical keys, scanout, NAND timing and power-loss behavior require camera testing. No forced recovery proof.'}
    (OUT/'release.json').write_text(json.dumps(metadata,indent=2)+'\n',encoding='utf-8')
    files={p.relative_to(OUT).as_posix():{'bytes':p.stat().st_size,'sha256':digest(p)}
           for p in sorted(OUT.rglob('*')) if p.is_file()}
    manifest=OUT/'MANIFEST.json'
    manifest.write_text(json.dumps({'name':NAME,'files':files,
        'empty_directories':['card/EXSPARK/SCRIPTS/']},indent=2)+'\n',encoding='utf-8')
    with zipfile.ZipFile(ARCHIVE,'x',compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(OUT.rglob('*')):
            if p.is_file():z.write(p,p.relative_to(OUT).as_posix())
        z.writestr('card/EXSPARK/SCRIPTS/',b'')
    verify(OUT,ARCHIVE,digest(manifest))
    handoff={**pair,'release':str(OUT.relative_to(ROOT)),'archive':str(ARCHIVE.relative_to(ROOT)),
             'manifest_sha256':digest(manifest),'archive_sha256':digest(ARCHIVE),'status':metadata['status']}
    HANDOFF.write_text(json.dumps(handoff,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(handoff,indent=2))


if __name__=='__main__':main()
