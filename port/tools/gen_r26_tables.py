"""Round 26: generate the engine tables of the new fighters from r26_roster_plan.csv + r26_assets_manifest.json.
Writes port/include/{mod_r26_roster.h, mod_r26_chars.inc, mod_r26_slots.inc, r26_cells.inc, r26_era_rows.inc,
r26_formlist.inc, r26_tiers.inc, r26_mechanics.inc}. Rerun after editing the CSV."""
import csv, json, re
from pathlib import Path

ROOT = Path(r"C:\BT3-Native")
INC = ROOT / "runtime" / "port" / "include"
FIRST, LAST = 624, 820  # round 30: + the Multiverse U.9 / U.12 / U.14 / U.8 fighters (809..820)
SKIP = {782, 807, 781, 733, 759, 805}  # round 29c: 728 / 794 / 793 / 804 = Freezer (U.8) 1a / 2a / 3a / 5a Forma;  # round 27: Gryll and his copy removed;  # + Lumaca, Freezer U.8 5a forma (26i); Freezer 5a forma, Bujin and Bido repeats (27)  # Aniraza duplicate; Saganbo / Bergamo costume 2 (wired in mod_super_exp.h)
UNIT = {"": 1, "M": 1e6, "MM": 1e9, "B": 1e12, "T": 1e18}


def power(s):
    m = re.match(r"^([\d.]+)([A-Z]*)$", s.strip())
    num = m.group(1)
    num = float(num.replace(".", "")) if re.match(r"^\d{1,3}(\.\d{3})+$", num) else float(num)
    return num * UNIT[m.group(2)]


rows = {int(r["id"]): r for r in csv.DictReader(open(ROOT / "r26_roster_plan.csv", encoding="utf-8"), delimiter=";")}
voices = {int(k): v for k, v in json.load(open(ROOT / "r26_voice_manifest.json")).items()}
voices.pop(727, None); voices.pop(793, None); voices.pop(794, None)  # round 29c: the old Gryll slots' voices  # round 27: the new Mecha Freezer speaks with the stock Mecha Freezer (donor 96)
costumes = {int(k): v for k, v in json.load(open(ROOT / "r26_assets_manifest.json")).items()}
costumes.update({806: 3, 799: 3, 800: 3, 801: 3, 754: 7, 790: 1, 797: 2})  # 797 Cooler U.8 Forma Final: Trajes 1-2 (round 27ad)  # 790 Barbarian: Traje 1 only (round 27y);  # round 27: XXI, all on the Traje 1 model (Traje 7: Mec. Raichi Full Total) (the ISO's second outfit is Tapion's): normal, Mec. Raichi Multiverse, Mec. Raichi Total; the same three at 20B
costumes.update({737: 2, 813: 4, 820: 2})  # round 30e: Trunks (U.12) Ultra SSJ, his 4 ISO outfits  # round 30: Cooler (U.8) 3a Traje 2 (copy), Trunks USSJ Traje 2 (copy), Majin Cooler
costumes.update({724: 2, 728: 2, 793: 2, 794: 2, 803: 2, 804: 1})  # 29d: 804 has one outfit (its file 2 is Tapion), 803 the two Trajes  # round 29c: Satan SSJ Trajes 1-2; Freezer (U.8): Traje 1 (5a forma) and Traje 2 (Majin)  # round 27: Cold = Ginyu Trajes 1..3 (all on the Traje 1 model): every form, up to Forma Final, up to the 5a forma
ids = sorted(i for i in rows if i not in SKIP and i in costumes)
parent = {}
for i in ids:
    m = re.match(r"^(\d+)", rows[i]["sale_de"])
    if m and int(m.group(1)) in costumes:
        parent[i] = int(m.group(1))


def root(i):
    while i in parent:
        i = parent[i]
    return i


chains = {}
for i in ids:
    chains.setdefault(root(i), []).append(i)
for r in chains:
    chains[r].sort(key=lambda i: power(rows[i]["poder"]))
EXTRA = {642: [642, 645], 709: [709, 712]}  # Paparoni -> Anilaza (the 4-man fusion); Anilaza stays a selectable fighter too

