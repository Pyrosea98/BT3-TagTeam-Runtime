"""Unpacks the games' packed files (both use the same byte pair packing; engine/src/sys/bpe.c)."""
import struct


def unpack(d):
    size, packed = struct.unpack_from("<2I", d)
    p, end, out = 8, 8 + packed, bytearray()
    while p < end:
        left, right, c = list(range(256)), [0] * 256, 0
        count = d[p]; p += 1
        while True:
            if count > 127:
                c += count - 127
                count = 0
            if c == 256:
                break
            for _ in range(count + 1):
                left[c] = d[p]; p += 1
                if left[c] != c:
                    right[c] = d[p]; p += 1
                c += 1
            if c == 256:
                break
            count = d[p]; p += 1
        n = d[p] << 8 | d[p + 1]; p += 2
        words = {}

        def word(b):
            if b not in words:
                words[b] = bytes([b]) if left[b] == b else word(left[b]) + word(right[b])
            return words[b]
        out += b"".join(map(word, d[p:p + n])); p += n
    assert len(out) == size, (len(out), size)
    return bytes(out)
