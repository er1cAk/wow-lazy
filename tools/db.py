# Look things up in WoW Forever's own client tables (data/forever/<build>/), the only spell source Lazy uses.
#
#   python3 tools/db.py tables                      # stored tables, row counts, columns
#   python3 tools/db.py spell "Barkskin"            # every player-learnable ID of that name, with what the tables say
#   python3 tools/db.py spell 22812                 # one spell ID
#   python3 tools/db.py spell "Shield" --like       # names containing the text
#   python3 tools/db.py spell "Barkskin" --all      # also IDs no player learns (NPC, effect, hidden spells)
#   python3 tools/db.py rows SpellLevels SpellID=22812       # raw rows, non-zero columns only
#   python3 tools/db.py rows SkillLine CategoryID=7 Flags=1024
#
# A spell the tables don't have doesn't exist in Forever for Lazy: don't fill the gap from Classic sources.
# Missing a table? See data/forever/README.md.
import argparse, glob, os, re, sys
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen_spells as G  # noqa: E402

DATA = os.path.join(G.ROOT, "data", "forever")
CLASS_OF_BIT = {bit: name for name, bit in G.CLASSES.values()}
TOKEN_OF_BIT = {bit: token for token, (_, bit) in G.CLASSES.items()}
ACQUIRE = {"0": "trainer/other", "1": "learned with the skill", "2": "automatic", "3": "never learned"}


def folder(build):
    return os.path.join(DATA, build)


def table(build, name):
    path = os.path.join(folder(build), f"{name}.{build}.csv")
    if not os.path.exists(path):
        sys.exit(f"{name} isn't stored for build {build}. See data/forever/README.md to add it.")
    return G.load(folder(build), name, build)


def stored(build):
    return sorted(os.path.basename(p).split(".")[0] for p in glob.glob(os.path.join(folder(build), "*.csv")))


def cmd_tables(a):
    for name in stored(a.build):
        rows = table(a.build, name)
        cols = list(rows[0].keys()) if rows else []
        print(f"{name} ({len(rows)} rows): {', '.join(cols)}")


def cmd_rows(a):
    rows = table(a.build, a.table)
    want = [w.split("=", 1) for w in a.where]
    hits = [r for r in rows if all(r.get(k) == v for k, v in want)]
    for r in hits[: a.limit]:
        print("  ".join(f"{k}={v}" for k, v in r.items() if v not in ("", "0")))
    if len(hits) > a.limit:
        print(f"... {len(hits) - a.limit} more (--limit)")
    if not hits:
        print("no rows")


def masks(bits):
    return [CLASS_OF_BIT[b] for b in sorted(CLASS_OF_BIT) if bits & b]


