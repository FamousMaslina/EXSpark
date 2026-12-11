"""Check candidate acceptance, native modeled programming and stock restoration.

Reuses frozen Full V3.3 without editing it. No hardware or card is accessed.
"""
import argparse
from dataclasses import replace
from hashlib import sha256
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"exsharness-full"))
from c2re.firmware import load_firmware,read_update
from c2re.update_checks import checksum_gate,native_update,synthetic_nor
from exs_cli import run_process,write_json
from audit_updater import execute


def verify(candidate,out):
    stock=load_firmware("global")
    package,payload,*_=read_update(candidate)
    custom=replace(stock,path=candidate,package=package,payload=payload)
    # Mandatory base check is load_firmware above. This custom object labels
    # a tested derivative, not a second accepted stock input identity.
    forward=execute("v973u-75",75,firmware=stock,input_package=package)
    restore_gate=execute("v973u-75",75,firmware=custom,input_package=stock.package)
    resident_gates=[execute("v973u-75",75,firmware=custom,input_package=stock.package,
        loader_flags=f) for f in (0xdeadbee8,0xdeadbeea,0x10)]
    gates=[checksum_gate(custom,corrupt=bad) for bad in (False,True)]
    original=synthetic_nor()
    updated,program=native_update(custom,original)
    restored,restore=native_update(stock,updated)
    if restored[0x10000:0x10000+len(stock.payload)]!=stock.payload:
        raise AssertionError("Restored application differs from exact Global stock")
    report={"candidate_sha256":sha256(package).hexdigest(),"stock":stock.identity(),
            "candidate_parser_on_stock":forward,"stock_restore_parser_on_candidate":restore_gate,
            "stock_restore_parser_with_poisoned_resident_pointer":resident_gates,
            "checksum_controls":gates,"native_candidate_programming":program,
            "native_stock_restoration":restore,"status":"passed",
            "scope":"stock parser with UI/file substitutions; original RAM worker on modeled NOR; no cold boot, physical programming or recovery guarantee"}
    write_json(out,report)
    print(f"PASS candidate update and exact-stock restoration: {out}")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--candidate",type=Path,required=True);p.add_argument("--out",type=Path,required=True)
    p.add_argument("--child",action="store_true");a=p.parse_args()
    if a.child:verify(a.candidate.resolve(),a.out)
    else:
        a.out.mkdir(parents=True,exist_ok=False)
        report={"status":"running","candidate_sha256":sha256(a.candidate.read_bytes()).hexdigest()}
        try:
            text=run_process([sys.executable,"-B",Path(__file__).resolve(),"--child","--candidate",a.candidate.resolve(),
                              "--out",a.out.resolve()/"checks.json"],a.out,"updater",report,timeout=120)
            report["status"]="passed";print(text.strip())
        finally:write_json(a.out/"report.json",report)
