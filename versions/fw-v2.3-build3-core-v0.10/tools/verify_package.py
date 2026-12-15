"""Standalone file, empty-directory and ZIP byte verification; read only."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import zipfile


def verify(folder,archive=None,pin=None):
    folder=Path(folder).resolve();manifest=folder/'MANIFEST.json'
    digest=sha256(manifest.read_bytes()).hexdigest()
    if pin and digest!=pin:raise ValueError('Manifest differs from handoff pin')
    data=json.loads(manifest.read_text());expected=data['files']
    files={p.relative_to(folder).as_posix():p for p in folder.rglob('*') if p.is_file() and p!=manifest}
    if set(files)!=set(expected):raise ValueError('Release file inventory differs')
    for name,p in files.items():
        if p.stat().st_size!=expected[name]['bytes'] or sha256(p.read_bytes()).hexdigest()!=expected[name]['sha256']:
            raise ValueError('File differs: '+name)
    directories=set(data.get('empty_directories',[]))
    actual_empty={p.relative_to(folder).as_posix()+'/' for p in folder.rglob('*') if p.is_dir() and not any(p.iterdir())}
    if actual_empty!=directories:raise ValueError('Unexpected or missing empty directories')
    for name in directories:
        p=folder/name
        if not name.endswith('/') or not p.is_dir() or any(p.iterdir()):raise ValueError('Empty directory differs: '+name)
    if archive:
        with zipfile.ZipFile(archive) as z:
            all_files={**files,'MANIFEST.json':manifest}
            if len(z.namelist())!=len(all_files)+len(directories) or set(z.namelist())!=set(all_files)|directories:
                raise ValueError('ZIP inventory differs')
            for name,p in all_files.items():
                if z.read(name)!=p.read_bytes():raise ValueError('ZIP file differs: '+name)
            for name in directories:
                if not z.getinfo(name).is_dir() or z.read(name):raise ValueError('ZIP directory differs: '+name)
    result={'status':'passed','files':len(files),'empty_directories':sorted(directories),
            'manifest_sha256':digest,'zip_verified':bool(archive)}
    print(json.dumps(result,indent=2));return result


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--release',type=Path,required=True)
    p.add_argument('--archive',type=Path);p.add_argument('--manifest-sha256');a=p.parse_args()
    verify(a.release,a.archive,a.manifest_sha256)
