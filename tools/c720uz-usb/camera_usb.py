"""Windows transport for the C-720UZ V0.2 read-only monitoring protocol."""
from contextlib import contextmanager
import ctypes as ct
from ctypes import wintypes as wt
import os
import re
import struct
import time

BASE, SIZE, PAGE = 0xc0000000, 16 << 20, 8192
PAGES = SIZE // PAGE
TARGET, BUDGET = 0xc0900000, 1 << 20
OWNER = 0xc00c4cbc
OWNER_PAGE = (OWNER-BASE)//PAGE
INQUIRY = bytes.fromhex("120000002400")
INFO, READ = 0, 2


def require(ok, why):
    if not ok:
        raise ValueError(why)


def request(kind, index):
    require(type(kind) is int and kind in (INFO, READ) and type(index) is int and
            0 <= index < (PAGES if kind == READ else 1), "invalid request")
    return struct.pack("<6sBBI", b"\xd7\0EXS\1", kind, 0, index), (PAGE if kind == READ else 64)


def check_request(cmd, length):
    if (cmd, length) == (INQUIRY, 36):
        return
    require(len(cmd) == 12 and request(cmd[6], int.from_bytes(cmd[8:], "little")) == (cmd, length),
            "unsupported command")


class PassThrough(ct.Structure):
    _fields_ = [
        ("length", ct.c_uint16), ("status", ct.c_ubyte), ("path", ct.c_ubyte),
        ("target", ct.c_ubyte), ("lun", ct.c_ubyte), ("cmdlen", ct.c_ubyte),
        ("sense_len", ct.c_ubyte), ("direction", ct.c_ubyte), ("size", ct.c_uint32),
        ("seconds", ct.c_uint32), ("offset", ct.c_size_t), ("sense", ct.c_uint32),
        ("cmd", ct.c_ubyte*16),
    ]


@contextmanager
def quiet_volume(volume):
    """Use a separate FILE_READ_ATTRIBUTES handle on the verified disk for MCN."""
    require(os.name == "nt" and re.fullmatch("[A-Z]:", volume), "expected Windows drive")
    k = ct.WinDLL("kernel32", use_last_error=True)
    k.CreateFileW.argtypes = [wt.LPCWSTR, wt.DWORD, wt.DWORD, ct.c_void_p, wt.DWORD, wt.DWORD, wt.HANDLE]
    k.CreateFileW.restype = wt.HANDLE
    k.DeviceIoControl.argtypes = [wt.HANDLE, wt.DWORD, ct.c_void_p, wt.DWORD, ct.c_void_p,
                                  wt.DWORD, ct.POINTER(wt.DWORD), ct.c_void_p]
    k.DeviceIoControl.restype = wt.BOOL
    k.CloseHandle.argtypes = [wt.HANDLE]
    k.CloseHandle.restype = wt.BOOL

    @contextmanager
    def attributes(path):
        h = k.CreateFileW("\\\\.\\" + path, 0x80, 3, None, 3, 0, None)
        if h == wt.HANDLE(-1).value:
            raise ct.WinError(ct.get_last_error())
        try:
            yield h
        finally:
            k.CloseHandle(h)

    def control(handle, code, payload=b"", size=0):
        result = ct.create_string_buffer(size) if size else None
        count = wt.DWORD()
        if not k.DeviceIoControl(handle, code, payload or None, len(payload), result, size,
                                 ct.byref(count), None):
            raise ct.WinError(ct.get_last_error())
        return result.raw[:count.value] if result is not None else b""

    def camera_number(handle):
        number = control(handle, 0x2d1080, size=12)
        kind, disk, _ = struct.unpack("<III", number)
        desc = control(handle, 0x2d1400, bytes(12), 4096)
        require(kind == 7 and len(desc) >= 32 and desc[10] == 1 and
                struct.unpack_from("<I", desc, 28)[0] == 7, "expected removable USB disk")
        names = [desc[i:].split(b"\0", 1)[0].strip() for i in struct.unpack_from("<III", desc, 12)]
        require(names == [b"OLYMPUS", b"C720UZ", b"1030"], "not the identified Olympus camera")
        return disk

    with attributes(volume) as drive:
        number = camera_number(drive)
        with attributes(f"PhysicalDrive{number}") as disk:
            require(camera_number(disk) == number, "different device")
            # IOCTL_STORAGE_MCN_CONTROL affects this Windows device only. No registry edit.
            control(disk, 0x2d0944, b"\x01")
            try:
                yield
            finally:
                # The driver also releases this request on file object cleanup.
                try:
                    control(disk, 0x2d0944, b"\x00")
                except OSError as exc:
                    print("MCN release on handle close:", exc)


@contextmanager
def camera(volume):
    require(os.name == "nt" and re.fullmatch("[A-Z]:", volume), "specify a Windows camera drive")
    k = ct.WinDLL("kernel32", use_last_error=True)
    k.CreateFileW.argtypes = [wt.LPCWSTR, wt.DWORD, wt.DWORD, ct.c_void_p, wt.DWORD, wt.DWORD, wt.HANDLE]
    k.CreateFileW.restype = wt.HANDLE
    k.DeviceIoControl.argtypes = [wt.HANDLE, wt.DWORD, ct.c_void_p, wt.DWORD, ct.c_void_p,
                                  wt.DWORD, ct.POINTER(wt.DWORD), ct.c_void_p]
    k.DeviceIoControl.restype = wt.BOOL
    k.CloseHandle.argtypes = [wt.HANDLE]
    k.CloseHandle.restype = wt.BOOL
    with quiet_volume(volume):
        # Windows SPTI requires both handle flags. Only DATA_IN is implemented.
        handle = k.CreateFileW("\\\\.\\"+volume, 0xc0000000, 3, None, 3, 0, None)
        if handle == wt.HANDLE(-1).value:
            raise ct.WinError(ct.get_last_error())
        def exchange(cmd, size):
            check_request(cmd, size)
            time.sleep(0.025)
            buf = ct.create_string_buffer(128+size)
            h = PassThrough.from_buffer(buf)
            h.length, h.cmdlen, h.direction = ct.sizeof(h), len(cmd), 1
            h.sense, h.sense_len, h.offset, h.size, h.seconds = 64, 32, 128, size, 5
            h.cmd[:len(cmd)] = cmd
            count = wt.DWORD()
            if not k.DeviceIoControl(handle, 0x4d004, buf, len(buf), buf, len(buf), ct.byref(count), None):
                raise ct.WinError(ct.get_last_error())
            require(h.status == 0 and h.offset == 128 and h.size == size and count.value >= 128+size,
                    f"failed SPTI read, status {h.status}, received {h.size} of {size}")
            return buf[128:128+size]
        try:
            yield exchange
        finally:
            k.CloseHandle(handle)
