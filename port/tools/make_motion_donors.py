"""Makes port/include/motion_donors.h: for each technique whose motions some fighter's file lacks, the files of the
fighters that have the same technique with them. Reads the game's data (nothing is copied, only file numbers).
  1. run the game once with BT3_MOTION_SCAN=<scan.txt>     2. make_motion_donors.py <gamedata> <scan.txt> <out.h>"""
import collections, struct, sys
from pathlib import Path
G, SCAN, OUT = Path(sys.argv[1]), sys.argv[2], Path(sys.argv[3])
VOL = {0: 'pak3us3', 1: 'pak3us1', 2: 'pak3us2', 3: 'pak3us3', 4: 'pak3us4'}
RUSH = {4, 6, 10}
def path(t):
    v = VOL.get((t >> 24) & 63)
    for d in ((G / 'mods' / v, G / v) if v and t >= 0 else ()):
        p = d / ('%05d.bin' % (t & 0xFFFFFF))
        if p.exists(): return p
A, S = {}, {}
def anim(t):
    if t not in A:
        A[t] = None; p = path(t)
        if p:
            s = p.stat().st_size
            with open(p, 'rb') as f:
                h = f.read(4 * 416)
                if len(h) == 4 * 416 and struct.unpack_from('<I', h)[0] == 440:
                    T = struct.unpack('<416I', h); have = set()
                    for i in range(414):
                        a, e = T[i + 1] & ~3, T[i + 2] & ~3
                        if e <= a or e > s or not 16 <= e - a <= 65536: continue
                        f.seek(a); w = struct.unpack('<2I', f.read(8))
                        if 0x94 <= w[0] <= 0xC000 and w[1] <= e - a: have.add(i)
                    A[t] = frozenset(have)
    return A[t]
def techs(t):
    if t not in S:
        S[t] = None; p = path(t)
        if p:
            with open(p, 'rb') as f:
                h = f.read(120)
                T = struct.unpack('<30I', h) if len(h) == 120 else (0,) * 30
                if T[0] == 252 and T[25] - T[24] >= 0x240:
                    f.seek(T[24]); b = f.read(0x240)
                    S[t] = struct.unpack_from('<3h', b, 0x18), struct.unpack_from('<3b', b, 0x13E), struct.unpack_from('<3b', b, 0x159)
    return S[t]
pairs = {}
for l in open(SCAN):
    c, k, m, a = map(int, l.split()[:4])
    if m >= 0 and a >= 0: pairs.setdefault((m, a), (c, k))
D = collections.defaultdict(dict); gaps = []; plain = collections.defaultdict(list); lack = collections.Counter()
for (m, a), who in pairs.items():
    s, have = techs(m), anim(a)
    if not s or not have: continue
    for j in range(3):
        base = 0x105 + 0x22 * j; n = frozenset(i - base for i in have if base <= i < base + 0x22)
        i, t, st = s[0][j], s[1][j], max(1, min(5, s[2][j]))
        need = {0} | ({0x17 + x for x in range(st)} | {0x1C + x for x in range(st)} if t in RUSH else {2, 3, 6} if t in (0, 1, 2, 3) else set())
        D[i].setdefault((a, j + 2), n)
        if need - n: gaps.append((who, j + 2, i, t, st, frozenset(need - n), a))
    for q in (0x99, 0x9A, 0x9B, 0x103, 0x104, 0x18A, 0x18B, 0x18C):
        if q in have: plain[q].append(a)
        else: lack[q] += 1
rows, solved = [], 0
for tech in sorted(D):
    want = set()
    for g in gaps:
        if g[2] == tech: want |= g[5]
    L = sorted(D[tech].items(), key=lambda x: (-len(want & x[1]), -len(x[1]), x[0]))
    # two files for every technique more than one fighter has: an unknown mod may lack them too
    seen = set()
    for (a, sl), n in L:
        if a in seen or len(seen) >= 2: continue
        seen.add(a); rows.append((tech, sl, sum(1 << x for x in n if x < 32), sum(1 << (x - 32) for x in n if x >= 32), a))
