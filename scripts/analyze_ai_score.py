#!/usr/bin/env python3
"""Rounds 63-69: CPU score of the fights in a game.log (or a part of it).
   python -I scripts/analyze_ai_score.py <game.log> [<other.log> ...]
   Two scores per fighter: the round 52 formula (melee target 40%) and the round 69 one (melee target by archetype:
   rusher 45, hybrid 30, zoner 15, giant 25), plus routes landed and melee share per minute (anti-Goodhart) and the
   events of rounds 64-69."""
import re, sys
from collections import Counter, defaultdict

def analyze(path):
    lines = open(path, encoding='utf-8', errors='ignore').read().splitlines()
    fights = []
    cur = None
    G = Counter()
    combo = defaultdict(Counter)
    dropd = []
    dodge = Counter()
    watchdog = Counter()
    regen_cant = Counter()
    perf = []
    idle_max = 0
    idle_list = []
    mp_short = 0
    for ln in lines:
        if 'cpu fight: start' in ln:
            cur = {'act': defaultdict(Counter), 'dur': None, 'mel': {}, 'ki': {}, 'sup': {}, 'chars': {}, 'arch': {}}
            fights.append(cur)
            continue
        m = re.search(r'auto battle \d+: .*\((\d+) s\)', ln)
        if m and fights:
            fights[-1]['dur'] = int(m.group(1))
        if cur is None:
            continue
        a = cur['act']
        m = re.search(r'cpu style: actor(\d+) chara(\d+)', ln)
        if m: cur['chars'][int(m.group(1))] = int(m.group(2))
        m = re.search(r'cpu report: actor(\d+) .*?\[([a-z ]+), band', ln)
        if m:
            p = m.group(2)
            cur['arch'][int(m.group(1))] = 2 if 'zoner' in p else 0 if ('berserker' in p or 'relentless' in p) else 1
        m = re.search(r'actor(\d+) damage by source: melee ([\d.]+)% ki ([\d.]+)% supers ([\d.]+)%', ln)
        if m:
            i = int(m.group(1)); cur['mel'][i] = float(m.group(2)); cur['ki'][i] = float(m.group(3)); cur['sup'][i] = float(m.group(4))
        # Round 85: what each fighter took by source, melee net balance, stability and MAX POWER Blast 2 reach
        m = re.search(r'actor(\d+) damage taken by source: melee ([\d.]+)% ki ([\d.]+)% supers ([\d.]+)% \| r85 melee net ([+-][\d.]+)%', ln)
        if m:
            cur.setdefault('net', {})[int(m.group(1))] = float(m.group(5)); G['r85_taken_rows'] += 1
        for tag in ('GPU-NO-CMDBUF', 'MDL-TEX-SKIP', 'T-POSE-FALLBACK', 'EFT-SHOT-SKIP'):
            if tag in ln: G['stab:' + tag] += 1
        m = re.search(r'ending and submitting the frame ([\d.]+)', ln)
        if m and float(m.group(1)) >= 500: G['stab:frame>=500ms'] += 1
        m = re.search(r'spends MAX POWER on Blast 2 \(.*d=(\d+)\)', ln)
        if m:
            G['mp_b2'] += 1
            if int(m.group(1)) > 45: G['mp_b2_far'] += 1
        m = re.search(r'cpu combo: actor(\d+) (starts|lands|drops) (.+?)(?: at step (\d+)| \(|$)', ln)
        if m:
            i = int(m.group(1)); kind = m.group(2); route = m.group(3).strip()
            a[i]['combo_' + kind] += 1; combo[route][kind] += 1; G['combo_' + kind] += 1
            if kind == 'drops':
                step = m.group(4) or '?'
                combo[route]['step' + step] += 1
                G['drop_step' + step] += 1
                if 'no hit to confirm' in ln: G['drop_nohit'] += 1
                dm = re.search(r'd=(\d+)', ln)
                if dm: dropd.append(int(dm.group(1)))
        m = re.search(r"cpu super: actor(\d+)'s (Blast 2|Ultimate) \(slot\d+\) (landed|missed)", ln)
        if m:
            i = int(m.group(1)); k = ('b2_' if m.group(2) == 'Blast 2' else 'ub_') + m.group(3)
            a[i][k] += 1; G[k] += 1
        m = re.search(r'actor(\d+) enters MAX POWER with (\d+) ki \(ultimate costs (\d+)\)', ln)
        if m:
            i = int(m.group(1)); a[i]['mp'] += 1; G['mp'] += 1
            if int(m.group(2)) < int(m.group(3)): mp_short += 1
        m = re.search(r"actor(\d+)'s MAX POWER faded unused", ln)
        if m: a[int(m.group(1))]['mp_waste'] += 1; G['mp_waste'] += 1
        if 'fires its ultimate early in MAX POWER' in ln: G['ult_early'] += 1
        m = re.search(r'cpu idle: actor(\d+) stood still (\d+(?:\.\d+)?) s', ln)
        if m:
            s = float(m.group(2)); a[int(m.group(1))]['idle'] += s; G['idle_ev'] += 1; G['idle_s'] += s
            idle_list.append(s); idle_max = max(idle_max, s)
        m = re.search(r"cpu brain: actor(\d+) reads actor\d+'s attack: (\S+)", ln)
        if m: a[int(m.group(1))]['def'] += 1; G['read_' + m.group(2)] += 1
        m = re.search(r'cpu combo rescue: actor(\d+)', ln)
        if m: a[int(m.group(1))]['def'] += 1; G['rescue'] += 1
        m = re.search(r'cpu evade: actor(\d+)', ln)
        if m: a[int(m.group(1))]['def'] += 1; G['evade'] += 1
        m = re.search(r'cpu persona: actor(\d+) lost (\d+)% in', ln)
        if m: a[int(m.group(1))]['hurt'] += 1; G['hurt'] += 1
        m = re.search(r'r26 dodge: chara(\d+)', ln)
        if m: dodge[int(m.group(1))] += 1
        m = re.search(r"technique watchdog: actor(\d+)'s technique (0x[0-9A-Fa-f]+)", ln)
        if m: watchdog[(cur['chars'].get(int(m.group(1))), m.group(2))] += 1
        m = re.search(r'namek regen: actor\d+ chara (\d+) wants', ln)
        if m: regen_cant[int(m.group(1))] += 1
        for k in ('calls off', 'before MAX POWER fades', 'MODEL-FALLBACK', 'REGEN-SKIP', 'fight despair', 'would lose the chain', "reads the rival's habit", 'technique memory', 'aura flames', 'REGEN-USE', 'regen used', 'namek regen: actor', 'cpu ring:', 'beam clash', 'model refused', 'emergency vanish', 'emergency blast', 'z-counter', 'cpu group: actor', 'team assist', 'charges to MAX POWER', 'expert punish', 'Blast 2 at', 'holds its route', 'lift strike', 'heavy finish', 'kaioken', 'Kaioken'):
            if k in ln: G['k:' + k] += 1
        m = re.search(r'fight perf: (\d+) frames, ([\d.]+) fps average, (\d+) frames over 45 ms \(([\d.]+)%\), worst ([\d.]+) ms', ln)
        if m: perf.append((float(m.group(2)), float(m.group(5))))
    # score
    scores = []
    for f in fights:
        dur = f['dur'] or 120
        for i, c in f['act'].items():
            if i not in f['mel']: continue
            mel = min(1.0, f['mel'][i] / 40.0)
            st = c['combo_starts']; cmb = (c['combo_lands'] / st) if st else 0.0
            sh = c['b2_landed'] + c['b2_missed'] + c['ub_landed'] + c['ub_missed']
            acc = ((c['b2_landed'] + c['ub_landed']) / sh) if sh else 0.5
            mpw = 1 - ((c['mp_waste'] / c['mp']) if c['mp'] else 0)
            idle = 1 - min(1.0, (c['idle'] / max(1, dur)) / 0.10)
            dd = c['def'] + c['hurt']; de = (c['def'] / dd) if dd else 0.5
            sc = 0.30*mel + 0.20*cmb + 0.15*acc + 0.10*mpw + 0.10*idle + 0.15*de
            tgt = {0: 45.0, 1: 30.0, 2: 15.0, 3: 25.0}[f['arch'].get(i, 1)]
            sc2 = sc - 0.30*mel + 0.30*min(1.0, f['mel'][i] / tgt)
            scores.append((sc, f['chars'].get(i), dur, mel, cmb, acc, mpw, idle, de, sc2, c['combo_lands'] * 60.0 / max(1, dur)))
    return dict(fights=len(fights), fights_raw=fights, G=G, combo=combo, dropd=dropd, dodge=dodge, watchdog=watchdog, regen_cant=regen_cant,
                perf=perf, idle_max=idle_max, idle_list=idle_list, mp_short=mp_short, scores=scores,
                mel=[v for f in fights for v in f['mel'].values()], ki=[v for f in fights for v in f['ki'].values()], sup=[v for f in fights for v in f['sup'].values()])

