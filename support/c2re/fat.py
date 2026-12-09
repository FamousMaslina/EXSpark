"""Bounded read-only FAT12/16 browser over an explicit sector-read callback.

This is host filesystem code. With NativeCard every uncached sector traverses
the original Olympus dispatcher, logical mapping, ECC and NAND read routines.
Only short names are exposed; long-name entries are skipped, never guessed.
"""
from dataclasses import dataclass


def le(data, offset, size=2):
    return int.from_bytes(data[offset:offset + size], "little")


@dataclass(frozen=True)
class Entry:
    path: str
    cluster: int
    size: int
    directory: bool


class FatVolume:
    def __init__(self, read_sector, sectors):
        self.read = read_sector
        self.sectors = sectors
        self.visited_directories = set()
        self.entries = []
        self.start = 0
        boot = self._sector(0)
        if boot[510:512] != b"\x55\xaa":
            raise ValueError("Missing disk boot signature")
        if not (boot[0] in (0xE9, 0xEB) and le(boot, 11) == 512):
            partitions = []
            for offset in range(446, 510, 16):
                if boot[offset + 4] in (1, 4, 6, 14):
                    partitions.append((le(boot, offset + 8, 4), le(boot, offset + 12, 4)))
            if len(partitions) != 1:
                raise ValueError("Require one FAT12/16 MBR partition or a FAT superfloppy")
            self.start, length = partitions[0]
            if not self.start or not length or self.start + length > sectors:
                raise ValueError("Partition lies outside card")
            boot = self._sector(self.start)
            self.partition_length = length
        else:
            self.partition_length = sectors
        if boot[510:512] != b"\x55\xaa" or le(boot, 11) != 512:
            raise ValueError("Require a signed 512-byte-sector FAT boot record")
        self.spc, self.reserved, self.fats = boot[13], le(boot, 14), boot[16]
        self.root_entries, self.spf = le(boot, 17), le(boot, 22)
        self.total = le(boot, 19) or le(boot, 32, 4)
        if (self.spc not in (1, 2, 4, 8, 16, 32, 64, 128) or not self.reserved
                or self.fats not in (1, 2) or not self.root_entries or not self.spf
                or not self.total or self.total > self.partition_length
                or self.start + self.total > sectors):
            raise ValueError("Invalid/unsupported FAT12/16 BPB bounds")
        self.fat_start = self.start + self.reserved
        self.root_start = self.fat_start + self.fats * self.spf
        self.root_sectors = (self.root_entries * 32 + 511) // 512
        self.data_start = self.root_start + self.root_sectors
        self.clusters = (self.start + self.total - self.data_start) // self.spc
        if not 1 <= self.clusters < 65525:
            raise ValueError("FAT32 or invalid FAT cluster count")
        self.bits = 12 if self.clusters < 4085 else 16
        if ((self.clusters + 2) * self.bits + 7) // 8 > self.spf * 512:
            raise ValueError("FAT table is too short for data region")
        # Reject disagreeing tables at the point a link is used. Reading the
        # entire FAT up front is unnecessary and can be expensive in emulation.
        head = self._fat_bytes(0, 3 if self.bits == 12 else 4)
        media = boot[21]
        fat1 = int.from_bytes(head[-2:], "little")
        fat0 = int.from_bytes(head[:2], "little")
        if self.bits == 12:
            fat0 &= 0xFFF
            fat1 >>= 4
        self.volume_flags = None
        valid_fat1 = fat1 >= self.eoc
        if self.bits == 16:
            # FAT16 reserves the top bits of FAT[1] for clean shutdown and I/O status.
            valid_fat1 = valid_fat1 or (fat1 & 0x3FFF) == 0x3FFF
            self.volume_flags = {"clean_shutdown": bool(fat1 & 0x8000),
                                 "io_error_recorded": not bool(fat1 & 0x4000)}
        expected_fat0 = (0xF00 if self.bits == 12 else 0xFF00) | media
        if (media != 0xF0 and media < 0xF8
                or fat0 != expected_fat0
                or not valid_fat1):
            raise ValueError("Invalid FAT media/reserved entries")

    @property
    def eoc(self):
        return 0xFF8 if self.bits == 12 else 0xFFF8

    def _sector(self, lba):
        if not 0 <= lba < self.sectors:
            raise ValueError("Filesystem sector outside card")
        data = self.read(lba)
        if len(data) != 512:
            raise ValueError("Sector callback returned a short sector")
        return data

    def _fat_bytes(self, offset, count):
        if offset < 0 or offset + count > self.spf * 512:
            raise ValueError("FAT link outside table")
        copies = []
        for copy in range(self.fats):
            base = self.fat_start + copy * self.spf
            data = b"".join(self._sector(base + i) for i in range(offset // 512, (offset + count - 1) // 512 + 1))
            copies.append(data[offset % 512:offset % 512 + count])
        if any(value != copies[0] for value in copies):
            raise ValueError("FAT copies disagree")
        return copies[0]

    def next_cluster(self, cluster):
        if not 0 <= cluster < self.clusters + 2:
            raise ValueError("FAT cluster outside data region")
        offset = cluster * 2 if self.bits == 16 else cluster + cluster // 2
        value = int.from_bytes(self._fat_bytes(offset, 2), "little")
        return value if self.bits == 16 else (value >> 4 if cluster & 1 else value & 0xFFF)

    def chain(self, cluster, limit=None):
        seen = set()
        maximum = min(self.clusters, limit if limit is not None else self.clusters)
        first_reserved = self.eoc - 8
        if cluster >= first_reserved:
            raise ValueError("Reserved/bad FAT start cluster")
        while True:
            if not 2 <= cluster < self.clusters + 2 or cluster in seen or len(seen) >= maximum:
                raise ValueError("Invalid, cyclic or excessive FAT chain")
            seen.add(cluster)
            yield cluster
            cluster = self.next_cluster(cluster)
            if cluster >= self.eoc:
                return
            if cluster >= first_reserved:
                raise ValueError("Reserved/bad FAT cluster")

    def cluster_bytes(self, cluster):
        if not 2 <= cluster < self.clusters + 2:
            raise ValueError("Directory/file cluster outside volume")
        lba = self.data_start + (cluster - 2) * self.spc
        return b"".join(self._sector(lba + i) for i in range(self.spc))

    def _directory(self, cluster, prefix, depth):
        if depth > 16 or len(self.entries) > 16384:
            raise ValueError("Directory traversal budget exceeded")
        if cluster is None:
            chunks = (self._sector(self.root_start + i) for i in range(self.root_sectors))
        else:
            if cluster in self.visited_directories:
                raise ValueError("Cyclic/shared directory chain")
            chain = list(self.chain(cluster, 2048))
            if any(item in self.visited_directories for item in chain):
                raise ValueError("Overlapping directory chain")
            self.visited_directories.update(chain)
            chunks = (self.cluster_bytes(item) for item in chain)
        names = set()
        children = []
        for data in chunks:
            for offset in range(0, len(data), 32):
                row = data[offset:offset + 32]
                if row[0] == 0:
                    return children
                if row[0] == 0xE5 or row[11] == 0x0F or row[11] & 8:
                    continue
                if row[11] & 0xC0 or le(row, 20):
                    raise ValueError("Unsupported directory attributes/cluster high word")
                stem = row[:8].decode("cp437").rstrip()
                extension = row[8:11].decode("cp437").rstrip()
                name = stem + ("." + extension if extension else "")
                if name in (".", ".."):
                    continue
                if not stem or any(c in name for c in '/\\\x00') or name.upper() in names:
                    raise ValueError("Invalid/ambiguous short directory name")
                names.add(name.upper())
                entry = Entry(prefix + "/" + name, le(row, 26), le(row, 28, 4), bool(row[11] & 16))
                self.entries.append(entry)
                if len(self.entries) > 16384:
                    raise ValueError("Directory entry budget exceeded")
                if entry.directory:
                    children.append(entry)
        return children

    def list_files(self):
        self.entries = []
        self.visited_directories = set()
        pending = [(None, "", 0)]
        while pending:
            cluster, prefix, depth = pending.pop()
            children = self._directory(cluster, prefix, depth)
            pending.extend((entry.cluster, entry.path, depth + 1) for entry in children)
        files = [entry for entry in self.entries if not entry.directory]
        owners = dict.fromkeys(self.visited_directories, "directory data")
        for entry in files:
            for cluster in self._file_chain(entry):
                if cluster in owners:
                    raise ValueError(f"Cross-linked FAT cluster {cluster}: {owners[cluster]} and {entry.path}")
                owners[cluster] = entry.path
        return sorted(files, key=lambda entry: entry.path.upper())

    def _file_chain(self, entry):
        if entry.size == 0:
            if entry.cluster != 0:
                raise ValueError("Empty file owns an unexpected cluster")
            return
        cluster_size = self.spc * 512
        expected = (entry.size + cluster_size - 1) // cluster_size
        count = 0
        for cluster in self.chain(entry.cluster, expected):
            count += 1
            yield cluster
        if count != expected:
            raise ValueError("File size disagrees with FAT chain")

    def read_file(self, entry):
        if entry.directory or entry.size > 16 * 1024 * 1024:
            raise ValueError("Require a file of at most 16 MiB")
        return b"".join(self.cluster_bytes(cluster) for cluster in self._file_chain(entry))[:entry.size]

    def identity(self):
        return {"implementation": "host read-only FAT browser over native sector callback",
                "fat_bits": self.bits, "partition_lba": self.start, "volume_sectors": self.total,
                "sectors_per_cluster": self.spc, "clusters": self.clusters,
                "volume_flags": self.volume_flags,
                "names": "short 8.3 aliases; LFN entries skipped"}
