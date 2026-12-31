"""Reads files from the user's own BT2 and BT3 disc images. Nothing read may be committed."""
import struct


class Disc:
    def __init__(self, path):
        self.f = open(path, "rb")
        root = self._at(16 * 2048, 2048)
        self.files = {}
        self._walk(*struct.unpack_from("<I4xI", root, 158), "")

    def _at(self, offset, size):
        self.f.seek(offset)
        return self.f.read(size)

    def _walk(self, sector, size, prefix):
        data, i = self._at(sector * 2048, size), 0
        while i < size:
            n = data[i]
            if n == 0:                       # records do not cross sectors
                i = (i // 2048 + 1) * 2048
                continue
            start, length = struct.unpack_from("<I4xI", data, i + 2)
            name = data[i + 33:i + 33 + data[i + 32]]
            if name not in (b"\0", b"\1"):
                path = prefix + name.decode("latin1").split(";")[0]
                if data[i + 25] & 2:
                    self._walk(start, length, path + "/")
                else:
                    self.files[path] = (start * 2048, length)
            i += n

    def read(self, path):
        return self._at(*self.files[path])

    def archive(self, path):
        return Archive(self, self.files[path][0])


class Archive:
    """An AFS archive: numbered files, with names cut to 32 bytes when it has a name table."""

    def __init__(self, disc, base):
        magic, count = struct.unpack("<4sI", disc._at(base, 8))
        if magic != b"AFS\0":
            raise ValueError("not an AFS archive")
        t = struct.unpack(f"<{count * 2 + 2}I", disc._at(base + 8, count * 8 + 8))
        self.disc, self.base = disc, base
        self.table = [(t[i * 2], t[i * 2 + 1]) for i in range(count)]
        names = disc._at(base + t[-2], count * 48) if t[-1] else b""
        self.names = [names[i * 48:i * 48 + 32].split(b"\0")[0].decode("shift_jis", "replace") for i in range(len(names) // 48)]

    def __len__(self):
        return len(self.table)

    def __getitem__(self, i):
        offset, size = self.table[i]
        return self.disc._at(self.base + offset, size)
