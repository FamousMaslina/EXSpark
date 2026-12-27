"""Rebuild the V1.3.1 card file from the released V1.3 C-2 program and GUI3 source."""
from pathlib import Path
import hashlib
import bundle
here=Path(__file__).resolve().parent
old=(here.parents[1]/'core-v1.3/card/EXSPARK/CORE/CORE.BIN').read_bytes()
assert hashlib.sha256(old).hexdigest()=='7bb8a15043e6a8047b944db8c8883dc269ae08b22292dabc220859294ea0994b'
abi,offset,size,_=bundle.inspect(old)[bundle.C2]
core=bundle.assemble([(bundle.GUI,3,bundle.program()),(bundle.C2,abi,old[offset:offset+size])])
assert core==(here.parent/'card/EXSPARK/CORE/CORE.BIN').read_bytes()
assert hashlib.sha256(core).hexdigest()=='4588c56d26c9d5c3e1e17b925d11b6ffda14fc10b086b7d7f598e7010b110237'
for i in [0,1]:
    assert bundle.config(i)==(here.parent/f'card/C720{i}.CFG').read_bytes()
print(bundle.summary(core))
