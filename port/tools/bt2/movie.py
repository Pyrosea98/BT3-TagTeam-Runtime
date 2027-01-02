"""Turns a BT2 menu movie (FOD version 0x10) into this game's version 0x11 (engine/src/sys/gfxm_c.c).

The records are the same ones in shorter headers; matrices and colours are plain floats in BT2 and
packed bit fields here. Every length is checked against BT2's own, so an unknown record stops it."""
import struct


class _Bits:
    def __init__(self):
        self.s = ""

    def put(self, v, n):
        self.s += format(v & (1 << n) - 1, f"0{n}b") if n else ""

    def data(self):
        s = self.s + "0" * (-len(self.s) % 8)
        return bytes(int(s[i:i + 8], 2) for i in range(0, len(s), 8))


def _width(vals):
    return max((v if v >= 0 else ~v).bit_length() + 1 for v in vals)


def _string(d, p):
    e = d.index(0, p) + 1
    return d[p:e], e


def _matrix(d, p):
    f, p = d[p], p + 1
    v = {}
    for b in (1, 2, 4, 8, 0x10, 0x20):  # the six numbers in order: scale x, skew, x, skew, scale y, y
        if f & b:
            v[b] = round(struct.unpack_from("<f", d, p)[0] * (20 if b & 0x24 else 65536))  # places: twentieths here
            p += 4
    out = _Bits()
    for pair in ((1, 0x10), (2, 8), (4, 0x20)):
        x = [v[b] for b in pair if b in v]
        if x:
            n = _width(x)
            assert n < 32, x
            out.put(n, 5)
            for y in x:
                out.put(y, n)
    return bytes([f]) + out.data(), p


def _colour(d, p):
    f, p = d[p], p + 1
    v = []
    for i in range(8):
        if f >> i & 1:
            if i < 4:
                v.append(round(struct.unpack_from("<f", d, p)[0] * 256)); p += 4
            else:
                v.append(struct.unpack_from("<h", d, p)[0]); p += 2
    out = _Bits()
    if v:
        n = _width(v)
        assert n < 16, v
        out.put(n, 4)
        for x in v:
            out.put(x, n)
    return bytes([f]) + out.data(), p


KIND = {1: 4, 3: 6}


def _frame(d):
    p, out = 0, b""
    while True:
        code, = struct.unpack_from("<H", d, p); p += 2
        out += struct.pack("<H", code)
        if code == 1:
            break
        if code == 26:
            f = d[p]; out += bytes([f & ~0x10]) + d[p + 1:p + 3]; p += 3
            if f & 2:
                out += bytes([KIND[d[p]]]) + d[p + 1:p + 3]; p += 3
            if f & 4:
                b, p = _matrix(d, p); out += b
            if f & 8:
                b, p = _colour(d, p); out += b
            if f & 0x20:
                b, p = _string(d, p); out += b
            assert not f & ~0x3F, hex(f)
        elif code == 28:
            out += d[p:p + 2]; p += 2
        elif code == 12:
            while True:
                a = d[p]; q = p + 1
                if a == 0x81: q += 2
                elif a == 0x83: q = _string(d, _string(d, q)[1])[1]
                elif a == 0x8A: q += 3
                elif a in (0x8B, 0x8C): q = _string(d, q)[1]
                else: assert a in (0, 4, 5, 6, 7), hex(a)
                out += d[p:q]; p = q
                if a == 0: break
        else:
            raise ValueError(f"frame command {code}")
    assert p == len(d), (p, len(d))
    return out


def _timeline(d):
    p, out = 0, b""
    while True:
        name, p = _string(d, p)
        n, = struct.unpack_from("<H", d, p); p += 2
        if n == 0:
            assert p == len(d), (p, len(d))
            return out + name + b"\0\0"
        b = _frame(d[p:p + n]); p += n
        assert len(b) < 65536
        out += name + struct.pack("<H", len(b)) + b


def _rec(code, count, data):
    return struct.pack("<2HI", code, count, len(data)) + data


def convert(y):
    """BT2's file -> (this game's file, [(w, h, name) of each image])."""
    assert y[:4] == b"FOD\x10"
    p, tag = 9, {}
    while y[p]:
        c, n = struct.unpack_from("<BI", y, p)
        tag[c] = y[p + 5:p + 5 + n]; p += 5 + n
    out = [b"FOD\x11LIT\0"]
    ids = struct.unpack(f"<{len(tag[1]) // 2}H", tag[1])
    out.append(_rec(2, len(ids), b"".join(_rec(i, 0, struct.pack("<H", v)) for i, v in enumerate(ids))))

    def split(d, extra=0):
        p = 0
        while p < len(d):
            n = struct.unpack_from("<H", d, p)[0] + extra
            yield d[p + 2:p + 2 + n]; p += 2 + n
        assert p == len(d)
    images = [(*struct.unpack_from("<2H", r), r[4:-1].decode("ascii")) for r in split(tag[2])]
    out.append(_rec(3, len(images), b"".join(_rec(i, 0, r) for i, r in enumerate(split(tag[2])))))
    shapes = []
    for r in split(tag[3]):
        assert len(r) == 1 + 18 * r[0], (len(r), r[0])
        b = struct.pack("<H", r[0])
        for q in range(r[0]):
            img, *box = struct.unpack_from("<h4i", r, 1 + 18 * q)
            b += struct.pack("<hHI4i", img, 0, 0x80808080, *box)
        shapes.append(b)
    out.append(_rec(4, len(shapes), b"".join(_rec(i, 0, r) for i, r in enumerate(shapes))))
    clips = [_rec(i, *(lambda r: (struct.unpack_from("<H", r)[0], _timeline(r[2:])))(r))
             for i, r in enumerate(split(tag[5]))]
    out.append(_rec(6, len(clips), b"".join(clips)))
    root = _rec(0, struct.unpack_from("<H", tag[6])[0], _timeline(tag[6][2:]))
    out.append(_rec(7, 1, root))
    out.append(bytes(8))
    return b"".join(out), images
