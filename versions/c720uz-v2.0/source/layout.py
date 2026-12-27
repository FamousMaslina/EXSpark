from pathlib import Path
import struct
HERE=Path(__file__).resolve().parent
TIMER_HZ=3000000
G = 0xc00c3000
EXT = 0x400b0000
SWITCHES = {0x40041d53:"61242d2698", 0x40041dcf:"61242c2e9c",
            0x40041e60:"61242c259b", 0x40041f9e:"61242b219d"}
STOCK = dict(format_sv=0x40066b88,image_index=0xc01223c8,number_resume=0x40066ba9,
             play_coords=0x400365e7,play_check=0x400365e5,play_three=0x40036624,
             play_draw=0x40036640,format_digits=0x40068130,jpeg_resume=0x400654bb,
             display_submit=0x4002501c, switch_read=0x40026ac0, no_medium=0x40026738, usb_control=0x400267e0,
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
             queue_read=0x400a508c, timer_count=0x20000464, hold_ticks=TIMER_HZ, bulb_limit=60*TIMER_HZ, native_ok=0x40043780, menu_wait=0x4004bfaa,
             menu_event=0x4004bfb0, shortcut_entry=0x4004c00c, jpeg_worker=0x40065ae8,
             matrix=0x40094a8c, wb_result=0x400775a0, preview_resume=0x4007707d,
             tag_value=0x400797dc, count_resume=0x4009fe71,
             mf_post=0x400a50a0, mf_position=0x4005e60c, mf_select=0x4006f9d0,
             lens_loop=0x4005e45f,lens_resume=0x4005e478,lens_wait=0x400a5468,
             release_continue=0x400703e6,crop_resume=0x40077166,check_continue=0x4004cdd8)


def present_source():
    # Expand two fixed 32-word rows. No loop over individual bytes in the
    # common case, and no store into a word that acquired stock pixels.
    check,fill=[],[]
    for i in range(32):
        expand=["ldl 2",f"adc {i}","lbinc","ldc osd_lut","wsub","ldnl 0"]
        check.extend(["ldl 1",f"ldnl {i}",f"cj .zero{i}",
                      "ldl 1",f"ldnl {i}",*expand,"sub",
                      f"cj .ok{i}","j .defer",f".zero{i}:","ldc 1","stl 4",f".ok{i}:"])
        fill.extend(["ldl 1",f"ldnl {i}",f"cj .fill{i}",f"j .skip{i}",
                     f".fill{i}:",*expand,"ldl 1",f"stnl {i}",f".skip{i}:"])
    return (HERE/"present.s").read_text().replace("@CHECK@","\n".join(check)).replace("@FILL@","\n".join(fill))


BAYER8_PROFILE = 0x40846b88

def bayer8_table(data):
    """Expand the default profile selected by the native 0x40072764 path.

    The capture ASIC receives seven words via 0x400A21FE..0x400A222E.
    Inputs are ADC codes on CAMAD[11:2]. Infer integer truncation within
    each segment. Only the JPEG input changes, after successful RAW close.
    """
    base=0x40800000
    off=BAYER8_PROFILE-base
    assert 0<=off<=len(data)-28
    record=data[off:off+28]
    assert struct.unpack('<7I',record)==(0x02000100,0x0fff0800,0,0,0xffc06040,0,0x3456)
    edges=struct.unpack_from('<4H',record)
    levels=record[16:20]
    slopes=struct.unpack_from('<I',record,24)[0]
    table=bytearray()
    start=level=0
    for i,edge in enumerate(edges):
        stop=(edge+3)//4
        shift=6-((slopes>>(4*i))&15)
        assert 0<=shift<=3 and start<stop<=1024
        table.extend(level+((x-start)>>shift) for x in range(start,stop))
        assert table[-1]==levels[i]-(i<3)
        start,level=stop,levels[i]
    assert len(table)==1024 and set(table)==set(range(256))
    return bytes(table)