def avg(x): return sum(x)/len(x) if x else 0

for name in sys.argv[1:]:
    r = analyze(name)
    G = r['G']
    print('=====', name, 'fights', r['fights'])
    print('damage avg melee %.1f ki %.1f sup %.1f (n=%d)' % (avg(r['mel']), avg(r['ki']), avg(r['sup']), len(r['mel'])))
    print('combo starts %d lands %d drops %d  land%% %.1f' % (G['combo_starts'], G['combo_lands'], G['combo_drops'], 100*G['combo_lands']/max(1, G['combo_starts'])))
    print('drops by step', {k: v for k, v in G.items() if k.startswith('drop_')})
    dd = r['dropd']; print('drop d: n=%d >30:%d >60:%d' % (len(dd), sum(1 for x in dd if x > 30), sum(1 for x in dd if x > 60)))
    for rt, c in sorted(r['combo'].items(), key=lambda kv: -kv[1]['starts']):
        print('   %-45s %s' % (rt, dict(c)))
    print('B2 %d/%d  UB %d/%d' % (G['b2_landed'], G['b2_landed']+G['b2_missed'], G['ub_landed'], G['ub_landed']+G['ub_missed']))
    print('MAXPOWER enters %d faded %d short_ki %d ult_early %d' % (G['mp'], G['mp_waste'], r['mp_short'], G['ult_early']))
    il = r['idle_list']; print('idle events %d total %d s max %d s  >=4s:%d' % (G['idle_ev'], G['idle_s'], r['idle_max'], sum(1 for x in il if x >= 4)))
    print('defense reads', {k: v for k, v in G.items() if k.startswith('read_')}, 'rescue', G['rescue'], 'evade', G['evade'], 'hurt', G['hurt'])
    nets = [v for f in r.get('fights_raw', []) for v in f.get('net', {}).values()]
    print('r85 melee net balance avg %+.1f%% (n=%d, >0: %d)' % (avg(nets), len(nets), sum(1 for x in nets if x > 0)))
    print('r85 MAX POWER Blast 2 %d (far >45: %d)' % (G['mp_b2'], G['mp_b2_far']))
    print('r85 stability', {k[5:]: v for k, v in G.items() if k.startswith('stab:')})
    print('dodge r26', r['dodge'].most_common(8))
    print('watchdog', r['watchdog'].most_common(10))
    print('regen cant', r['regen_cant'].most_common(8))
    print('keys', {k[2:]: v for k, v in G.items() if k.startswith('k:')})
    if r['perf']: print('perf fps avg %.1f min %.1f worst %.0f' % (avg([p[0] for p in r['perf']]), min(p[0] for p in r['perf']), max(p[1] for p in r['perf'])))
    s = r['scores']
    print('SCORE r69 (melee by archetype) mean %.3f   routes landed per minute %.2f' % (avg([x[9] for x in s]), avg([x[10] for x in s])))
    print('SCORE mean %.3f n=%d  parts mel %.2f cmb %.2f acc %.2f mpw %.2f idle %.2f def %.2f' % (avg([x[0] for x in s]), len(s), *[avg([x[k] for x in s]) for k in range(3, 9)]))
    for x in sorted(s, key=lambda t: t[0])[:6]: print('   low', ['%.2f' % v if isinstance(v, float) else v for v in x[:9]])
    for x in sorted(s, key=lambda t: t[0])[-4:]: print('   high', ['%.2f' % v if isinstance(v, float) else v for v in x[:9]])