def cmd_spell(a):
    b = a.build
    names = {int(r["ID"]): r["Name_lang"] for r in table(b, "SpellName")}
    if a.query.isdigit():
        ids = [int(a.query)] if int(a.query) in names else []
    else:
        q = a.query.lower()
        ids = [i for i, n in names.items() if (q in n.lower() if a.like else n.lower() == q)]
    misc = {int(r["SpellID"]): r for r in table(b, "SpellMisc") if r["DifficultyID"] == "0"}
    levels = {int(r["SpellID"]): r for r in table(b, "SpellLevels") if r["DifficultyID"] == "0"}
    skill_lines = {r["ID"]: r for r in table(b, "SkillLine")}
    abilities = defaultdict(list)
    for r in table(b, "SkillLineAbility"):
        abilities[int(r["Spell"])].append(r)
    have = set(stored(b))
    t = {n: table(b, n) for n in G.TRAIT_TABLES + G.SHAPESHIFT_TABLES if n in have}
    attrs = {i: int(r["Attributes_0"]) for i, r in misc.items()}
    attrs2 = {i: int(r["Attributes_2"]) for i, r in misc.items()}
    cast_in = G.form_rules(t, attrs, attrs2)
    lines = G.class_lines(skill_lines, table(b, "SkillLineAbility"))
    talent_of = {sid: (bit, line) for bit, by_class in G.talent_spells(t, lines).items() for sid, line in by_class.items()}
    lazy = lazy_spell_files()

    if not a.all:
        ids = [i for i in ids if abilities.get(i) or i in talent_of]
    if not ids:
        print("not in Forever's tables" + ("" if a.all else " as a player spell (try --all)"))
        return
    for sid in sorted(ids, key=lambda i: (names[i], int(levels.get(i, {}).get("SpellLevel") or 0), i))[: a.limit]:
        name, m, lv = names[sid], attrs.get(sid, 0), levels.get(sid)
        flags = [f for f, bit in (("passive", G.ATTR0_PASSIVE), ("hidden", G.ATTR0_HIDDEN)) if m & bit]
        head = f"{sid}  {name}"
        if lv:
            head += f"  level {lv['SpellLevel'] or lv['BaseLevel']}" + (f" (scales to {lv['MaxLevel']})" if lv["MaxLevel"] != "0" else "")
        print(head + (f"  [{', '.join(flags)}]" if flags else ""))
        for r in abilities.get(sid, []):
            line = skill_lines.get(r["SkillLine"], {}).get("DisplayName_lang", "?")
            cls = masks(int(r["ClassMask"])) or ["any class"]
            race = "" if (r["RaceMasks_0"], r["RaceMasks_1"]) in G.ALL_RACES else f", races {r['RaceMasks_0']}/{r['RaceMasks_1']}"
            sup = f", replaces {r['SupercedesSpell']}" if r["SupercedesSpell"] != "0" else ""
            print(f"    skill line {r['SkillLine']} {line}: {'/'.join(cls)}, {ACQUIRE.get(r['AcquireMethod'], r['AcquireMethod'])}{race}{sup}")
        bits = {bit for r in abilities.get(sid, []) for bit in CLASS_OF_BIT if int(r["ClassMask"]) & bit}
        if sid in talent_of:
            bit, line = talent_of[sid]
            bits.add(bit)
            print(f"    talent: {CLASS_OF_BIT[bit]} tree (tied to skill line {line} {skill_lines.get(line, {}).get('DisplayName_lang', '?')})")
        if cast_in:
            # forms of the classes that learn it (every class's forms for a racial or class-less spell)
            tokens = [TOKEN_OF_BIT[bit] for bit in bits] or list(G.CLASS_FORMS)
            blocked = sorted({cast_in.names.get(f, "no form") if f else "no form"
                              for tok in tokens for f in G.CLASS_FORMS.get(tok, []) if not cast_in(sid, name, f)})
            if blocked:
                print(f"    can't be cast in: {', '.join(blocked)}")
        if name in lazy:
            print(f"    in Lazy's data: {', '.join(lazy[name])}")


def lazy_spell_files():
    """Spell name -> classes whose Modules/ActionBars/Spells/<Class>.lua lists it."""
    out = defaultdict(list)
    for path in sorted(glob.glob(os.path.join(G.ROOT, "Modules", "ActionBars", "Spells", "*.lua"))):
        cls = os.path.basename(path)[:-4]
        with open(path, encoding="utf-8") as f:
            for name in re.findall(r'^\s*\["((?:[^"\\]|\\.)*)"\] = ', f.read(), re.M):
                out[name.replace('\\"', '"')].append(cls)
    return out


if __name__ == "__main__":
    p = argparse.ArgumentParser(description="Look up WoW Forever's client tables stored in data/forever/.")
    p.add_argument("--build", default=G.BUILD)
    sub = p.add_subparsers(dest="cmd", required=True)
    sub.add_parser("tables").set_defaults(run=cmd_tables)
    s = sub.add_parser("spell")
    s.add_argument("query", help="spell name (exact, any case) or spell ID")
    s.add_argument("--like", action="store_true", help="names containing the text")
    s.add_argument("--all", action="store_true", help="also IDs no player learns")
    s.add_argument("--limit", type=int, default=40)
    s.set_defaults(run=cmd_spell)
    r = sub.add_parser("rows")
    r.add_argument("table")
    r.add_argument("where", nargs="*", help="Column=value filters")
    r.add_argument("--limit", type=int, default=40)
    r.set_defaults(run=cmd_rows)
    a = p.parse_args()
    a.run(a)
