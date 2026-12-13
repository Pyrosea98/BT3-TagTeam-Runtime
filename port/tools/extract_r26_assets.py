"""Round 26 mega roster: extract the new fighters (r26_roster_plan.csv, ids 624..808) from the Super, What-If and
Multiverse ISOs into the free per-character file blocks 12000 + (id - 557) * 12 (sx_file_id): +0..3 costumes,
+4..7 damaged, +8 animations, +9 attacks, +10 portrait. Also makes the costume-2 copies of Saganbo (546) and Bergamo
(607). Writes r26_assets_manifest.json (id -> distinct costume count) for gen_r26_tables.py, then copies the staging
files into the game without overwriting anything (a differing file is reported, never replaced)."""
import csv, hashlib, json, re, shutil, struct, sys
from pathlib import Path

sys.path.insert(0, r"C:\BT3-Native")
from inspect_iso import find_iso_files
from extract_super_assets import read_entry, read_slot_pack, sync_staging
from extract_whatif_assets import IsoReader

ROOT = Path(r"C:\BT3-Native")
ISO = {
    "Super": Path(r"C:\Users\Jose Luis\Desktop\ExtractedPKG\SLUS99139_SUPER.iso"),
    "WhatIf": Path(r"C:\Users\Jose Luis\Desktop\ExtractedPKG\SLUS99177_WHATIF.iso"),
    "MT": Path(r"C:\Users\Jose Luis\Desktop\ExtractedPKG\SLUS99056  Multiverse.iso"),
}
GAMEDATA = Path(r"C:\Users\Jose Luis\AppData\Local\Programs\BT3TagTeam-v05\data\gamedata")
TARGET = GAMEDATA / "mods" / "pak3us3"
STAGING = ROOT / "r26_pak3us3_staging"
COSTUME_COPIES = [(546, 9000 + (546 - 523) * 12), (607, 12000 + (607 - 557) * 12)]  # (chara, file base): c0 -> c1


def read_afs_any(f, off):
    f.seek(off)
    _magic, cnt = struct.unpack("<4sI", f.read(8))  # some ISOs change the AFS magic
    return [struct.unpack("<II", f.read(8)) for _ in range(cnt)]


def md5(b):
    return hashlib.md5(b).hexdigest()


def main():
    STAGING.mkdir(exist_ok=True)
    for old in STAGING.glob("*.bin"):
        old.unlink()
    rows = list(csv.DictReader(open(ROOT / "r26_roster_plan.csv", encoding="utf-8"), delimiter=";"))
    manifest, problems = {}, []
    handles = {}
    for r in rows:
        cid, iso = int(r["id"]), r["iso"]
        m = re.match(r"^(\d+)(?:\s*c(\d))?", r["slot_traje"])
        if iso not in ISO or not m:
            continue
        slot, fixed = int(m.group(1)), (int(m.group(2)) if m.group(2) else -1)
        if iso == "WhatIf":
            if "wi" not in handles:
                handles["wi"] = IsoReader(ISO["WhatIf"])
            pack = handles["wi"].read_slot(slot, 0, fixed)
            if fixed >= 0:
                norm = pack.get("norm", [])
                dmg = pack.get("dmg", [])
                if fixed < len(norm):
                    pack[0] = norm[fixed]
                    pack[4] = dmg[fixed] if fixed < len(dmg) else norm[fixed]
        else:
            if iso not in handles:
                f = open(ISO[iso], "rb")
                files = find_iso_files(f)
                pick = lambda suffix: next((v[0] for k, v in files.items() if k.endswith(suffix)), None)
                p1o, p3o, p4o = pick("US1.AFS"), pick("US3.AFS"), pick("US4.AFS")
                handles[iso] = (f, p1o, read_afs_any(f, p1o), p3o, read_afs_any(f, p3o) if p3o else [],
                                p4o, read_afs_any(f, p4o) if p4o else [])
            f, p1o, p1, p3o, p3, p4o, p4 = handles[iso]
            pack = read_slot_pack(f, p1o, p1, p3o, p3, p4o, p4, slot, fixed)
        # distinct costumes, in order (fallback duplicates dropped)
        order, seen = [], set()
        for k in range(1 if fixed >= 0 else 4):
            d = pack.get(k, b"")
            if len(d) > 100000 and md5(d) not in seen:
                seen.add(md5(d)); order.append(k)
        if not order or len(pack.get(8, b"")) <= 128 or len(pack.get(9, b"")) <= 128:
            problems.append(f"{cid} {r['nombre']}: missing model/anim/attack (iso {iso} slot {slot})")
            continue
        base = 12000 + (cid - 557) * 12
        for n, k in enumerate(order):
            (STAGING / f"{base + n:05d}.bin").write_bytes(pack[k])
            dk = pack.get(4 + k, b"")
            (STAGING / f"{base + 4 + n:05d}.bin").write_bytes(dk if len(dk) > 100000 else pack[k])
        for k in (8, 9, 10):
            if len(pack.get(k, b"")) > 128:
                (STAGING / f"{base + k:05d}.bin").write_bytes(pack[k])
            elif k == 10:
                problems.append(f"{cid} {r['nombre']}: no portrait")
        manifest[cid] = len(order)
    for chara, base in COSTUME_COPIES:
        for a, b in ((base, base + 1), (base + 4, base + 5)):
            src = TARGET / f"{a:05d}.bin"
            if src.exists():
                shutil.copy2(src, STAGING / f"{b:05d}.bin")
            else:
                problems.append(f"costume copy {chara}: {src.name} not installed")
    (ROOT / "r26_assets_manifest.json").write_text(json.dumps(manifest, indent=0), encoding="utf-8")
    print(f"{len(manifest)} fighters extracted, {len(list(STAGING.glob('*.bin')))} files")
    for p in problems:
        print("PROBLEM", p)
    sync_staging(STAGING, TARGET)


if __name__ == "__main__":
    main()