for g in gaps: solved += any(g[5] <= n for n in D[g[2]].values())
# a technique nobody has whole: the most common sequence of the same kind with as many steps
kinds = collections.defaultdict(list)
for (m, a), who in pairs.items():
    s, have = techs(m), anim(a)
    if s and have:
        for j in range(3):
            base = 0x105 + 0x22 * j; kinds[s[1][j]].append((s[0][j], a, j + 2, frozenset(i - base for i in have if base <= i < base + 0x22)))
use = collections.Counter(x[0] for L in kinds.values() for x in L); alike = 0
for tech in sorted({g[2] for g in gaps if not any(g[5] <= n for n in D[g[2]].values())}):
    G2 = [g for g in gaps if g[2] == tech]; need = frozenset().union(*(g[5] for g in G2))
    L = sorted((x for x in kinds[G2[0][3]] if need <= x[3] and x[0] != tech), key=lambda x: (-use[x[0]], x[0], x[1]))
    if L:
        _, a, sl, n = L[0]; alike += len(G2)
        rows.append((tech, sl, sum(1 << x for x in n if x < 32), sum(1 << (x - 32) for x in n if x >= 32), a))
print('of another technique', alike)
# the donor of each fighter's own gap: the one whose other steps are the same motions as his, byte for byte, first
import hashlib
H = {}
def clip(a, i):
    if (a, i) not in H:
        with open(path(a), 'rb') as f:
            f.seek(4 * (i + 1)); x, e = struct.unpack('<2I', f.read(8)); x &= ~3; f.seek(x); H[a, i] = hashlib.md5(f.read((e & ~3) - x)).digest()
    return H[a, i]
steps_of = {}
for (m, a), who in pairs.items():
    s = techs(m)
    if s:
        for j in range(3): steps_of.setdefault((a, j + 2, s[0][j]), max(1, min(5, s[2][j])))
own, same = {}, 0
for who, sl, tech, ty, st, miss, a in gaps:
    mine = anim(a); b = 0x105 + (sl - 2) * 0x22; best = None
    keep = [x for x in list(range(0x17, 0x21)) + [0, 1, 2, 3, 6] if b + x in mine]
    for (d, ds), n in D[tech].items():
        if d == a or not miss <= n: continue
        db = 0x105 + (ds - 2) * 0x22
        eq = sum(1 for x in keep if x in n and clip(a, b + x) == clip(d, db + x))
        rush = sum(1 for x in keep if x >= 0x17 and x in n and clip(a, b + x) == clip(d, db + x))
        k = (-rush, steps_of.get((d, ds, tech)) != st, -eq, d, ds)
        if best is None or k < best: best = k
    if best: own[a, sl] = (best[3], best[4], tech); same += best[0] < 0
print('gaps with their own donor', len(own), 'whose other steps are the same', same)
out = ['/* Generated by port/tools/make_motion_donors.py: do not edit. File numbers only. */', '#ifndef MOTION_DONORS_H', '#define MOTION_DONORS_H',
       'static const struct { short tech; unsigned char slot; unsigned has[2]; unsigned file; } kMotionTech[] = {']
out += ['{%d,%d,{0x%Xu,0x%Xu},0x%Xu},' % r for r in rows] + ['};', 'static const struct { unsigned mine; short tech; unsigned char slot, theirs; unsigned file; } kMotionOwn[] = {'] + ['{0x%Xu,%d,%d,%d,0x%Xu},' % (a, t, sl, ds, d) for (a, sl), (d, ds, t) in sorted(own.items())] + ['};',
       'static const struct { short motion; unsigned file; } kMotionPlain[] = {']
common = collections.Counter(a for q in plain for a in plain[q])
for q in sorted(plain): out += ['{0x%X,0x%Xu},' % (q, a) for a in sorted(plain[q], key=lambda a: (-common[a], a))[:2]]
out += ['};', '#endif', '']
OUT.write_text('\n'.join(out), newline='\n')
print('files', len(pairs), 'techniques', len(D), 'gaps', len(gaps), 'with a donor', solved, 'rows', len(rows)); print('plain', {hex(q): (len(plain[q]), lack[q]) for q in plain})
for g in gaps[:70]: print(g[0], 'slot', g[1], 'tech', g[2], 'type', g[3], 'steps', g[4], sorted(hex(x) for x in g[5]), any(g[5] <= n for n in D[g[2]].values()))
