"""Protocol tests with generated data only. No Windows device handles."""
import contextlib
import io
import struct
import unittest

import camera_usb as usb
import monitor as app


class MonitorTests(unittest.TestCase):
    def setUp(self):
        self.identity = bytes(8) + b"OLYMPUS " + b"C720UZ".ljust(16) + b"1030"
        self.header = struct.pack("<8s14I", b"EXS7RAW1", 0x1000, 0x1030, 0xb80efb9b,
                                  usb.BASE, usb.SIZE, usb.PAGE, usb.TARGET, usb.BUDGET,
                                  1, usb.BASE + 128, 1, 1, 4, 17)
        self.pages = {}
        self.reads = []

    def exchange(self, cmd, size):
        usb.check_request(cmd, size)
        if cmd == usb.INQUIRY:
            return self.identity
        if cmd[6] == usb.INFO:
            return self.header
        index = int.from_bytes(cmd[8:], "little")
        self.reads.append(index)
        return self.pages[index]

    def sample(self, mode):
        return next(app.samples(self.exchange, mode, 1, 0))

    def test_probe(self):
        self.assertEqual(self.sample("probe")["phase"], "writing")
        self.assertEqual(self.reads, [])

    def test_wrong_device_or_build_stops_before_page_read(self):
        for offset in (0, 8, 12, 16, 20, 24, 28, 32, 36, 48):
            original = self.header
            self.header = original[:offset] + bytes([original[offset] ^ 128]) + original[offset+1:]
            with self.assertRaises(ValueError):
                self.sample("status")
            self.header = original
        self.identity = self.identity[:-4] + b"1036"
        with self.assertRaises(ValueError):
            self.sample("buttons")
        self.assertEqual(self.reads, [])

    def test_rear_flash_and_head_are_independent(self):
        for value, key, head in [(255, "up", "down"), (223, "down", "down"), (253, "up", "up")]:
            page = bytearray(usb.PAGE)
            page[0x1577] = value
            self.pages[0xc4000 // usb.PAGE] = page
            row = self.sample("buttons")
            self.assertEqual((row["flash_button"], row["flash_head"]), (key, head))

    def test_menu_and_short_transfer(self):
        index = 0x122000 // usb.PAGE
        page = bytearray(usb.PAGE)
        struct.pack_into("<10I", page, 0x328, 1, 1, 2, 0, 0, 1, 3, 3, 263, 1)
        self.pages[index] = page
        row = self.sample("status")
        self.assertEqual((row["row"], row["tab"], row["services"]), (2, 1, "0x107"))
        self.pages[index] = page[:-1]
        with self.assertRaises(ValueError):
            self.sample("status")

    def test_only_supported_reads(self):
        for args in [(1, 0), (usb.READ, 2048), (usb.READ, -1), (usb.INFO, 1)]:
            with self.assertRaises(ValueError):
                usb.request(*args)
        cmd, size = usb.request(usb.READ, 2047)
        usb.check_request(cmd, size)
        for args in [(cmd, 64), (cmd[1:], size), (bytes(12), size)]:
            with self.assertRaises(ValueError):
                usb.check_request(*args)

    def test_command_line(self):
        self.assertEqual(app.parse(["probe", "--volume", "x:"]).volume, "X:")
        for argv in (["status", "--count", "0"], ["watch", "--sweeps", "25"],
                     ["dump", "--sweeps", "2"], ["probe", "--interval", "0"]):
            with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
                app.parse(argv + ["--volume", "X:"])


if __name__ == "__main__":
    unittest.main()
