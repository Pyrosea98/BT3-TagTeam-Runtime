"""Decodes the story scripts (GSCF) of both games. usage: scripts.py <file> prints one."""
import struct


def chunks(d, p, end):
    while p + 16 <= end:
        tag, head, size, arg = struct.unpack_from("<4sIIi", d, p)
        if tag == b"EOFC":
            return
        yield tag.decode("latin1"), arg, p + head, size
        p += head + size + 16  # the data, then an EOFC trailer


def load(d):
    """-> (actions {id: [(kind, id, operands, options)]}, value pool as raw words)"""
    acts, pool = {}, []
    _, _, p, size = next(chunks(d, 0, len(d)))
    for tag, _, q, n in chunks(d, p, p + size):
        if tag == "GSDT":
            pool = list(struct.unpack_from(f"<{n // 4}I", d, q))
        elif tag == "GSCD":
            for _, arg, r, m in chunks(d, q, q + n):
                acts[arg] = struct.unpack_from(f"<{m // 4}I", d, r)
    return {a: _decode(w, pool) for a, w in acts.items()}, pool


def _value(w, pool):
    i, t = w >> 8, w >> 4 & 15
    if i >= len(pool):
        return ("?", i)
    v = pool[i]
    return struct.unpack("<f", struct.pack("<I", v))[0] if t == 1 else ("str", v) if t == 2 else v - (v >> 31 << 32)


def _decode(words, pool):
    out = []
    for w in words:
        k = w & 15
        if w & 255 == 0:
            out.append(["end", 0, [], {}])
        elif k in (1, 2, 3):
            out.append([{1: "cmd", 2: "call", 3: "wait"}[k], w >> 16, [], {}])
            cur = out[-1][2]
        elif k == 8:
            cur = out[-1][3].setdefault(chr(w >> 8 & 255), [])
        elif k == 10:
            cur.append(_value(w, pool))
        else:
            out.append(["raw", w, [], {}]); cur = out[-1][2]
    return out


def show(d):
    f = lambda v: f"{v:g}" if isinstance(v, float) else str(v)
    for a, code in load(d)[0].items():
        print(f"action {a}")
        for kind, i, ops, opt in code:
            print("  ", kind, i, " ".join(map(f, ops)), " ".join(f"-{o} " + " ".join(map(f, v)) for o, v in opt.items()))


if __name__ == "__main__":
    import sys
    show(open(sys.argv[1], "rb").read())