FEMALE = {809, 815, 629, 630, 635, 663, 676, 689, 690, 697, 709, 710, 711, 712, 715, 755, 756, 775}
YOUNG_F = {763, 788, 792}
DONOR = {728: 91, 793: 93, 794: 92, 645: 87, 716: 131, 717: 77, 718: 111, 719: 156, 723: 17, 724: 55, 725: 48, 729: 31, 730: 32, 731: 36,
         732: 36, 795: 38, 733: 94, 734: 96, 735: 126, 796: 126, 737: 126, 797: 127, 798: 127, 738: 107, 713: 58,
         714: 61, 744: 118, 745: 120, 746: 121, 747: 123, 748: 129, 754: 147, 757: 153, 758: 73, 759: 135, 805: 135,
         764: 95, 803: 94, 804: 95, 765: 107, 766: 108, 773: 110, 774: 41, 776: 41, 777: 145, 778: 112, 779: 70,
         780: 87, 781: 89, 806: 86, 799: 86, 800: 86, 801: 86, 802: 86, 808: 58, 720: 89, 721: 89, 722: 89, 726: 100,
         727: 96, 698: 104, 699: 82, 700: 82, 701: 87, 702: 85, 790: 87, 791: 98, 789: 26, 783: 104}
CLASS_DONOR = {"dios": 60, "angel": 58, "bestia": 87, "armadura": 100, "mago": 147}
MALE = [82, 85, 89, 24, 121, 126, 77, 135]


def donor(i):
    if i in DONOR: return DONOR[i]
    if i in YOUNG_F: return 56
    if i in FEMALE: return 102
    return CLASS_DONOR.get(rows[i]["clase_desgaste"], MALE[i % len(MALE)])


def cname(s):
    return s.replace("\\", "").replace('"', "'").replace("ñ", "n").replace("é", "e").replace("ó", "o")


owner = {}
for r, ch in chains.items():
    for i in ch:
        owner[i] = -1 if i == r else r

# form links: per source, bytes 226.. (250..253 stay reserved)
links, tok = [], {}


def token(src, dst):
    if (src, dst) not in tok:
        used = [t for (s, _), t in tok.items() if s == src]
        tok[(src, dst)] = 226 + len(used)
        assert tok[(src, dst)] <= 249
        links.append((src, tok[(src, dst)], dst))
    return tok[(src, dst)]


slot_cases = []
PREV = {764: 803, 820: 797}  # round 30: Majin Cooler steps back to the Forma Final
COSTUME_ONLY = {764, 820}  # round 29c: reached only through COSTUME_SWAP (Traje 2 of Freezer (U.8)); no climb from it
COSTUME_SWAP = {728: (1, 804, 764), 735: (1, 798, 820)}  # root: (costume, form, replacement); round 30: Cooler (U.8) Traje 2 -> Majin Cooler  # Freezer (U.8) Traje 2: the 5a forma slot becomes Majin  # round 29c: Majin (Traje 2) steps back to the Forma Final, not to the 5a forma
all_chains = dict(chains)
all_chains.update(EXTRA)
for r, ch in all_chains.items():
    if len(ch) < 2:
        continue
    for idx, i in enumerate(ch):
        if r in EXTRA and idx > 0:
            continue  # Anilaza keeps no way back (it is its own fighter)
        t, c, d, s = [255] * 4, [0] * 4, [0] * 4, [0] * 4
        free = [0, 1, 2, 3]
        if idx >= 1:
            t[3], d[3], s[3] = token(i, ch[0]), 1, 1; free.remove(3)
        if idx >= 2:
            t[2], d[2], s[2] = token(i, PREV.get(i, ch[idx - 1])), 1, 1; free.remove(2)
        ups = [f for f in ch[idx + 1:] if f not in COSTUME_ONLY]
        if i in COSTUME_ONLY: ups = []
        alt = None
        for n, f in enumerate(ups):
            if not free: break
            k = free.pop(0)
            t[k], c[k], s[k] = token(i, f), 1, 1 if n == 0 else 2
            if r in COSTUME_SWAP:
                cos, frm, to = COSTUME_SWAP[r]
                if f == frm:
                    alt = (cos, list(t), k, token(i, to))
        dflt = 0 if any(c) else 255
        arr = lambda a: "{" + ",".join(map(str, a)) + "}"
        gate = (" if (costume) goto r26_none; /* costume 2: no fusion */" if i in EXTRA else
                "")
        if alt:
            cos, ta, k, tk = alt
            ta[k] = tk
            gate += (f" if (costume == {cos}) {{ const unsigned char t[4]={arr(ta)},c[4]={arr(c)},d[4]={arr(d)},s[4]={arr(s)}; "
                     f"sx_set_slots(p,t,c,d,s,{dflt}); break; }} /* round 29c: Traje 2 turns Majin instead */")
        slot_cases.append(f"    case {i}:{gate} {{ const unsigned char t[4]={arr(t)},c[4]={arr(c)},d[4]={arr(d)},s[4]={arr(s)}; "
                          f"sx_set_slots(p,t,c,d,s,{dflt}); break; }}")

