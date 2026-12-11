"""Measure native GUI work and exercise the real NAND driver under the core.

Block observations count translated block instructions approximately. Execution
remains uncounted, without instruction hooks. No physical timing claim.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys
import time

HERE=Path(__file__).resolve().parent
LOADER=HERE.parent
from verify_native import Machine,NativeBlocks,SENTINEL,r
from c2re.firmware import load_firmware
from c2re.smartmedia import CardImage,NativeCard
from unicorn import UC_HOOK_BLOCK,UC_PROT_READ,UC_PROT_EXEC


def load(m):
    m.view()
    for _ in range(32):
        m.idle()
        if m.word(0x17ef8d0)&8:return
    raise AssertionError('Core did not load')


def send(m,key):
    m.cpu.mem_write(0x17c0000,bytes((0,0,14,key)))
    return m.call(m.syms['c2_receive'],(0x17c0000,0))


def main(build,core_build,firmware,out,native):
    core=(core_build/'CORE.BIN').read_bytes()
    m=Machine(build,firmware,'runtime-probe',core)
    result={'firmware_sha256':sha256(firmware.read_bytes()).hexdigest(),
            'core_sha256':sha256(core).hexdigest(),'scope':__doc__}
    card=None
    try:
        counts=[0,0]
        def block(_cpu,_address,size,_data):counts[0]+=1;counts[1]+=size//4
        hook=m.cpu.hook_add(UC_HOOK_BLOCK,block)
        load(m)
        samples=[]
        for label,call in [('MENU',lambda:send(m,1)),*[(f'idle-{i}',m.idle) for i in range(100)]]:
            counts[:]=[0,0];before=time.perf_counter();call()
            samples.append({'label':label,'blocks':counts[0],'approx_instructions':counts[1],
                            'host_seconds':time.perf_counter()-before})
        m.cpu.hook_del(hook);result['work']=samples
        if native:
            # Start a complete modeled NAND transaction under the exact running
            # core. Keep Full's storage globals, and copy only playback/heap
            # state; arithmetic boundaries retain the existing positive contract.
            disk=bytearray(m.disk[:64000*512]);struct.pack_into('<I',disk,32,64000)
            print('Preparing initialized 32 MiB logical-to-NAND fixture',flush=True)
            card=NativeCard(load_firmware('global'),CardImage(disk,identifier=bytes.fromhex('ec75')))
            board=card.board;c=board.cpu
            card.runner.close() # This CPU must have only the active runner's stop hooks.
            c.mem_protect(0x10000,(len(board.firmware.payload)+4095)&~4095,7)
            c.mem_write(0x10000,firmware.read_bytes()[96:])
            c.mem_protect(0x10000,(len(board.firmware.payload)+4095)&~4095,UC_PROT_READ|UC_PROT_EXEC)
            for start,end in ((0x1000000,0x100ac80),(0x17dd670,0x17dddf4),
                              (0x17ef8d0,0x17ef8d4),(0x17f34a0,0x17faca0)):
                c.mem_write(start,bytes(m.cpu.mem_read(start,end-start)))
            for address in (0x17ee180,0x17e1cec):c.mem_write(address,struct.pack('>I',0xffffffff))
            c.mem_write(0x17f078c,b'\x01')
            # Reopen the menu on the initialized original core, resetting its
            # catalogue to exercise the very first sector read at full depth.
            symbols={p[2]:int(p[0],16) for line in (core_build/'core.symbols.txt').read_text().splitlines()
                     if len(p:=line.split())==3}
            base=m.state()+888
            services={a for a in m.runner.addresses if a!=0x1d65c}
            m.runner.close();m.cpu=c
            m.runner=NativeBlocks(c,(*services,*card.arithmetic,card.RECOVERY,0x16274),SENTINEL)
            def arithmetic(args):
                left,right=args[:2]
                assert 0<=left<=0x7fffffff and 1<=right<=0x7fffffff
                return left//right
            m.extra_services={address:(lambda args,kind=kind:args[0]%args[1] if kind=='mod' else arithmetic(args))
                              for address,kind in card.arithmetic.items()}
            assert m.call(0x20098,(1,0,0x17c1000,1))==1
            assert bytes(c.mem_read(0x17c1000,512))==bytes(disk[:512])
            result['direct_stock_sector_control']='passed, same initialized board and arithmetic boundaries'
            # Direct INIT/BIND/OPEN retains the real loader's resident state;
            # no host edits of catalogue state are used.
            for event in (1,8,2):m.call(m.syms['c2_core'],(event,))
            send(m,1);before=board.card.read_count
            m.started=time.monotonic()
            for i in range(256):
                m.idle()
                if board.card.read_count>before:break
            assert board.card.read_count>before,'No native NAND transaction'
            result['native_NAND']={'status':'passed','page_bytes':board.card.read_count-before,
                'transactions':board.card.transactions,'substitutions':'positive divscc arithmetic only',
                'board':board.summary()}
        result['status']='passed'
    except Exception as exc:
        result['status']='failed';result['error']=str(exc)
        if card:result['board_fault']=card.board.fault;result['native_NAND_bytes']=card.board.card.read_count
        raise
    finally:
        out.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
        m.runner.close()
        if card:card.close()


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('build','core-build','firmware','out'):p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--native',action='store_true');a=p.parse_args()
    main(a.build.resolve(),a.core_build.resolve(),a.firmware.resolve(),a.out.resolve(),a.native)
