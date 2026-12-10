"""Read-only standalone release inventory verification. No harness required."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import zipfile


def verify(folder,archive=None,manifest_sha256=None):
    folder=folder.resolve();manifest=folder/'MANIFEST.json'
    actual=sha256(manifest.read_bytes()).hexdigest()
    if manifest_sha256 and actual!=manifest_sha256:raise ValueError('Manifest differs from independent handoff')
    v=json.loads(manifest.read_text());expected=v['files']
    files={p.relative_to(folder).as_posix():p for p in folder.rglob('*') if p.is_file() and p!=manifest}
    if set(files)!=set(expected):raise ValueError('Missing/unexpected release files')
    for n,p in files.items():
        if p.stat().st_size!=expected[n]['bytes'] or sha256(p.read_bytes()).hexdigest()!=expected[n]['sha256']:
            raise ValueError('File mismatch: '+n)
    if archive:
        all_files={**files,'MANIFEST.json':manifest}
        with zipfile.ZipFile(archive) as z:
            if len(z.namelist())!=len(all_files) or set(z.namelist())!=set(all_files):raise ValueError('ZIP inventory differs')
            for n,p in all_files.items():
                if z.read(n)!=p.read_bytes():raise ValueError('ZIP bytes differ: '+n)
    result={'status':'passed','files':len(files),'manifest_sha256':actual,'zip_verified':bool(archive)}
    print(json.dumps(result,indent=2));return result


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--release',type=Path,required=True)
    p.add_argument('--archive',type=Path);p.add_argument('--manifest-sha256');a=p.parse_args()
    verify(a.release,a.archive,a.manifest_sha256)
