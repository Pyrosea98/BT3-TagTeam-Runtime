"""Round 132: trains the CPU without a picture ("Entrenar la CPU sin pantalla.bat", next to Play.exe).

Several copies of the game fight CPU against CPU with nothing drawn, no window and no sound, each in its own folder
(entrenamiento/copiaN). A copy writes a diary: a line for every choice and for every measured pair of fights. This program
  - learns every choice with the game's own formula (ai_l129_learn), one by one, so nothing depends on which copy ended first;
  - freezes a challenger and measures it against the champion, the six written styles and the old champions;
  - crowns it only if it beats the champion, beats it again in fresh fights, and does worse against nobody (rules by Neon
    and Gemini);
  - tunes the numbers of the expert play in the same fights, and checks what had been learnt before (round 169: expertos.py);
  - puts what was learnt into the game's folder when the game is closed.
The copies never touch the player's own files. Stop it with Ctrl+C or by closing the window.

  entrenar.py [--copias 4] [--horas 0 (no limit)] [--juego <folder>]
"""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
import expertos  # round 169: the numbers of the expert play

ARCHS, STATES, DISTS, OPTS, CHARAS = 4, 6, 3, 8, 2048
CAP_A, CAP_C, REW_MAX = 256, 64, 320
STYLE, OLD, MAX_OLD = 10, 20, 8
STYLES = ['agresivo', 'defensivo', 'a distancia', 'agarrador', 'esquiva y contraataca', 'tecnicas']
SCALES = [2.5, 4.0, 1.6]           # how strongly a candidate follows the record; the next one after each that fails
FIRST_TRIES = 25000                # choices to learn from before the first exam
# Round 141, from 100,000 choices and 1,900 pairs: what is learnt can give some 10 per mille a fight, and a pair is worth
# +-212. An exam that looked for 30 passed a true +10 one time in 12 and threw out three equal ones in ten over one style.
DELTA, MIN_PAIRS, MAX_PAIRS, CONFIRM_PAIRS = 12, 200, 3000, 400
METHOD = 141
POOL = 135                         # tries' worth of what the other kinds of fighter say, in a cell of a candidate


# ---- the game's formulas (port/include/ai_learn_r129.h, ai_r126.h); tests/r132 checks them against the C ----
def tdiv(a, b):
    return a // b if a >= 0 else -((-a) // b)


