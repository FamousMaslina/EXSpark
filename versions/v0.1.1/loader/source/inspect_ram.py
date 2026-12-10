"""Read-only camera capture inspection and stock address-materialization scan."""
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys
import zipfile

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'exsharness-full'))
from c2re.firmware import load_firmware


def materialized(fw):
    found = []
    for off in range(0, len(fw.payload) - 16, 4):
        site = 0x10000 + off
        w = int.from_bytes(fw.payload[off:off+4], 'big')
        if w >> 30 or (w >> 22) & 7 != 4:
            continue
        rd = (w >> 25) & 31
        value = (w & 0x3fffff) << 10
        for delta in (4, 8, 12, 16):
            x = int.from_bytes(fw.payload[off+delta:off+delta+4], 'big')
            if not x & (1 << 13) or (x >> 14) & 31 != rd:
                continue
            imm = x & 8191
            if imm & 4096:
                imm -= 8192
            op, op3 = x >> 30, (x >> 19) & 63
            if op == 3 or op == 2 and op3 == 0:
                address = (value + imm) & 0xffffffff
            elif op == 2 and op3 == 2:
                address = value | (imm & 0xffffffff)
            else:
                continue
            found.append({'site': hex(site), 'consumer': hex(site+delta),
                          'address': hex(address), 'op': op, 'op3': op3})
    return found


def main():
    out = Path(__file__).resolve().parent / 'evidence' / 'ram-inspection.json'
    assert not out.exists()
    source = ROOT / 'c2-sdram8m-chunked-update/camera-returns/camera-run-2026-12-09-ch16-3c6d02b4.zip'
    with zipfile.ZipFile(source) as z:
        entries = [(p.filename, p.file_size) for p in z.infolist()]
        name, = [p.filename for p in z.infolist() if p.filename.upper().endswith('/SDRAM.BIN') or p.filename.upper() == 'SDRAM.BIN']
        ram = z.read(name)
    assert len(ram) == 0x800000
    assert sha256(ram).hexdigest() == 'bb09aa6758839f6b948ec1b00ffae7577e059f32b6f985b5ef6236e122cede90'
    fw = load_firmware('global')
    refs = materialized(fw)
    high = [p for p in refs if 0x17f3400 <= int(p['address'], 16) < 0x1800000]
    stack_frames = []
    for off in range(0, len(fw.payload)-3, 4):
        w = int.from_bytes(fw.payload[off:off+4], 'big')
        if w >> 30 == 2 and (w >> 19) & 63 == 0x3c and w & 8192:
            imm = w & 8191
            if imm & 4096:
                imm -= 8192
            if imm < -1024:
                stack_frames.append({'site': hex(off+0x10000), 'bytes': -imm})
    report = {'stock': fw.identity(), 'archive_sha256': sha256(source.read_bytes()).hexdigest(),
              'entries': entries, 'ram_sha256': sha256(ram).hexdigest(),
              'high_ram_materializations': high, 'large_immediate_save_frames': stack_frames,
              'ram_high_pages': [{'address': hex(0x17f3000+o),
                  'nonzero': sum(x != 0 for x in ram[0x7f3000+o:0x7f3000+o+256]),
                  'sha256': sha256(ram[0x7f3000+o:0x7f3000+o+256]).hexdigest()}
                  for o in range(0, 0xd000, 256)],
              'all_materializations': refs,
              'limits': 'Static address candidates include data decoded as instructions. Chunked dump is time-skewed; zero bytes do not prove RAM ownership.'}
    out.write_text(json.dumps(report, indent=2)+'\n', encoding='utf-8')
    print(json.dumps({k:report[k] for k in ('ram_sha256','high_ram_materializations','large_immediate_save_frames')}, indent=2))


if __name__ == '__main__':
    main()
