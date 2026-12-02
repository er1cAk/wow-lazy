# Generates Modules/ActionBars/Spells/<Class>.lua: every spell each class can learn in WoW Forever,
# read from the game client's own tables (wago.tools CSV exports of one build).
#
#   python3 tools/gen_spells.py                     # build below, tables from data/forever/<build>/
#   python3 tools/gen_spells.py --build 1.60.2.xxxxx
#
# The tables are stored in the repo (data/forever/<build>/, see its README). A missing one is downloaded
# from wago.tools when there's internet, or download it by hand from
# https://wago.tools/db2/<Table>/csv?build=<build>&useHotfixes into data/forever/<build>/<Table>.<build>.csv.
# After a new build: rerun, then `python3 tools/check.py` shows which class-file names broke.
#
# Forms: SpellShapeshift (forms a spell needs or can't be used in) + SpellShapeshiftForm give notIn, the
# forms of the class where the spell can't be cast (checked against the form bars by tools/check.py).
# Talents come from Forever's trait tables (TraitDefinition -> TraitNodeEntry -> TraitNode -> tree ->
# SkillLineXTraitTree), not the Classic Talent table, whose copy in the client is stale (it still lists
# Faerie Fire (Feral)). Without the trait tables the files are still written, just without talents.
import argparse, csv, os, sys, urllib.request
from collections import defaultdict

BUILD = "1.60.1.71139"
TABLES = ["SpellName", "SkillLineAbility", "SkillLine", "SpellLevels", "SpellMisc"]
SHAPESHIFT_TABLES = ["SpellShapeshift", "SpellShapeshiftForm"]
TRAIT_TABLES = ["TraitDefinition", "TraitNodeEntry", "TraitNodeXTraitNodeEntry", "TraitNode", "SkillLineXTraitTree"]
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

# Class token -> (file name, class mask bit). Forever has no Death Knight, Monk, ...
CLASSES = {
    "WARRIOR": ("Warrior", 1), "PALADIN": ("Paladin", 2), "HUNTER": ("Hunter", 4), "ROGUE": ("Rogue", 8),
    "PRIEST": ("Priest", 16), "SHAMAN": ("Shaman", 64), "MAGE": ("Mage", 128), "WARLOCK": ("Warlock", 256),
    "DRUID": ("Druid", 1024),
}

NEVER_LEARNED = "3"          # SkillLineAbility.AcquireMethod: in the data, but no character gets it
SPEC_LINE = 0x400            # SkillLine.Flags bit on the three spec lines of each class
CATEGORY_CLASS, CATEGORY_WEAPON, CATEGORY_SECONDARY = "7", "6", "9"
ATTR0_PASSIVE, ATTR0_HIDDEN = 0x40, 0x80  # SpellMisc.Attributes_0; hidden = never shown in the spellbook
ATTR0_NOT_SHAPESHIFTED = 0x10000          # can't be cast in a real shapeshift (Cat, Bear) unless the form allows it
ATTR2_ALSO_WITHOUT_FORM = 0x80000         # a spell that names forms can still be cast in no form
FORM_IS_STANCE, FORM_ONLY_OWN_SPELLS = 0x1, 0x400  # SpellShapeshiftForm.Flags: a stance, not a shapeshift
# Forms each class fights in (0 = no form). Travel forms are left out: nobody fights in them.
CLASS_FORMS = {
    "DRUID": [0, 1, 5, 8, 31],     # Cat, Bear, Dire Bear, Moonkin
    "WARRIOR": [17, 18, 19],       # Battle, Defensive, Berserker Stance (a warrior is always in one)
    "ROGUE": [0, 30],              # Stealth
    "PRIEST": [0, 28],             # Shadowform
}
ALL_RACES = {("0", "0"), ("-1", "-1")}