class Table:
    def __init__(self):
        self.arch, self.chara = {}, {}

    def copy(self):
        t = Table()
        t.arch, t.chara = dict(self.arch), dict(self.chara)
        return t

    @staticmethod
    def _add(cells, key, r, cap):
        m, n = cells.get(key, (0, 0))
        n = min(n + 1, 60000)
        den = min(n, cap)
        d = r * 16 - m
        m += tdiv(d + den // 2 if d >= 0 else d - den // 2, den)
        cells[key] = (max(-32 * REW_MAX, min(32 * REW_MAX, m)), n)

    def learn(self, arch, chara, st, dist, opt, reward):
        if not (0 <= arch < ARCHS and 0 <= st < STATES and 0 <= dist < DISTS and 0 <= opt < OPTS):
            return
        k = (arch, st, dist, opt)
        m, n = self.arch.get(k, (0, 0))
        if 0 <= chara < CHARAS and n >= 8:
            self._add(self.chara, (chara, dist, opt), reward - tdiv(m, 16), CAP_C)
        self._add(self.arch, k, reward, CAP_A)

    def scaled(self, f):
        """The same opinions, stronger or weaker: each cell nearer to or farther from its situation's average."""
        t = Table()
        for (a, s, d, o), (m, n) in self.arch.items():
            w = [(self.arch[(a, s, d, x)]) for x in range(OPTS) if (a, s, d, x) in self.arch]
            tot = sum(min(c[1], CAP_A) for c in w) or 1
            level = sum(c[0] * min(c[1], CAP_A) for c in w) / tot
            t.arch[(a, s, d, o)] = (max(-10240, min(10240, round(level + (m - level) * f))), n)
        for k, (m, n) in self.chara.items():
            t.chara[k] = (max(-10240, min(10240, round(m * f))), n)
        return t


def consolidate(path):
    """Round 141: a table from every choice in the diary, each one weighing the same (the table that learns forgets all but
    the last few hundred of a cell). A choice is compared with the others of its situation at the same ki, and a kind of
    fighter with few tries leans on the others. Nothing by character: between one half of the diary and the other the
    real difference is +-3 and the error of a cell +-13. Built from
    one half and measured on the other, at 2.5 it gives two thirds more than the table that learns. (table, choices)"""
    rows = []
    try:
        with open(path, encoding='ascii', errors='replace') as f:
            for line in f:
                v = line.split()
                if len(v) != 12 or v[0] != 't':
                    continue
                try:
                    a, _, s, d, o, r, ki = (int(x) for x in v[1:8])
                except ValueError:
                    continue
                if 0 <= a < ARCHS and 0 <= s < STATES and 0 <= d < DISTS and 0 <= o < OPTS and abs(r) <= REW_MAX:
                    rows.append((a, s, d, o, r, min(max(ki, 0) // 30, 2)))
    except OSError:
        pass

    def add(c, k, r):
        q = c.setdefault(k, [0, 0])
        q[0] += r
        q[1] += 1
    same, level, cell, pool = {}, {}, {}, {}
    for a, s, d, o, r, k in rows:
        add(same, (a, s, d, k), r)
        add(level, (a, s, d), r)
    for a, s, d, o, r, k in rows:
        q = same[(a, s, d, k)]
        add(cell, (a, s, d, o), r - q[0] / q[1])
        add(pool, (s, d, o), r - q[0] / q[1])
    t = Table()
    for (a, s, d, o), (x, n) in cell.items():
        p, m = pool[(s, d, o)]
        lean = POOL * m / (m + POOL)
        v = level[(a, s, d)][0] / level[(a, s, d)][1] + (x + lean * p / m) / (n + lean)
        t.arch[(a, s, d, o)] = (max(-10240, min(10240, round(16 * v))), min(60000, round(n + lean)))
    return t, len(rows)


def check(rec):
    h = 2166136261
    for v in rec:
        h = ((h ^ (v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
    return h & 0x7FFFFFFF


def read_table(path):
    """(table, the lines that are not cells)"""
    t, other = Table(), []
    try:
        lines = Path(path).read_text('utf-8', 'replace').splitlines()
    except OSError:
        return t, other
    for line in lines[1:]:
        f = line.split()
        if not f or f[0] != 'c':
            if f and f[0][0] != '#':
                other.append(line)
            continue
        try:
            r = [int(x) for x in f[1:9]]
        except ValueError:
            continue
        if len(r) != 8 or check(r[:7]) != r[7] or not (1 <= r[6] <= 60000):
            continue
        if r[0] == 0:
            t.arch[tuple(r[1:5])] = (r[5], r[6])
        elif r[0] == 1:
            t.chara[(r[1], r[3], r[4])] = (r[5], r[6])
    return t, other


def write_table(path, t, head='', other=()):
    out = ['BT3_L129 v1', '# ' + (head or 'Round 132')] + list(other)
    for (a, s, d, o), (m, n) in sorted(t.arch.items()):
        r = [0, a, s, d, o, m, n]
        out.append('c ' + ' '.join(map(str, r + [check(r)])))
    for (c, d, o), (m, n) in sorted(t.chara.items()):
        r = [1, c, 0, d, o, m, n]
        out.append('c ' + ' '.join(map(str, r + [check(r)])))
    put(path, '\n'.join(out) + '\n')


class Tactics:
    """Round 133: how much each tactic gives over not using it (port/include/ai_r133_context.h, mod_r133_tactics.inc)."""
    RULES, KEEP, FEATS = 47, 48, 23

    def __init__(self, path=None):
        self.r, self.k, self.g, self.t = {}, {}, {}, {}
        try:
            lines = Path(path).read_text('utf-8', 'replace').splitlines() if path else []
        except OSError:
            lines = []
        for line in lines[1:]:
            f = line.split()
            if not f or f[0] not in 'rkgt':
                continue
            try:
                v = [int(x) for x in f[1:]]
            except ValueError:
                continue
            if f[0] == 't' and len(v) == 5:
                self.t[v[0]] = v[1:4]
            elif f[0] != 't' and len(v) == 4 and v[3] > 0:
                getattr(self, f[0])[(v[0], v[1])] = (v[2], v[3])

    @staticmethod
    def _add(cells, key, r, cap):
        m, n = cells.get(key, (0, 0))
        n = min(n + 1, 60000)
        den = min(n, cap)
        d = max(-320, min(320, r)) * 16 - m
        m += tdiv(d + den // 2 if d >= 0 else d - den // 2, den)
        cells[key] = (max(-5120, min(5120, m)), n)

    def learn(self, v):
        rule, done, arch, st, dist, ki, hp, habit, chara, r = v
        if not 0 <= rule < 64:
            return
        if done:
            t = self.t.setdefault(rule, [0, 0, 0])
            t[0], t[1], t[2] = t[0] + 1, t[1] + (r > 0), t[2] + r
        if rule >= self.RULES or not 0 <= arch < 4:
            return
        g = self.g.get((rule, arch), (0, 0))
        if not done:
            self._add(self.g, (rule, arch), r, 256)
            return
        if g[1] < 8:
            return
        r -= tdiv(g[0], 16)
        bins = [min(max(x, 0), n - 1) + o for x, n, o in ((arch, 4, 0), (st, 6, 4), (dist, 3, 10), (ki, 3, 13), (hp, 3, 16), (habit, 4, 19))]
        kind = self.r.get((rule, bins[0]), (0, 0))
        if 0 <= chara < CHARAS and kind[1] >= 8:
            self._add(self.k, (chara, rule), r - tdiv(kind[0], 16), 64)
        for b in bins:
            self._add(self.r, (rule, b), r, 256)

    def write(self, path):
        out = ['BT3_R133 v1', '# Round 133: from the trainer']
        for tag in 'rkg':
            out += [f'{tag} {a} {b} {m} {n}' for (a, b), (m, n) in sorted(getattr(self, tag).items())]
        out += [f't {a} {v[0]} {v[1]} {v[2]} 0' for a, v in sorted(self.t.items())]
        put(path, '\n'.join(out) + '\n')


def put(path, text):
    """Whole or not at all; a copy may be reading it at that moment."""
    tmp = Path(str(path) + '.tmp')
    tmp.write_text(text, 'utf-8', newline='\n')
    for k in range(40):
        try:
            os.replace(tmp, path)
            return
        except PermissionError:
            time.sleep(0.05)
    os.replace(tmp, path)


class Sprt:
    """Paired differences, per mille. The same test as ai_r126_sprt (30, 40, 80, 600, +-768)."""
    def __init__(self, n=0, s=0, q=0):
        self.n, self.s, self.q = n, s, q

    def add(self, d):
        d = max(-10000, min(10000, d))
        self.n, self.s, self.q = self.n + 1, self.s + d, self.q + d * d

    def var(self):
        if self.n < 2:
            return 1600
        return max(1600, max(0, self.n * self.q - self.s * self.s) // (self.n * (self.n - 1)))

    def mean(self):
        return self.s / self.n if self.n else 0.0

    def se(self):
        return (self.var() / self.n) ** 0.5 if self.n else 999.0

    def verdict(self, delta=30, lo_n=80, hi_n=600, bound=768):
        if self.n < lo_n:
            return 0
        llr = tdiv(256 * delta * (2 * self.s - self.n * delta), 2 * self.var())
        return 1 if llr >= bound else -1 if llr <= -bound else 2 if self.n >= hi_n else 0


def judge(champ, panel, need=60):
    """0 go on, 1 passes, -1 worse than the champion, 2 no difference, -2 worse against somebody (second value: whom).
    Several comparisons, looked at after every pair: it takes the mean plus two errors and a half under the margin."""
    v = champ.verdict(DELTA, MIN_PAIRS, MAX_PAIRS)
    if v in (-1, 2):
        return v, None
    ready = True
    for m, s in panel.items():
        if s.n < need:
            ready = False
            continue
        margin = 20 if STYLE <= m < OLD else 25
        if s.mean() + 2.5 * s.se() < -margin:
            return -2, m
    return (1 if v == 1 and ready else 0), None


def rival_weight(rec):
    """More of who beats it, never none of anybody. rec: decayed wins and fights."""
    loss = 1000 - (rec[0] + 2) * 1000 / (rec[1] + 4)
    return loss * loss / 1000 + 80


def tv_distance(a, b, least=30):
    """0..1000: how differently two play, averaged over the situations both have seen enough. (value, situations)"""
    tot, n = 0.0, 0
    for k in a:
        x, y = a[k], b.get(k)
        if y is None or sum(x) < least or sum(y) < least:
            continue
        sx, sy = sum(x), sum(y)
        tot += 500 * sum(abs(p / sx - q / sy) for p, q in zip(x, y))
        n += 1
    return (tot / n if n else 0.0), n


# ---- the trainer ----
def kill_with_us():
    """Windows: a job that ends the copies with this program, however it ends (its window closed, for instance)."""
    if os.name != 'nt':
        return None
    import ctypes
    from ctypes import wintypes as w

    class Basic(ctypes.Structure):
        _fields_ = [('a', ctypes.c_int64), ('b', ctypes.c_int64), ('flags', w.DWORD), ('c', ctypes.c_size_t), ('d', ctypes.c_size_t),
                    ('e', w.DWORD), ('f', ctypes.c_size_t), ('g', w.DWORD), ('h', w.DWORD)]

    class Extended(ctypes.Structure):
        _fields_ = [('basic', Basic), ('io', ctypes.c_uint64 * 6), ('m', ctypes.c_size_t * 4)]
    k = ctypes.WinDLL('kernel32', use_last_error=True)
    k.CreateJobObjectW.restype = w.HANDLE
    k.SetInformationJobObject.argtypes = [w.HANDLE, ctypes.c_int, ctypes.c_void_p, w.DWORD]
    k.AssignProcessToJobObject.argtypes = [w.HANDLE, w.HANDLE]
    job = k.CreateJobObjectW(None, None)
    info = Extended()
    info.basic.flags = 0x2000  # JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE
    if not job or not k.SetInformationJobObject(job, 9, ctypes.byref(info), ctypes.sizeof(info)):
        return None
    return lambda p: k.AssignProcessToJobObject(job, int(p._handle))


def no_click_freeze():
    """Windows: a click inside the console starts a selection, and the program then stops at its next line of text until
    the selection ends. Turns that off for this window; gives back what puts it as it was."""
    if os.name != 'nt':
        return lambda: None
    import ctypes
    from ctypes import wintypes as w
    k = ctypes.WinDLL('kernel32', use_last_error=True)
    k.GetStdHandle.restype = w.HANDLE
    k.GetConsoleMode.argtypes = [w.HANDLE, ctypes.POINTER(w.DWORD)]
    k.SetConsoleMode.argtypes = [w.HANDLE, w.DWORD]
    h, mode = k.GetStdHandle(w.DWORD(-10)), w.DWORD()  # STD_INPUT_HANDLE
    if not k.GetConsoleMode(h, ctypes.byref(mode)):  # not a console: nothing to click on
        return lambda: None
    was = mode.value | 0x80  # ENABLE_EXTENDED_FLAGS, without which the next one is not read
    k.SetConsoleMode(h, was & ~0x40)  # ENABLE_QUICK_EDIT_MODE
    return lambda: k.SetConsoleMode(h, was)


class Trainer:
    def __init__(self, game, copies, exe=None, root=None, quiet=False, keep_out=False):
        self.keep_out = keep_out  # (tests: nothing is written into the game's folder)
        self.game, self.copies = Path(game), copies
        self.exe = Path(exe) if exe else self.game / 'Tenkaichi3Decomp.exe'
        self.data = self.game / 'data'
        rt = self.game / 'data-root.txt'
        if rt.exists():
            self.data = Path(rt.read_text('utf-8-sig').strip()).expanduser().resolve()
        self.root = Path(root) if root else self.game / 'entrenamiento'
        self.root.mkdir(parents=True, exist_ok=True)
        self.quiet = quiet
        self.tie = kill_with_us()
        self.pending = False
        self.procs, self.offs, self.seen, self.born = {}, {}, {}, {}
        self.tries = self.fights = self.pairs = 0
        self.hist, self.new_tries, self.t0 = {}, 0, time.time()
        self.seq_exam = {}
        self.xfights = 0
        self.orders_at = 0
        self.a, self.other = read_table(self.game / 'bt3_cpu_learn_r129.txt')
        self.tac = Tactics(self.game / 'bt3_cpu_tactics_r133.txt')  # round 133
        self.c = self.x = None
        self.olds = []
        s = {}
        try:
            s = json.loads((self.root / 'estado.json').read_text('utf-8'))
        except (OSError, ValueError):
            pass
        if s.get('pending'):  # the last training could not put it in the game's folder (it was open)
            t, o = read_table(self.root / 'aprendido.txt')
            if t.arch:
                self.a, self.other = t, o
            if (self.root / 'tacticas.txt').exists():
                self.tac = Tactics(self.root / 'tacticas.txt')
        self.gen = next((int(l.split()[4]) for l in self.other if l.startswith('ab ') and len(l.split()) == 9), 0)
        if self.gen > 0:
            f = self.root / 'campeon.txt'
            self.c = read_table(f if s.get('pending') and f.exists() else self.game / 'bt3_cpu_champion_r129.txt')[0]
        self.seq, self.exam_id = s.get('seq', 0), s.get('exam_id', 0)
        self.total = s.get('total', 0)
        self.new_tries = s.get('new_tries', self.total if not self.exam_id else 0)  # the way to the next exam goes on
        self.scale = s.get('scale', 0)
        self.history = s.get('history', [])
        self.rec = {int(k): v for k, v in s.get('rec', {}).items()}
        self.phase, self.champ, self.panel = 'entrenar', Sprt(), {}
        self.confirm = Sprt()
        try:
            kept = (self.game / 'bt3_cpu_expert_r169.txt').read_text('utf-8', 'replace')
        except OSError:
            kept = ''
        self.xn = expertos.Experts(s.get('expertos'), kept)
        if self.gen == 0:
            self.xn.reviewing = False  # nothing learnt to look at
        for k in range(s.get('olds', 0)):
            self.olds.append(read_table(self.root / f'antiguo_{k}.txt')[0])
        if s.get('gen') == self.gen and s.get('phase') in ('examen', 'confirmar'):
            self.x = read_table(self.root / 'aspirante.txt')[0]
            self.phase = s['phase']
            self.champ, self.confirm = Sprt(*s['champ']), Sprt(*s['confirm'])
            self.panel = {int(k): Sprt(*v) for k, v in s['panel'].items()}
            if s.get('method') != METHOD:  # an exam of the old rules, which hardly anything could pass
                self.end_exam(2, f'Examen antiguo cerrado ({self.champ.mean():+.0f} por mil en {self.champ.n} parejas): empieza el de la ronda 141.')
                self.phase, self.x, self.scale, self.new_tries = 'entrenar', None, 0, FIRST_TRIES

    def say(self, text):
        line = time.strftime('%H:%M:%S  ') + text
        if not self.quiet:
            print(line, flush=True)
        with (self.root / 'entrenamiento.log').open('a', encoding='utf-8') as f:
            f.write(time.strftime('%Y-%m-%d ') + line + '\n')

    def champ_mode(self):
        return 2 if self.gen > 0 else 0

    def rivals(self):
        """Who the challenger must not do worse against: the styles, the first CPU, the old champions."""
        r = [STYLE + k for k in range(len(STYLES))] + [OLD + k for k in range(len(self.olds))]
        return r + ([0] if self.gen > 0 else [])

    def name(self, m):
        return ('la CPU de la ronda 128' if m == 0 else 'el campeon' if m == 2 else STYLES[m - STYLE] if m < OLD
                else f'campeon antiguo {m - OLD + 1}')

    def save(self):
        self.pending = not self.publish(True)
        if self.pending:
            keep = [l for l in self.other if not l.startswith(('ab ', 'r130 '))]
            write_table(self.root / 'aprendido.txt', self.a, 'not in the game yet', [f'ab 0 0 0 {self.gen} {int(self.gen == 0)} 0 0 0', 'r130 1'] + keep)
            self.tac.write(self.root / 'tacticas.txt')
            if self.c is not None:
                write_table(self.root / 'campeon.txt', self.c)
        if self.x is not None:
            write_table(self.root / 'aspirante.txt', self.x, 'the frozen challenger')
        put(self.root / 'estado.json', json.dumps(dict(
            seq=self.seq, method=METHOD, pending=self.pending, exam_id=self.exam_id, gen=self.gen, scale=self.scale, history=self.history, rec=self.rec,
            olds=len(self.olds), phase=self.phase, champ=[self.champ.n, self.champ.s, self.champ.q], total=self.total, new_tries=self.new_tries,
            confirm=[self.confirm.n, self.confirm.s, self.confirm.q],
            panel={k: [v.n, v.s, v.q] for k, v in self.panel.items()}, expertos=self.xn.state())))

    def orders(self, dirs=None):
        """New tables and rivals for the copies; they take them between two pairs."""
        self.seq += 1
        self.seq_exam[self.seq] = self.exam_id
        self.orders_at = time.time()
        exam = self.phase != 'entrenar'
        rows = [f'BT3_SYNC v1 {self.seq}', f'exam {int(exam)}', f'olds {len(self.olds)}']
        old = [m for m in self.rivals() if m == 0 or m >= OLD]
        sty = [m for m in self.rivals() if STYLE <= m < OLD]
        for group, share in ((sty, 350), (old, 300 if old else 0), ([self.champ_mode()], 350 if old else 650)):
            w = {m: rival_weight(self.rec.get(m, [0, 0])) for m in group}
            for m in group:
                rows.append(f'train {m} {max(1, round(share * 10 * w[m] / sum(w.values())))}')
        if self.phase == 'confirmar':
            rows.append(f'panel {self.champ_mode()} 100')
        elif exam:
            rows.append(f'panel {self.champ_mode()} {1000 if self.champ.n < MAX_PAIRS else 1}')
            for m in self.rivals():  # the ones still short of pairs first
                rows.append(f'panel {m} {40 if self.panel.get(m, Sprt()).n < 60 else 15}')
        for d in dirs or [self.dir(k) for k in range(self.copies)]:
            head = [f'ab 0 0 0 {self.gen} 0 0 0 0', 'r130 1']
            keep = [l for l in self.other if not l.startswith(('ab ', 'r130 '))]
            write_table(d / 'bt3_cpu_learn_r129.txt', self.a, 'round 132: for a copy of the trainer', head + keep)
            if self.c is not None:
                write_table(d / 'bt3_cpu_champion_r129.txt', self.c)
            if self.x is not None:
                write_table(d / 'bt3_cpu_challenger_r132.txt', self.x)
            for k, t in enumerate(self.olds):
                write_table(d / f'bt3_cpu_old_{k}.txt', t)
            self.tac.write(d / 'bt3_cpu_tactics_r133.txt')
            put(d / 'bt3_cpu_expert_r169.txt', self.xn.text())
            put(d / 'bt3_cpu_expert_try.txt', self.xn.orders())
            put(d / 'bt3_train_sync.txt', '\n'.join(rows) + '\n')  # last: the copies look at this one

    # -- the copies --
    def dir(self, k):
        return self.root / f'copia{k}'

    def environment(self):
        src = (self.game / 'app.pyw').read_text('utf-8')
        m = re.search(r'def game_environment\(\):.*?\n    return env\n', src, re.S)
        if not m:
            raise SystemExit('app.pyw: no game_environment()')
        ns = dict(os=os, APP=self.game, DATA=self.data)
        exec(m[0], ns)  # the launcher's own environment, without opening its window
        return ns['game_environment']()

    def prepare(self, k):
        d = self.dir(k)
        (d / 'data').mkdir(parents=True, exist_ok=True)
        for f in d.glob('bt3_*'):  # (written by the last run of this same copy)
            if f.is_file():
                f.unlink()
        skip = ('pending', 'crash', 'battle_events', 'learn_r129', 'champion', 'challenger', 'watchdog', 'autobattle')
        for f in self.game.glob('bt3_*.t*'):
            if f.suffix in ('.txt', '.tsv') and f.stat().st_size < 2_000_000 and not any(s in f.name for s in skip):
                shutil.copy2(f, d / f.name)
        if not (d / 'data/saves').exists():
            shutil.copytree(self.data / 'saves', d / 'data/saves')
        text = (self.data / 'bt3_settings.txt').read_text('utf-8', 'replace')
        want = dict(auto_battles=1, auto_battles_count=0, auto_battles_turbo=64, auto_battles_relaunch=0, train_worker=1,
                    auto_battles_runs=int(time.time()) % 1000000 + k * 7919, cpu_learn_r129=1, cpu_paired_ab=1, active_ragdolls=0,
                    cpu_ladder_auto_battles=5, auto_battles_even=1)
        for name, v in want.items():
            text = re.sub(rf'(?m)^{name}=.*\n?', '', text)
            text += ('' if text.endswith('\n') or not text else '\n') + f'{name}={v}\n'
        put(d / 'data/bt3_settings.txt', text)

    def start(self, k):
        d = self.dir(k)
        self.prepare(k)
        self.orders([d])
        env = self.environment()
        env.update(BT3_GS='none', SDL_VIDEODRIVER='dummy', SDL_AUDIODRIVER='dummy', BT3_NOSOUND='1',
                   BT3_HEAPCHK='1',  # says where the game's memory was first damaged, should it happen
                   BT3_SETTINGS=str(d / 'data/bt3_settings.txt'), BT3_SAVES=str(d / 'data/saves'),
                   BT3_AUTOBATTLE_RESUME='1', BT3_AB_WATCHDOG='1')
        flags = getattr(subprocess, 'CREATE_NO_WINDOW', 0) | getattr(subprocess, 'BELOW_NORMAL_PRIORITY_CLASS', 0)
        with open(d / 'salida.txt', 'w') as out:
            self.procs[k] = subprocess.Popen([str(self.exe)], cwd=d, env=env, stdin=subprocess.DEVNULL, stdout=out,
                                             stderr=subprocess.STDOUT, creationflags=flags)
        if self.tie:
            self.tie(self.procs[k])
        self.offs[k] = 0
        self.seen[k] = self.born[k] = time.time()

    def stop(self, k):
        p = self.procs.pop(k, None)
        if p and p.poll() is None:
            p.kill()
            p.wait()

    # -- the diaries --
    def take(self, line):
        f = line.split()
        try:
            v = [int(x) for x in f[1:]]
        except ValueError:
            return
        if f[0] == 't' and len(v) == 11:
            self.a.learn(v[0], v[1], v[2], v[3], v[4], v[5])
            if 0 <= v[4] < OPTS:
                self.hist.setdefault(v[10], {}).setdefault((v[2], v[3]), [0] * OPTS)[v[4]] += 1
            self.tries += 1
            self.total += 1
            self.new_tries += 1
        elif f[0] == 'x':
            self.xn.take(v)
            self.xfights += 1
        elif f[0] == 'z' and len(v) == 10:
            self.tac.learn(v)
        elif f[0] == 'w' and len(v) == 3:
            self.fights += 1
            if v[2] >= 0:
                r = self.rec.setdefault(v[1], [0.0, 0.0])
                r[0], r[1] = r[0] * 0.95 + v[2], r[1] * 0.95 + 1
        elif f[0] == 'p' and len(v) == 3:
            self.fights += 2
            self.pairs += 1
            if self.seq_exam.get(v[0]) != self.exam_id or self.phase == 'entrenar':
                return
            if self.phase == 'confirmar':
                if v[1] == self.champ_mode():
                    self.confirm.add(v[2])
            elif v[1] == self.champ_mode():
                self.champ.add(v[2])
            else:
                self.panel.setdefault(v[1], Sprt()).add(v[2])

    def collect(self):
        for k in list(self.procs):
            p = self.dir(k) / 'bt3_train_diary.txt'
            try:
                with p.open('rb') as f:
                    f.seek(self.offs[k])
                    raw = f.read()
            except OSError:
                continue
            cut = raw.rfind(b'\n') + 1
            if cut:
                self.offs[k] += cut
                self.seen[k] = time.time()
                with (self.root / 'diario.txt').open('ab') as f:  # kept: to study it later
                    f.write(raw[:cut])
                for line in raw[:cut].decode('ascii', 'replace').splitlines():
                    if line:
                        self.take(line)

    # -- the exam --
    def new_challenger(self):
        self.exam_id += 1
        t, n = consolidate(self.root / 'diario.txt')
        if n < FIRST_TRIES:  # not enough of it written down
            t, n = self.a, self.total
        self.x = t.scaled(SCALES[self.scale % len(SCALES)])
        self.phase, self.champ, self.panel, self.confirm = 'examen', Sprt(), {m: Sprt() for m in self.rivals()}, Sprt()
        self.new_tries = 0
        self.say(f'Aspirante {self.exam_id} congelado (sigue lo aprendido al {SCALES[self.scale % len(SCALES)] * 100:.0f} %, {n} decisiones): empieza su examen.')
        self.orders()
        self.save()

    def end_exam(self, how, text):
        self.history.append(dict(when=time.strftime('%Y-%m-%d %H:%M'), exam=self.exam_id, how=how, text=text,
                                 mean=round(self.champ.mean(), 1), n=self.champ.n, scale=SCALES[self.scale % len(SCALES)]))
        self.say(text)

    def decide_experts(self):
        d = self.xn.decide()
        for t in self.xn.said:
            self.say(t)
            self.history.append(dict(when=time.strftime('%Y-%m-%d %H:%M'), exam=self.exam_id, how=0, text=t, mean=0, n=0, scale=0))
        self.xn.said = []
        if d == 'olvidar' and self.gen > 0:  # what was learnt does harm now: kept aside, not deleted
            write_table(self.root / f'retirado_gen{self.gen}.txt', self.c, 'round 169: worse than nothing learnt')
            self.gen, self.c, self.x, self.phase, self.olds = 0, None, None, 'entrenar', []
            self.exam_id += 1
            self.champ, self.panel, self.confirm, self.new_tries = Sprt(), {}, Sprt(), 0
        if d:
            self.orders()
            self.save()

    def decide(self):
        if self.phase == 'entrenar':
            if self.new_tries >= FIRST_TRIES:
                self.new_challenger()
            return
        if self.phase == 'confirmar':
            if self.confirm.n < CONFIRM_PAIRS:
                return
            if self.confirm.mean() >= 0:
                if self.gen > 0:
                    if len(self.olds) >= MAX_OLD:
                        self.olds.pop(1)  # the first one always stays
                    self.olds.append(self.c)
                    for k, t in enumerate(self.olds):
                        write_table(self.root / f'antiguo_{k}.txt', t)
                self.c, self.gen = self.x, self.gen + 1
                self.end_exam(1, f'NUEVO CAMPEON, generacion {self.gen}: +{self.champ.mean():.0f} por mil en {self.champ.n} parejas '
                                 f'y +{self.confirm.mean():.0f} en {self.confirm.n} de confirmacion.')
                self.rec = {}
            else:
                self.end_exam(0, f'No se confirma ({self.confirm.mean():+.0f} por mil en {self.confirm.n} parejas nuevas): fue suerte.')
                self.scale += 1
            self.new_challenger()
            return
        v, who = judge(self.champ, self.panel)
        if v == 0:
            return
        if v == 1:
            self.phase = 'confirmar'
            self.exam_id += 1  # only fresh pairs count
            self.say(f'Pasa el examen: +{self.champ.mean():.0f} por mil en {self.champ.n} parejas. Lo confirmo con {CONFIRM_PAIRS} nuevas.')
            self.orders()
            self.save()
            return
        self.end_exam(v, 'Descartado: ' + (
            f'{"pierde contra el campeon" if self.champ.mean() < -self.champ.se() else "no mejora al campeon"} ({self.champ.mean():+.0f} por mil en {self.champ.n} parejas).' if v == -1 else
            f'no se nota la diferencia ({self.champ.mean():+.0f} por mil en {self.champ.n} parejas).' if v == 2 else
            f'empeora contra {self.name(who)} ({self.panel[who].mean():+.0f} por mil en {self.panel[who].n} parejas).'))
        self.scale += 1
        self.new_challenger()

    # -- the player's own files --
    def game_open(self):
        if os.name != 'nt':
            return False
        ours = {p.pid for p in self.procs.values()}
        out = subprocess.run(['tasklist', '/FI', 'IMAGENAME eq Tenkaichi3Decomp.exe', '/NH', '/FO', 'CSV'], capture_output=True,
                             text=True, creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0)).stdout
        pids = [int(x) for x in re.findall(r'^"[^"]*","(\d+)"', out, re.M)]
        return any(p not in ours for p in pids)

    def publish(self, quiet=False):
        """What was learnt, into the game's folder. Not while the player's game is open: it would write over it."""
        if self.keep_out:
            return False
        if self.game_open():
            if not quiet:
                self.say('El juego esta abierto: lo aprendido se pondra cuando se cierre.')
            return False
        path = self.game / 'bt3_cpu_learn_r129.txt'
        now = read_table(path)[1]
        old = next((l.split() for l in now if l.startswith('ab ') and len(l.split()) == 9), ['ab'] + ['0'] * 8)
        won = max(int(old[6]), sum(1 for h in self.history if h['how'] == 1))
        lost = int(old[7])
        head = [f'ab 0 0 0 {self.gen} {int(self.gen == 0)} {won} {lost} {old[8]}', 'r130 1']
        for n in ('bt3_cpu_learn_r129.txt', 'bt3_cpu_champion_r129.txt'):  # the ones before the first training stay
            if (self.game / n).exists() and not (self.root / (n + '.antes')).exists():
                shutil.copy2(self.game / n, self.root / (n + '.antes'))
        if self.c is not None:
            write_table(self.game / 'bt3_cpu_champion_r129.txt', self.c, f'Round 132: the champion, generation {self.gen}')
        if self.x is not None:
            write_table(self.game / 'bt3_cpu_challenger_r132.txt', self.x, 'Round 132: the frozen challenger, the one being measured')
        self.tac.write(self.game / 'bt3_cpu_tactics_r133.txt')
        put(self.game / 'bt3_cpu_expert_r169.txt', self.xn.text())
        write_table(path, self.a, 'Round 129/132', head + [l for l in now if not l.startswith(('ab ', 'r130 '))])
        return True

    def report(self):
        h = max(1e-6, (time.time() - self.t0) / 3600)
        out = ['ENTRENAMIENTO DE LA CPU SIN PANTALLA (ronda 132)', time.strftime('%Y-%m-%d %H:%M'), '',
               f'{max(self.fights, self.xfights)} peleas en {h * 60:.0f} min ({max(self.fights, self.xfights) / h:.0f} por hora) con {len(self.procs)} copias; '
               f'{self.tries} decisiones en esta sesion, {self.total} en total.',
               f'Campeon: generacion {self.gen}' + (' (la CPU de la ronda 128)' if not self.gen else '') + f'. Fase: {self.phase}.']
        out.append(self.xn.line())
        if self.phase == 'entrenar':
            out.append(f'Aprendiendo antes del primer examen: {self.new_tries} de {FIRST_TRIES} decisiones.')
        else:
            out.append(f'Aspirante contra el campeon: {self.champ.n} parejas, {self.champ.mean():+.0f} por mil (+-{self.champ.se():.0f}).')
            if self.phase == 'confirmar':
                out.append(f'Confirmacion: {self.confirm.n} de {CONFIRM_PAIRS} parejas, {self.confirm.mean():+.0f} por mil.')
            out.append('Mejora respecto al campeon contra cada rival:')
            out += [f'  {self.name(m)}: {s.mean():+.0f} por mil (+-{s.se():.0f}, {s.n} parejas)' for m, s in sorted(self.panel.items()) if s.n]
        ds = [(tv_distance(self.hist[STYLE + a], self.hist[STYLE + b]), a, b) for a in range(6) for b in range(a)
              if STYLE + a in self.hist and STYLE + b in self.hist]
        ds = [(d[0], a, b) for d, a, b in ds if d[1] >= 3]
        if ds:
            d, a, b = min(ds)
            out.append(f'Los dos estilos que mas se parecen al jugar: {STYLES[a]} y {STYLES[b]}, un {d / 10:.0f} % distintos.')
        if self.history:
            out += ['', 'Examenes:'] + [f'  {x["when"]}  {x["text"]}' for x in self.history[-15:]]
        put(self.root / 'informe.txt', '\n'.join(out) + '\n')
        return out

    def run(self, hours):
        for k in range(self.copies):
            self.start(k)
        self.say(f'{self.copies} copias en marcha sin pantalla. Ctrl+C para parar.')
        end = time.time() + hours * 3600 if hours > 0 else float('inf')
        told, quick = time.time(), 0
        try:
            while time.time() < end and not (self.root / 'parar.txt').exists():
                time.sleep(3)
                self.collect()
                self.decide()
                self.decide_experts()
                now = time.time()
                for k in list(self.procs):
                    rc = self.procs[k].poll()
                    if rc is None and now - self.seen[k] < 240 and now - self.born[k] < 5400:
                        continue
                    if rc is None and now - self.seen[k] < 240:
                        why = None  # an hour and a half: a fresh start keeps its logs and memory small
                    else:
                        why = f'se cerro (codigo {rc})' if rc is not None else 'lleva 4 minutos sin acabar una pelea'
                        quick = quick + 1 if now - self.born[k] < 60 else 0
                    self.stop(k)
                    if why:
                        self.say(f'Copia {k}: {why}; la vuelvo a abrir.')
                        for n in ('bt3_crash.txt', 'salida.txt'):
                            if (self.dir(k) / n).exists():
                                shutil.copy2(self.dir(k) / n, self.root / f'fallo_{int(now)}_{k}_{n}')
                    if quick >= 6:
                        self.say('Las copias se cierran nada mas abrir: lo dejo.')
                        return
                    self.start(k)
                if now - self.orders_at > 600:
                    self.orders()
                    self.save()
                if now - told >= 60:
                    told = now
                    r = self.report()
                    self.say(' '.join(r[3:7]))
        except KeyboardInterrupt:
            self.say('Parando.')
        finally:
            for k in list(self.procs):
                self.stop(k)
            self.report()
            self.save()
            self.say('El juego esta abierto: lo aprendido queda guardado y entrara en el proximo entrenamiento.' if self.pending
                     else 'Lo aprendido ya esta en el juego.')


def main():
    p = argparse.ArgumentParser(description='Entrena la CPU sin pantalla')
    p.add_argument('--copias', type=int, default=max(1, min(4, (os.cpu_count() or 2) // 2)))
    p.add_argument('--horas', type=float, default=0)
    p.add_argument('--juego', default=str(Path(__file__).resolve().parent))
    p.add_argument('--exe')
    p.add_argument('--carpeta')
    p.add_argument('--sin-publicar', action='store_true', help='no escribe en la carpeta del juego')
    a = p.parse_args()
    t = Trainer(a.juego, max(1, min(16, a.copias)), a.exe, a.carpeta, keep_out=a.sin_publicar)
    if (t.root / 'parar.txt').exists():
        (t.root / 'parar.txt').unlink()
    back = no_click_freeze()
    try:
        t.run(a.horas)
    finally:
        back()


if __name__ == '__main__':
    main()
