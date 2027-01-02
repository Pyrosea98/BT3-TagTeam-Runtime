"""The trainer (port/tools/entrenar.py): the same numbers as the game's C, an exam that is not fooled by chance, and the
round trip of its files."""
import random
import subprocess
import sys
import tempfile
from pathlib import Path
R = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(R / 'port/tools'))
sys.dont_write_bytecode = True
import entrenar as E
exe = sys.argv[1]
rnd = random.Random(132)

# 1. learning, one by one, as the game does
tries = [(rnd.randrange(4), rnd.choice([-1, 5, 6, 899, 900]), rnd.randrange(6), rnd.randrange(3), rnd.randrange(8), rnd.randint(-320, 320)) for _ in range(30000)]
t = E.Table()
for x in tries:
    t.learn(*x)
c = subprocess.run([exe, 'l'], input='\n'.join(' '.join(map(str, x)) for x in tries), capture_output=True, text=True).stdout
with tempfile.TemporaryDirectory() as d:
    p = Path(d) / 'x.txt'
    E.write_table(p, t, 'test', ['seat 0 1 2'])
    assert [l for l in p.read_text().splitlines() if l[0] == 'c'] == c.splitlines(), 'not the same table as the C'
    u, other = E.read_table(p)
    assert u.arch == t.arch and u.chara == t.chara and other == ['seat 0 1 2']
    bad = p.read_text().replace('c 0 0 0 0 0 ', 'c 0 0 0 0 0 1', 1)
    p.write_text(bad)
    assert len(E.read_table(p)[0].arch) == len(t.arch) - 1, 'a damaged line is left out'
print('PASS 132 trainer: 30000 choices give the same table as the game')

# 2. the test, and what passes for better
ds = [round(rnd.gauss(35, 208)) for _ in range(700)]
s, mine = E.Sprt(), []
for x in ds:
    s.add(x)
    mine.append(s.verdict())
c = [int(x) for x in subprocess.run([exe, 's'], input='\n'.join(map(str, ds)), capture_output=True, text=True).stdout.split()]
c = [{3: 2}.get(x, x) for x in c]
assert c == mine, 'not the same test as the C'


def exam(true, worse=None):
    ch, pan, conf = E.Sprt(), {m: E.Sprt() for m in range(10, 16)}, E.Sprt()
    while True:
        for _ in range(8):
            ch.add(round(rnd.gauss(true, 208)))
        m = min(pan, key=lambda k: pan[k].n)
        pan[m].add(round(rnd.gauss(-150 if m == worse else true, 208)))
        pan[m].add(round(rnd.gauss(-150 if m == worse else true, 208)))
        v, who = E.judge(ch, pan)
        if v == 1:
            for _ in range(E.CONFIRM_PAIRS):
                conf.add(round(rnd.gauss(true, 208)))
            return int(conf.mean() >= 0), who
        if v:
            return v, who


N = 300
got = {k: sum(exam(k)[0] == 1 for _ in range(N)) / N for k in (0, 10, 25)}
hole = sum(exam(25, 13)[0] == 1 for _ in range(N)) / N
print('crowned when the real difference is', got, '| good on average but beaten by one style:', hole)
assert got[0] <= 0.08 and got[25] >= 0.85 and got[25] > got[10] >= 0.35 and hole <= 0.05  # (round 141: a 10 counts)
print('PASS 132 trainer: luck is not crowned, a real improvement is, one bad match-up stops it')

# 3. small things
assert E.rival_weight([0, 20]) > E.rival_weight([10, 20]) > E.rival_weight([20, 20]) >= 80
a = {(0, 0): [100, 0, 0, 0, 0, 0, 0, 0]}
b = {(0, 0): [0, 100, 0, 0, 0, 0, 0, 0]}
assert E.tv_distance(a, b) == (1000, 1) and E.tv_distance(a, a)[0] == 0 and E.tv_distance(a, {})[1] == 0
h = t.scaled(0.5)
assert t.scaled(1.0).chara == t.chara and all(abs(x[0]) <= 10240 for x in h.arch.values())
assert max(abs(x[0]) for x in h.chara.values()) < max(abs(x[0]) for x in t.chara.values())
print('PASS 132 trainer: weights, distance, candidates')

# 4. round 141: a candidate from the whole diary
def diary(rows):
    with tempfile.TemporaryDirectory() as d:
        f = Path(d) / 'diario.txt'
        f.write_text('w 1 0 1\nt 1 2 roto\n' + ''.join('t ' + ' '.join(map(str, x)) + '\n' for x in rows))
        return E.consolidate(f)


# option 6 gives 30 more and 3 gives 30 less; what comes first in the diary weighs as much as the last; option 5 only
# looks good because it is taken with a full ki bar, when everything goes better
rows = []
for k in range(24000):
    ki = rnd.choice([10, 90])
    o = rnd.choice([1, 3, 6] + ([5] * 3 if ki > 60 else []))
    x = rnd.gauss({1: 0, 3: -30, 6: 30, 5: 0}[o] + (40 if ki > 60 else 0), 60) * (1 if k < 12000 else 0.9)
    rows.append((1, 5, 1, 0, o, max(-320, min(320, round(x))), ki, 100, 100, 5, 1))
rows += [(3, 5, 1, 0, 6, 0, 10, 100, 100, 5, 1)] * 3 + [(3, 5, 1, 0, 1, 0, 10, 100, 100, 5, 1)] * 3
t, n = diary(rows)
m = {o: t.arch[(1, 1, 0, o)][0] / 16 for o in (1, 3, 5, 6)}
assert n == len(rows) and not t.chara
assert 20 < m[6] - m[1] < 40 and -40 < m[3] - m[1] < -20 and abs(m[5] - m[1]) < 12, m
assert t.arch[(3, 1, 0, 6)][0] > t.arch[(3, 1, 0, 1)][0], 'three tries lean on the other kinds of fighter'
assert E.consolidate('no such file')[1] == 0
print('PASS 141 trainer: the whole diary counts, at the same ki, and few tries lean on the rest')

# 5. an exam of the old rules is closed and a new one begins
import json
with tempfile.TemporaryDirectory() as d:
    d = Path(d)
    (d / 'entrenamiento/copia0').mkdir(parents=True)
    st = dict(seq=5, exam_id=4, gen=0, scale=3, phase='examen', champ=[80, 0, 80 * 40000], confirm=[0, 0, 0], panel={'10': [20, 0, 9]}, total=99000, new_tries=5, history=[])
    for method, phase in ((None, 'entrenar'), (E.METHOD, 'examen')):
        (d / 'entrenamiento/estado.json').write_text(json.dumps(dict(st, **({'method': method} if method else {}))))
        T = E.Trainer(d, 1, quiet=True, keep_out=True)
        assert T.phase == phase and T.champ.n == 80 and (method or (T.scale == 0 and T.new_tries >= E.FIRST_TRIES and len(T.history) == 1))
        if not method:
            T.decide()
            assert T.phase == 'examen' and T.exam_id == 5 and T.champ.n == 0 and T.x is not None
            T.save()
            assert json.loads((d / 'entrenamiento/estado.json').read_text())['method'] == E.METHOD
print('PASS 141 trainer: the running exam goes over to the new rules once')
