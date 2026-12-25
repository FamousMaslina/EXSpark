"""USER 1.030 application symbols and display submission checks."""
from pathlib import Path
HERE=Path(__file__).resolve().parent
G=0xc00c3000
STOCK = dict(display_submit=0x4002501c, switch_read=0x40026ac0, no_medium=0x40026738, usb_control=0x400267e0,
             filter=0x40027344, resume=0x4007a2c5, transfer=0x40079fa4, status=0x4007a3e8,
             show=0x4007758c, live_resume=0x40076c69, stop_resume=0x40076a32,
             end_resume=0x40076cee, b_busy=0x40056352, b_continue=0x40056346,
             a_busy=0x4005653d, a_continue=0x4005653c, dyn_continue=0x40056cf7,
             play_continue=0x40056712, service=0x4008a59c, wait_resume=0x40026b80,
             job_setup=0x4007235c, tag=0x400717cc, object=0x400717ec,
             allocate=0x40056210, release=0x40056724, dispatch=0x4009caa0,
             driver_resume=0x400a2626, writer=0x40065e68, post_event=0x400271d0,
             state=0xc01222a8, arena=0xc0900000, owner=0xc00c4cbc, frame=0xc023ab00,
             idle_table=0x40841928, idle_dispatch=0x4004ace4, idle_cleanup=0x4004af2c,
             key_matrix=0xc00c5574, static_base=G, param_get=0x400252b0,
             queue_read=0x400a508c, timer_count=0x20000464, hold_ticks=2400000)


def present_source():
    # Expand two fixed 32-word rows. No loop over individual bytes in the
    # common case, and no store into a word that acquired stock pixels.
    check,fill=[],[]
    for i in range(32):
        check.extend(["ldl 1",f"ldnl {i}",f"cj .zero{i}",
                      "ldl 1",f"ldnl {i}","ldl 2",f"ldnl {i}","sub",
                      f"cj .ok{i}","j .defer",f".zero{i}:","ldc 1","stl 4",f".ok{i}:"])
        fill.extend(["ldl 1",f"ldnl {i}",f"cj .fill{i}",f"j .skip{i}",
                     f".fill{i}:","ldl 2",f"ldnl {i}","ldl 1",f"stnl {i}",f".skip{i}:"])
    return (HERE/"present.s").read_text().replace("@CHECK@","\n".join(check)).replace("@FILL@","\n".join(fill))
