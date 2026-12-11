"""Independent exact Core delta, repeat-build, CRC, source and firmware audit."""
from hashlib import sha256
import json
from pathlib import Path
import zlib

HERE=Path(__file__).resolve().parent
L=HERE.parent
old=(L/'core-v0.2.1/build/final/CORE.BIN').read_bytes()
build=L/'core-v0.2.2/build/final'
new=(build/'CORE.BIN').read_bytes()
assert sha256(old).hexdigest()=='3f7cf662e6a09bd89bd4c80ac751a7ed3d717b4844ad5c2b79d4d5eff32a7bcd'
assert sha256(new).hexdigest()=='796618c3092f5d23f864e5d5463fcd096a4b873fd9b9dc150ee70b1a846e4a2d'
assert new==(L/'core-v0.2.2/build/repeat/CORE.BIN').read_bytes()
assert len(old)==len(new)==9168
assert old[:68]==new[:68] and old[76:80]==new[76:80]
assert int.from_bytes(new[68:72],'big')==zlib.crc32(new[80:])
assert int.from_bytes(new[72:76],'big')==zlib.crc32(new[:72])
assert new[0x7bc:0x7c0]==bytes.fromhex('80a6600c')
assert old[0x7bc:0x7c0]==bytes.fromhex('80a6600b')
assert old[0x1ad0:0x1ae4]==b'EXSPARK CORE V0.2.1\0'
assert new[0x1ad0:0x1ae4]==b'EXSPARK CORE V0.2.2\0'
allowed=[(68,76),(0x7bc,0x7c0),(0x1ad0,0x1ae4)]
changed=[i for i,(a,b) in enumerate(zip(old,new)) if a!=b]
assert len(changed)==10 and all(any(a<=i<b for a,b in allowed) for i in changed)
image=int.from_bytes(new[48:52],'big')
assert old[80+image:]==new[80+image:],'Relocations changed'
for name in ('catalog.c','catalog.h','core.ld','make_font.py'):
    previous=(L/'core-v0.2.1'/name).read_text()
    # Reference the paired firmware's ABI header in successor sources.
    expected=previous.replace('../fw-v1.4.1/abi.h','../fw-v1.4.2/abi.h')
    # Text comparison explicitly permits Windows newline normalization only.
    assert expected==(L/'core-v0.2.2'/name).read_text(),name
assert (L/'fw-v1.4.1/abi.h').read_text().replace('/* V1.4.1:','/* V1.4.2:')==(
    L/'fw-v1.4.2/abi.h').read_text(),'ABI changed beyond its historical version comment'
config=json.loads((build/'build.json').read_text())
for name,pin in config['sources'].items():assert sha256((L/name).read_bytes()).hexdigest()==pin,name
firmware=L/'fw-v1.4.2/candidates/final/candidate.bin'
assert sha256(firmware.read_bytes()).hexdigest()=='0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070'
report={'status':'passed','firmware_version':'1.4.2','firmware_sha256':sha256(firmware.read_bytes()).hexdigest(),
        'core_version':'0.2.2','core_sha256':sha256(new).hexdigest(),
        'previous_core_version':'0.2.1','previous_core_sha256':sha256(old).hexdigest(),
        'changed_file_bytes':len(changed),'repeat_build_identical':True,
        'relocations_and_memory_layout_unchanged':True,'firmware_unchanged':True,
        'patches':[{'file_offset':hex(a),'bytes':b-a,
            'image_offset':hex(a-80) if a>=80 else None,
            'old_hex':old[a:b].hex(),'new_hex':new[a:b].hex(),
            'old_sha256':sha256(old[a:b]).hexdigest(),'new_sha256':sha256(new[a:b]).hexdigest(),
            'reason':reason} for (a,b),reason in zip(allowed,(
                'Required body/header CRC bookkeeping','Category comparison EXS_LEFT -> EXS_RIGHT',
                'Core version label'))],
        'everything_outside_listed_spans_identical':True,
        'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest()}
out=HERE/'evidence/core-delta.json'
with out.open('x',encoding='utf-8') as f:f.write(json.dumps(report,indent=2)+'\n')
print('PASS exact 10-byte Core delta; firmware and memory layout unchanged')