def load(cache, table, build, optional=False):
    path = os.path.join(cache, f"{table}.{build}.csv")
    if not os.path.exists(path):
        url = f"https://wago.tools/db2/{table}/csv?build={build}&useHotfixes"
        print(f"downloading {url}", file=sys.stderr)
        os.makedirs(cache, exist_ok=True)
        try:
            with urllib.request.urlopen(url, timeout=120) as r:
                data = r.read()
        except OSError as err:
            if optional:
                print(f"  skipped ({err}); talents left out", file=sys.stderr)
                return None
            raise
        with open(path, "wb") as f:
            f.write(data)
    with open(path, encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def class_lines(skill_lines, abilities):
    """Skill line ID -> (class bit, whole line?). Spec lines take every row (spells from talents carry
    no class mask); other single-class lines (poisons, lockpicking, class mounts) take that class's rows."""
    masks = defaultdict(set)
    for r in abilities:
        if int(r["ClassMask"]):
            masks[r["SkillLine"]].add(int(r["ClassMask"]))
    bits = {bit for _, bit in CLASSES.values()}
    out = {}
    for line_id, line in skill_lines.items():
        m = masks.get(line_id, set())
        if len(m) != 1 or next(iter(m)) not in bits or line["CategoryID"] not in (CATEGORY_CLASS, CATEGORY_SECONDARY):
            continue
        name = line["DisplayName_lang"]
        if name.startswith("Pet") or name == "Beast Training":  # the hunter pet's abilities, not the hunter's
            continue
        out[line_id] = (next(iter(m)), bool(int(line["Flags"]) & SPEC_LINE) and line["CategoryID"] == CATEGORY_CLASS)
    return out


def talent_spells(t, lines):
    """Class bit -> {spell ID: class skill line ID} for every spell in Forever's talent trees."""
    if any(t.get(name) is None for name in TRAIT_TABLES):
        return {}
    spell_of = {r["ID"]: int(r["SpellID"]) for r in t["TraitDefinition"] if int(r["SpellID"])}
    def_of = {r["ID"]: r["TraitDefinitionID"] for r in t["TraitNodeEntry"]}
    tree_of_node = {r["ID"]: r["TraitTreeID"] for r in t["TraitNode"]}
    spells_by_tree = defaultdict(set)
    for r in t["TraitNodeXTraitNodeEntry"]:
        sid = spell_of.get(def_of.get(r["TraitNodeEntryID"]))
        tree = tree_of_node.get(r["TraitNodeID"])
        if sid and tree:
            spells_by_tree[tree].add(sid)
    # Tree -> class through the class skill line it's tied to (one tree per class, all three specs).
    tree_line = {r["TraitTreeID"]: r["SkillLineID"] for r in t["SkillLineXTraitTree"]}
    out = defaultdict(dict)
    for tree, sids in spells_by_tree.items():
        line = tree_line.get(tree)
        if line in lines:
            for sid in sids:
                out[lines[line][0]][sid] = line
    return out


def form_rules(t, attrs, attrs2):
    """(spell ID, form ID) -> can it be cast there? The game's own rule (shapeshift requirement check),
    or None without the shapeshift tables. Form spells themselves (Cat Form, Battle Stance) always can."""
    if t.get("SpellShapeshift") is None or t.get("SpellShapeshiftForm") is None:
        return None
    forms = {int(r["ID"]): r for r in t["SpellShapeshiftForm"]}
    form_names = {r["Name_lang"] for r in forms.values() if r["Name_lang"]}
    need, never = {}, {}
    for r in t["SpellShapeshift"]:
        sid = int(r["SpellID"])
        need[sid] = (int(r["ShapeshiftMask_0"]) & 0xFFFFFFFF) | (int(r["ShapeshiftMask_1"]) & 0xFFFFFFFF) << 32
        never[sid] = (int(r["ShapeshiftExclude_0"]) & 0xFFFFFFFF) | (int(r["ShapeshiftExclude_1"]) & 0xFFFFFFFF) << 32

    def cast_in(sid, name, form):
        if name in form_names:
            return True
        bit = 1 << (form - 1) if form else 0
        if never.get(sid, 0) & bit:
            return False
        if need.get(sid, 0) & bit:
            return True
        flags = int(forms[form]["Flags"]) if form in forms else 0
        if form and not flags & FORM_IS_STANCE:  # a real shapeshift
            if attrs.get(sid, 0) & ATTR0_NOT_SHAPESHIFTED or flags & FORM_ONLY_OWN_SPELLS:
                return False
            return not need.get(sid, 0)
        return not need.get(sid, 0) or bool(attrs2.get(sid, 0) & ATTR2_ALSO_WITHOUT_FORM)

    cast_in.names = {i: r["Name_lang"] for i, r in forms.items()}
    return cast_in


def lua_string(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def generate(build, cache, out_dir):
    t = {name: load(cache, name, build) for name in TABLES}
    t.update({name: load(cache, name, build, optional=True) for name in TRAIT_TABLES + SHAPESHIFT_TABLES})
    names = {int(r["ID"]): r["Name_lang"] for r in t["SpellName"]}
    skill_lines = {r["ID"]: r for r in t["SkillLine"]}
    attrs = {int(r["SpellID"]): int(r["Attributes_0"]) for r in t["SpellMisc"] if r["DifficultyID"] == "0"}
    attrs2 = {int(r["SpellID"]): int(r["Attributes_2"]) for r in t["SpellMisc"] if r["DifficultyID"] == "0"}
    cast_in = form_rules(t, attrs, attrs2)
    levels = {}  # spell ID -> (level learned, scales up to)
    for r in t["SpellLevels"]:
        if r["DifficultyID"] == "0":
            levels[int(r["SpellID"])] = (int(r["SpellLevel"]) or int(r["BaseLevel"]) or None, int(r["MaxLevel"]))
    lines = class_lines(skill_lines, t["SkillLineAbility"])
    talents = talent_spells(t, lines)

    for token, (file_name, bit) in CLASSES.items():
        spells = {}  # name -> {"group", "ids", "auto" (learned automatically), "races", "talent"}
        mine = talents.get(bit, {})

        def add(sid, group, auto=False, races=None, talent=False):
            e = spells.setdefault(names[sid], {"group": group, "ids": set(), "auto": set(), "races": set(), "talent": False})
            e["ids"].add(sid)
            if auto:
                e["auto"].add(sid)
            e["races"].add(races)
            e["talent"] = e["talent"] or talent

        for r in t["SkillLineAbility"]:
            sid, mask, line_id = int(r["Spell"]), int(r["ClassMask"]), r["SkillLine"]
            if r["AcquireMethod"] == NEVER_LEARNED and sid not in mine:
                continue
            line = skill_lines.get(line_id)
            if not line or sid not in names or attrs.get(sid, 0) & ATTR0_HIDDEN:
                continue  # no name in the client, or never shown: not in any spellbook
            if line_id in lines:
                line_bit, whole = lines[line_id]
                if line_bit != bit or (mask != bit and not (whole and mask == 0)):
                    continue
                group = line["DisplayName_lang"]
            elif line["CategoryID"] == CATEGORY_WEAPON and mask > 0 and mask & bit:
                if attrs.get(sid, 0) & ATTR0_PASSIVE:
                    continue  # the weapon skill itself (Bows, Wands)
                group = "Weapons"
            else:
                continue
            races = (r["RaceMasks_0"], r["RaceMasks_1"])
            add(sid, group, r["AcquireMethod"] == "2", None if races in ALL_RACES else races, sid in mine)
        # Talent spells the skill lines don't list (Forever's new talents, e.g. Shifting Power).
        listed = {sid for e in spells.values() for sid in e["ids"]}
        for sid in mine:
            if sid in names and sid not in listed and not attrs.get(sid, 0) & ATTR0_HIDDEN:
                add(sid, "Talents", talent=True)

        rows = []
        for name, e in spells.items():
            lv = lambda i: levels.get(i, (None, 0))[0]
            ids = sorted(e["ids"], key=lambda i: (lv(i) or 999, i))
            if any(lv(i) for i in ids):  # a same-named effect spell without a level isn't a rank
                ids = [i for i in ids if lv(i)]
            level = lv(ids[0])
            # Level 1 on a spell nobody gets at level 1 (not auto-learned, doesn't scale, next rank far off)
            # comes from a talent or quest, not a trainer.
            if level == 1 and ids[0] not in e["auto"] and not levels[ids[0]][1] and not (len(ids) > 1 and lv(ids[1]) <= 12):
                level = None
            fields = [f"level = {level}"] if level else []
            if e["talent"]:
                fields.append("talent = true")
            if attrs.get(ids[0], 0) & ATTR0_PASSIVE:
                fields.append("passive = true")
            if cast_in and token in CLASS_FORMS:
                blocked = [f for f in CLASS_FORMS[token] if not cast_in(ids[-1], name, f)]
                if blocked:
                    names_ = ", ".join(lua_string(cast_in.names.get(f, "no form") if f else "no form") for f in blocked)
                    fields.append(f"notIn = {{ {names_} }}")
            if None not in e["races"] and len(e["races"]) == 1:
                lo, hi = next(iter(e["races"]))
                fields.append(f"races = {{ {lo}, {hi} }}")
            fields.append("ranks = { " + ", ".join(map(str, ids)) + " }")
            rows.append((e["group"], level or 999, name, ", ".join(fields)))

        groups = sorted({g for g, *_ in rows}, key=lambda g: (g in ("Talents", "Weapons"), g))
        out = [
            f"-- Modules/ActionBars/Spells/{file_name}.lua: every {file_name.lower()} spell in WoW Forever's client (build {build}).",
            "-- Generated by tools/gen_spells.py from the client's tables (wago.tools). Don't edit; rerun the tool after a patch.",
            "-- level: trainer level (none if only a talent or quest gives it). talent: in a talent tree.",
            "-- passive: always on, can't be cast, so never put it on a key.",
            "-- notIn: forms or stances it can't be cast in (\"no form\" = caster / out of stealth).",
            "-- races: only these races learn it (race masks, low and high 32 bits). ranks: spell IDs, lowest first.",
            "local _, ns = ...",
            "",
            f"ns.ActionBars.SPELLS.{token} = {{",
        ]
        for g in groups:
            out.append(f"  -- {g}")
            for _, _, name, fields in sorted(r for r in rows if r[0] == g):
                out.append(f"  [{lua_string(name)}] = {{ {fields} }},")
        out.append("}")
        path = os.path.join(out_dir, f"{file_name}.lua")
        os.makedirs(out_dir, exist_ok=True)
        with open(path, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(out) + "\n")
        print(f"{os.path.relpath(path, ROOT)}: {len(rows)} spells")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description="Generate Modules/ActionBars/Spells/*.lua from WoW Forever client tables.")
    p.add_argument("--build", default=BUILD)
    p.add_argument("--cache", help="folder with the CSVs (default data/forever/<build>)")
    p.add_argument("--out", default=os.path.join(ROOT, "Modules", "ActionBars", "Spells"))
    a = p.parse_args()
    generate(a.build, a.cache or os.path.join(ROOT, "data", "forever", a.build), a.out)
