"""Exercise the stock card-update parser, stopping before updater preparation.

The parser, strings and number conversion execute original Global instructions.
Only UI/delay and card-file services are substituted. No hardware is accessed.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "exsharness-full"))
from c2re.actions import action_board, word
from c2re.firmware import load_firmware
from c2re.sparc import NativeBlocks
from exs_cli import run_process, write_json
from unicorn import sparc_const as r


def package(version, revision, *, bad_model=False, corrupt=False):
    fw = load_firmware("global")
    model = "SR974" if bad_model else "SR973"
    line = (f"LENGTH={len(fw.payload)}    {model}   VER={version}  "
            f"DVR={revision}    SUM={sum(fw.payload)}\r\n").encode("ascii")
    if len(line) > 96:
        raise ValueError("Header overflow")
    data = bytearray(line.ljust(96, b" ") + fw.payload)
    if corrupt:
        data[96 + 8192] ^= 1
    return bytes(data)


def execute(version, revision, *, bad_model=False, corrupt=False, firmware=None, input_package=None, loader_flags=0):
    fw = firmware or load_firmware("global")
    data = input_package if input_package is not None else package(version, revision, bad_model=bad_model, corrupt=corrupt)
    board = action_board(fw)
    cpu = board.cpu
    cpu.reg_write(r.UC_SPARC_REG_SP, board.STACK)
    cpu.reg_write(r.UC_SPARC_REG_O7, board.SENTINEL - 8)
    word(board,0x17DD7CC,1);word(board,0x17DD82C,1);word(board,0x17DD97C,1)
    word(board,0x17ef8d0,loader_flags)
    services = {0x29918: "stock indication/MCU service", 0x72CF4: "update screen",
                0x68C68: "screen draw", 0x8E62C: "delay", 0x24A70: "raw filesystem open",
                0x25C40: "raw filesystem read", 0x26A70: "raw filesystem close"}
    runner = NativeBlocks(cpu, (*services, 0x2FA64), board.SENTINEL)
    events = []
    entry = 0x3656C
    started = time.monotonic()
    try:
        for _ in range(80):
            if time.monotonic() - started > 25:
                raise RuntimeError("Parser wall watchdog exceeded")
            hit = runner.run(entry, timeout_us=5_000_000)
            if hit in (board.SENTINEL, 0x2FA64):
                break
            args = [cpu.reg_read(getattr(r, f"UC_SPARC_REG_O{i}")) for i in range(3)]
            caller = cpu.reg_read(r.UC_SPARC_REG_O7)
            value = 0
            if hit == 0x24A70:
                if bytes(cpu.mem_read(args[0],12))!=b"FIRMWAREBIN\0" or args[1]!=0:
                    raise AssertionError(f"Unexpected raw update file open {args}")
                # The actual size helper reads a supplied FAT directory entry.
                word(board, 0x17DD9B8, 0x1780000)
                cpu.mem_write(0x178001C, len(data).to_bytes(4, "little"))
                word(board,0x17E1CC4,0)
            elif hit == 0x25C40:
                if args[:2] != [0x112540C, len(data)]:
                    raise AssertionError(f"Unexpected package read {args}")
                cpu.mem_write(args[0], data)
            events.append({"entry": hex(hit), "service": services[hit],
                           "caller": hex(caller), "args": args, "result": value})
            cpu.reg_write(r.UC_SPARC_REG_O0, value)
            entry = caller + 8
        else:
            raise RuntimeError("Parser service budget exceeded")
        accepted = hit == 0x2FA64
        expected = not (bad_model or corrupt)
        if accepted != expected:
            raise AssertionError(f"Acceptance differs: {version}/{revision}: {accepted}")
        descriptor = struct.unpack(">III", cpu.mem_read(0x1125400, 12))
        if accepted and descriptor != (len(fw.payload), 0x10000, 0x112546C):
            raise AssertionError(f"Unexpected programming descriptor {descriptor}")
        return {"version": version, "revision": revision, "bad_model": bad_model,"loader_flags":hex(loader_flags),
                "corrupt_payload": corrupt, "accepted_to_updater_preparation": accepted,
                "stop": hex(hit), "package_sha256": sha256(data).hexdigest(),
                "descriptor": [hex(x) for x in descriptor], "services": events,
                "elapsed_seconds": time.monotonic() - started}
    finally:
        runner.close()


def child(out):
    cases = [execute("v973u-75", 75), execute("v973u-74", 74),
             execute("v973u-76", 76), execute("v973u-99", 0),
             execute("v973u-75", 75, bad_model=True),
             execute("v973u-75", 75, corrupt=True)]
    result = {"firmware": load_firmware("global").identity(), "cases": cases,
              "scope": "native 0x3656c through pre-0x2fa64 including stock app file wrappers; host UI/raw filesystem services; no hardware/reboot",
              "execution": "Full V3.3 NativeBlocks; native calls/returns; no instruction hooks/counting"}
    write_json(out, result)
    print(f"PASS: {len(cases)} stock update parser cases: {out}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--child", action="store_true")
    args = parser.parse_args()
    if args.child:
        child(args.out)
    else:
        args.out.mkdir(parents=True, exist_ok=False)
        report = {"children": [], "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest()}
        ok = run_process([sys.executable, "-B", str(Path(__file__).resolve()), "--child",
                          "--out", str(args.out.resolve() / "cases.json")], args.out,
                         "parser", report, timeout=90)
        write_json(args.out / "report.json", report)
        print(f"{'PASS' if ok else 'FAIL'}: {args.out / 'report.json'}")
        sys.exit(0 if ok else 1)