# Round 30: forms of a Multiverse (451..522) fighter: id -> (MT root, family, tier, [downward targets]).
# The MT side (mod_multiverse.h) reads the tokens with r26_token(source, id).
MT_FORMS = {813: (510, 257, 2, [511, 510])}
for i, (mroot, fam, tr, downs) in MT_FORMS.items():
    owner[i] = mroot
    for src in (mroot, *[d for d in downs if d != mroot]):
        token(src, i)
    t, z, d, s = [255] * 4, [0] * 4, [0] * 4, [0] * 4
    for k, dst in enumerate(downs):
        t[2 + k], d[2 + k], s[2 + k] = token(i, dst), 1, 1
    arr = lambda a: "{" + ",".join(map(str, a)) + "}"
    slot_cases.append(f"    case {i}: {{ const unsigned char t[4]={arr(t)},c[4]={arr(z)},d[4]={arr(d)},s[4]={arr(s)}; "
                      f"sx_set_slots(p,t,c,d,s,255); break; }} /* round 30: form of the Multiverse fighter {mroot} */")

# Variants that start in their top form and keep the lower stock forms below (the stock fighters stay untouched):
# Freezer 5a forma -> Forma Final, 3a, 2a, 1a; Mecha Freezer Full Power -> Mecha Freezer; Cell 3er Grado -> Perfecto, 2a, 1a
STOCK_DOWN = {738: [107, 106, 105]}
for i, downs in STOCK_DOWN.items():
    t, z, d, s = [255] * 4, [0] * 4, [0] * 4, [0] * 4
    for k, dst in enumerate(downs):
        t[3 - k], d[3 - k], s[3 - k] = token(i, dst), 1, 1
    arr = lambda a: "{" + ",".join(map(str, a)) + "}"
    slot_cases.append(f"    case {i}: {{ const unsigned char t[4]={arr(t)},c[4]={arr(z)},d[4]={arr(d)},s[4]={arr(s)}; "
                      f"sx_set_slots(p,t,c,d,s,255); break; }} /* variant: lower stock forms */")

hdr = "/* GENERATED by C:\\BT3-Native\\gen_r26_tables.py from r26_roster_plan.csv: do not edit by hand. */\n"
(INC / "mod_r26_roster.h").write_text(hdr + f"""/* Round 26 roster (ids {FIRST}..{LAST}): transformation targets. A form target is one byte read against the SOURCE
   character (sx_resolve(source, target)), so round 26 uses the bytes 226..249 per source (250..253 stay reserved). */
#ifndef MOD_R26_ROSTER_H
#define MOD_R26_ROSTER_H
#define R26_FIRST_ID {FIRST}
#define R26_LAST_ID  {LAST}
#define R26_TOKEN_FIRST 226
#define R26_TOKEN_LAST  249
typedef struct {{ unsigned short source; unsigned char token; unsigned short target; }} R26FormLink;
static const R26FormLink kR26FormLinks[] = {{
""" + "".join(f"    {{ {a}, {b}, {c} }},\n" for a, b, c in links) + """    { 0, 0, 0 } /* end */
};
static inline int r26_resolve(int source, int target) {
    int i;
    if (target < R26_TOKEN_FIRST || target > R26_TOKEN_LAST) return -1;
    for (i = 0; kR26FormLinks[i].source; i++)
        if (kR26FormLinks[i].source == source && kR26FormLinks[i].token == target) return kR26FormLinks[i].target;
    return -1;
}
static inline int r26_token(int source, int target) {
    int i;
    for (i = 0; kR26FormLinks[i].source; i++)
        if (kR26FormLinks[i].source == source && kR26FormLinks[i].target == target) return kR26FormLinks[i].token;
    return -1;
}
#endif
""", encoding="utf-8")

