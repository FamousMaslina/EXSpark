"""Build the released Z2 application with a separately supplied factory BIN."""
from pathlib import Path
import struct,sys,subprocess,json
from hashlib import sha256
from zlib import crc32
import raw,shared
HERE=Path(__file__).resolve().parent
STOCK="a9af26e5e70f9c1ccf86136de4423b3d159a8fa609e6e0780c8e69042125c9c2"
if not __debug__:raise RuntimeError("Run with assertions enabled")
if len(sys.argv)!=3:raise SystemExit("python -B rebuild.py FACTORY.BIN NEW_OUTPUT_FOLDER")
OUT=Path(sys.argv[2]).resolve()
def digest(b):return sha256(b).hexdigest()
def run(*args):return subprocess.check_output(args,cwd=OUT,text=True)
def word(n):return struct.pack('<I',n)
def build():
    if not __debug__:raise RuntimeError('Assertions required')
    stock=Path(sys.argv[1]).read_bytes()
    assert digest(stock)==STOCK, 'Expected the original DiMAGE Z2 1.02 BIN'
    pair=json.loads((HERE.parent/'release.json').read_bytes())
    core=shared.assemble()
    assert digest(core)==pair['core']['sha256']
    OUT.mkdir(parents=True,exist_ok=False)
    (OUT/'CORE.BIN').write_bytes(core)
    for i in range(2):(OUT/f'Z2PREF{i}.CFG').write_bytes(shared.config(i))
    profile=shared.profile()
    assert len(profile)<=1024
    (OUT/'profile.h').write_text(f'#define GUI_LEN {len(profile)}u\n#define GUI_CRC {crc32(profile)}u\n')
    gcc='arm-none-eabi-gcc'
    flags=['-march=armv4t','-marm','-Os','-ffreestanding','-fno-builtin','-fno-strict-aliasing',
           '-Wall','-Wextra','-Werror','-fstack-usage','-I.',f'-I{HERE}']
    files=['raw.S','hooks.S','storage.c','ui.c','exif.c','write.S','memory.c','exposure.c']
    for src in files:run(gcc,*flags,'-c',str(HERE/src))
    run(gcc,*flags,'-nostdlib','-T'+str(HERE/'z2.ld'),'-Wl,-Map=z2.map',*(Path(f).stem+'.o' for f in files),'-lgcc','-o','z2.elf')
    run('arm-none-eabi-objcopy','-O','binary','-j','.exs','z2.elf','extension.bin')
    (OUT/'z2.asm').write_text(run('arm-none-eabi-objdump','-d','z2.elf'))
    symbols={name:int(pc,16) for pc,t,name in (r.split() for r in run('arm-none-eabi-nm','z2.elf').splitlines() if len(r.split())==3)}
    assert not run('arm-none-eabi-nm','-u','z2.elf').strip()
    payload=bytearray(stock[96:])
    changes={}
    def patch(pc,old,new):
        off=pc-0x10000
        assert pc%4==0 and len(old)==len(new)==4 and payload[off:off+4]==old and hex(pc) not in changes,hex(pc)
        assert 0x80000<=pc<0x180000
        changes[hex(pc)]=[old.hex(),new.hex()]
        payload[off:off+4]=new
    def branch(pc,dest):
        delta=dest-pc-8
        assert delta%4==0 and abs(delta)<0x2000000
        return word(0xeb000000|(delta//4&0xffffff))
    def calls(orig,name,sites):
        for pc in sites:patch(pc,branch(pc,orig),branch(pc,symbols[name]))
    raw.apply(patch,symbols)
    calls(0xe7b50,'raw_write_hook',[0x1288cc,0x1288f4])
    calls(0xcb530,'rtc_hook',[0x14dc0c,0x160eb8])
    calls(0x16cd34,'keys',[0xde230])
    calls(0x16bd74,'flash_key',[0xde218])
    calls(0x16daf0,'vertical',[0xde248])
    assert struct.unpack_from('<5I',stock,0x1c2cf8-0xffa0)==(0x72,0x25,5,14,0x1fd99f0)
    assert struct.unpack_from('<5I',stock,0x1f1fd4-0xffa0)==(0x1bca84,0x1bc8f4,0x1bc930,0x1bc994,0x1bca98)
    calls(0x1530bc,'key_choice_hook',[0x140b24])
    calls(0x1530d0,'key_list',[0xecacc])
    calls(0x1530d0,'key_label',[0xf7fdc])
    calls(0xf73ec,'key_border',[0xf8048])
    calls(0x15333c,'key_set_hook',[0x163f4c])
    patch(0x163f78,word(0xe3a01004),branch(0x163f78,symbols['key_count']))
    calls(0x11a20c,'refresh',[0x118a28])
    calls(0x15bd0,'live_tick',[0x10d7d0])
    calls(0x9656c,'fixed_hook',[0x924ec,0x93644,0x93b8c,0x94750,0x94c30,0x9546c,0x96098,0x9629c,
                                0x968fc,0x99d90,0x99dbc,0x99e38,0x9a30c,0x9af7c,0x9af94,0x9d4a8,0x1296d4])
    calls(0x965c8,'tag_hook',[0x896d0,0x8db78])
    calls(0x939f8,'max_hook',[0x92524,0x92de0,0x92f90,0x9367c,0x954a4])
    calls(0x939d0,'max2_hook',[0x92654,0x92ba8,0x937d8,0x94300,0x95600])
    calls(0x93a68,'max_a_hook',[0x9477c])
    calls(0x94560,'auto_a',[0x948c8])
    calls(0x931c4,'frame_hook',[0x9aa6c])
    calls(0x963e4,'meter_hook',[0x93298])
    for pc,expected,sym in [(0x8b01c,0xe588123c,'selector'),(0x8b6b0,0xe588123c,'selector'),
        (0x926bc,0xe1a00005,'auto_p'),(0x95668,0xe1a00005,'auto_p'),(0x93e2c,0xe1a07001,'auto_s'),
        (0x93840,0xe1a00004,'auto_return'),(0x1254e8,0xe59f1558,'stream_end'),
        (0x12555c,0xe59f04e8,'stream_size'),(0x12580c,0xe59f1244,'still_end'),(0x1258a0,0xe59f11b4,'still_size')]:
        patch(pc,word(expected),branch(pc,symbols[sym]))
    # Date dialog only after the two playback updater exclusions.
    patch(0x16f0b4,word(0xe3a0100b),branch(0x16f0b4,symbols['play_date']))
    assert 0x10000+len(payload)==0x1f3248
    payload+=(OUT/'extension.bin').read_bytes()
    header=stock[:96].replace(b'1978952',str(len(payload)).encode()).replace(b'213635335',str(sum(payload)).encode())
    image=header+payload
    assert len(header)==96 and len(image)<=0x1e8000 and 0x10000+len(payload)<=0x1f7ffc
    assert all(pc in [int(k,16) for k in changes] for pc in range(0x10000,0x1f3248,4)
               if image[pc-0xffa0:pc-0xff9c]!=stock[pc-0xffa0:pc-0xff9c])
    assert image[0x180000-0xffa0:len(stock)]==stock[0x180000-0xffa0:]
    assert changes==json.loads((HERE.parent/'patch-map.json').read_bytes())
    assert digest(image)==pair['firmware']['sha256']
    (OUT/'FIRMWARE.BIN').write_bytes(image)
    print('Z2 V1.1',digest(image),'Core V1.5',digest(core))

if __name__=='__main__':build()