tbl = []
for i in range(FIRST, LAST + 1):
    if i not in ids:
        tbl.append(f"    {{ 0 }}, /* {i}: free */")
        continue
    r = rows[i]
    tbl.append(f'    {{ {i}, {donor(i)}, {costumes[i]}, "{cname(r["nombre"])}", "{r["poder"]}", {int(r["vida"])}, '
               f'{int(r["ki"])}, 100000, {int(r["barras"])}, {owner[i]} }},')
(INC / "mod_r26_chars.inc").write_text(hdr + f"""/* Round 26 fighters: same row format as kSuperExpChars; files 12000 + (id - 557) * 12 (extract_r26_assets.py). */
static const SuperExpCharInfo kR26Chars[R26_LAST_ID - R26_FIRST_ID + 1] = {{
""" + "\n".join(tbl) + """
};
/* own ISO voice bank per fighter (extract_r26_voices.py): bit 0 language 0, bit 1 language 1 */
static const unsigned char kR26Voice[R26_LAST_ID - R26_FIRST_ID + 1] = {""" + ",".join(str(voices.get(i, 0)) for i in range(FIRST, LAST + 1)) + """};
static inline int r26_voice_file(int chara, int language) {
    if (chara < R26_FIRST_ID || chara > R26_LAST_ID || language < 0 || language > 1) return -1;
    if (!(kR26Voice[chara - R26_FIRST_ID] & (1 << language))) return -1;
    return (int)(0x43000000u + (unsigned)(language ? 16000 + (chara - R26_FIRST_ID) : 12000 + (chara - 557) * 12 + 11));
}
static inline const SuperExpCharInfo *r26_find(int chara) {
    if (chara < R26_FIRST_ID || chara > R26_LAST_ID || kR26Chars[chara - R26_FIRST_ID].id == 0) return NULL;
    return &kR26Chars[chara - R26_FIRST_ID];
}
""", encoding="utf-8")
(INC / "mod_r26_slots.inc").write_text(hdr + """static inline void r26_patch_slots(int source, int costume, unsigned char *p) {
    switch (source) {
""" + "\n".join(slot_cases) + """
    default: r26_none: { const unsigned char t[4]={255,255,255,255},z[4]={0,0,0,0}; sx_set_slots(p,t,z,z,z,255); break; }
    }
}
""", encoding="utf-8")

bases = [i for i in ids if owner[i] < 0]
(INC / "r26_cells.inc").write_text(hdr + ",".join(map(str, bases)) + ",\n", encoding="utf-8")

ERA = {716: 2402, 715: 2403, 717: 158, 718: 2204, 713: 2205, 788: 2206, 789: 2207, 719: 20, 720: 2710, 727: 317, 793: 2150, 712: 2467,
       723: 870, 724: 871, 725: 872, 729: 2609, 733: 319, 734: 320, 738: 515, 744: 213, 745: 214, 746: 215, 747: 216,
       748: 612, 759: 613, 805: 614, 791: 2055, 808: 9414, 698: 2505, 699: 2506, 726: 2507}
cnt = {"top": 2320, "moro": 2456, "kai": 2810, "mt": 3960}
# new Multiverse fighters join their universe's section (U3 3400, U17 3700, ...) or a new one after U7 (3800)
MT_UNIVERSE = {"u18": 3010, "u16": 3110, "u20": 3210, "u9": 3310, "u3": 3410, "u13": 3510, "u12": 3610, "u17": 3710,
               "u7": 3810, "u2": 3850, "u6": 3870, "u10": 3880, "u8": 3900, "u19": 3920, "u5": 3940, "u14": 3650}
era = []
for i in bases:
    g = rows[i]["grupo"]
    if i in ERA: k = ERA[i]
    else:
        grp = ("top" if g.startswith("ToP") or g == "Angeles" or 783 <= i <= 787 or i in (714, 792) else
               "moro" if g in ("Moro", "Granolah") or i in (790, 793) else
               "kai" if g.startswith("Kaio-shin") else "mt")
        if grp == "mt":
            u = re.search(r"\(U\.(\d+)\)", rows[i]["nombre"])
            grp = "u" + (u.group(1) if u else "x")
            cnt.setdefault(grp, MT_UNIVERSE.get(grp, 3960))
        k = cnt[grp]; cnt[grp] += 1
    era.append(f"{{{i},{k}}}")
(INC / "r26_era_rows.inc").write_text(hdr + ",".join(era) + ",\n", encoding="utf-8")

fl = ["else if(id>=R26_FIRST_ID&&id<=R26_LAST_ID){switch(id){"]
for r, ch in all_chains.items():
    if len(ch) >= 2:
        fl.append(f"case {r}:{{static const int f[]={{{','.join(map(str, ch))}}};src=f;n={len(ch)};}}break;")
for i, downs in STOCK_DOWN.items():
    if owner.get(i, -1) >= 0: continue  # a form inside a stock costume: no cell, no list
    fl.append(f"case {i}:{{static const int f[]={{{','.join(map(str, [i] + downs[::-1]))}}};src=f;n={1 + len(downs)};}}break;")
fl.append("default:break;}}")
(INC / "r26_formlist.inc").write_text(hdr + "\n".join(fl) + "\n", encoding="utf-8")

tiers = [f"if(chara>={FIRST}&&chara<={LAST}){{switch(chara){{"]
for i, (mroot, fam, tr, downs) in MT_FORMS.items():
    tiers.append(f"case {i}:*family={fam};*tier={tr};return;")
done = set()
for r, ch in all_chains.items():
    for t, i in enumerate(ch):
        if i in done or i in MT_FORMS: continue
        done.add(i)
        tiers.append(f"case {i}:*family={600 + r - FIRST};*tier={t};return;")
for i in bases:
    if i not in done and i not in MT_FORMS:
        tiers.append(f"case {i}:*family={600 + i - FIRST};*tier=0;return;")
tiers.append("default:return;}}")
(INC / "r26_tiers.inc").write_text(hdr + "\n".join(dict.fromkeys(tiers)) + "\n", encoding="utf-8")

CLS = {"angel": 1, "dios": 2, "armadura": 3, "bestia": 4, "mago": 5}
by = {}
for i in ids:
    k = CLS.get(rows[i]["clase_desgaste"], 0)
    if i == 677: k = 5   # Obuni: phantom step
    if i == 645: k = 6   # Anilaza: radar
    if k: by.setdefault(k, []).append(i)
by.setdefault(7, []).append(277)  # round 27: Dr. Lychee / Raichi, Hatchiyack's dome
sw = " ".join(f"{' '.join(f'case {i}:' for i in v)} r26cls={k}; break;" for k, v in sorted(by.items()))
(INC / "r26_mechanics.inc").write_text(hdr + """/* Round 26 mechanics, inside Port_SpecialAdjustDamage (defender side, deterministic hit counter = online-safe):
   1 angel: Ultra Instinct dodge every 4th hit | 2 god (Hakai aura): -20% damage | 3 U19 armour: -15% damage
   4 beast (super armour): -10% damage | 5 magic barrier (XXI, Gran Kaio-shin, Obuni phantom): every 6th hit void
   6 Anilaza radar: every 5th hit dodged. Setting r26_mechanics 0 turns them off. */
if (dm && amount > 0 && Port_Setting("r26_mechanics", 1)) {
    int r26cls = 0;
    switch (dm->chara) { """ + sw + """ default: break; }
    if (r26cls) {
        static int sR26Hits[12], sR26Seen; /* per fight: sBattleLogFrame restarts at 0 */
        if (sBattleLogFrame < sR26Seen) memset(sR26Hits, 0, sizeof(sR26Hits));
        sR26Seen = sBattleLogFrame;
        int h = ++sR26Hits[defSide];
        if ((r26cls == 1 && h % 4 == 0) || (r26cls == 6 && h % 5 == 0)) {
            amount = 0; BtlAct_Request(dc, 36);
            fprintf(stderr, "bt3: r26 dodge: chara%d side%d\\n", dm->chara, defSide);
        } else if (r26cls == 5 && h % 6 == 0) {
            amount = 0;
            fprintf(stderr, "bt3: r26 barrier: chara%d side%d\\n", dm->chara, defSide);
        } else if (r26cls == 7 && h % 3 == 0) {
            amount = 0;
            fprintf(stderr, "bt3: r27 dome: chara%d side%d\\n", dm->chara, defSide);
        } else if (r26cls == 7) amount = amount * 60 / 100;
        else if (r26cls == 2) amount = amount * 80 / 100;
        else if (r26cls == 3) amount = amount * 85 / 100;
        else if (r26cls == 4) amount = amount * 90 / 100;
    }
}
""", encoding="utf-8")
print(f"{len(ids)} fighters, {len(bases)} grid cells, {len(links)} form links, {len(slot_cases)} slot cases")
