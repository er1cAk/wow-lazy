# Checks the repo the way CI does (.github/workflows/check.yml). Run before pushing:
#   python3 tools/check.py
# 1. Every spell named in a class file or click-casting file exists for that class in
#    Modules/ActionBars/Spells/<Class>.lua (the game's own data, from tools/gen_spells.py).
# 1b. Every key a class file names is on its bar, for that file's layout (Layouts/<V>/Classes/).
# 2. No passive spell sits on a key or a click (it can't be cast, so the key would be dead).
# 2b. A Fight bar spell can be cast in that bar's form or stance (Maul not on the Cat bar, Overpower not on
#     the Defensive bar), from the spell data's notIn; so can a form's own Shift / Ctrl spell ([S.FORM3] in
#     the Shift plan). Shared bars (Shift, Ctrl, Modes) and clicks work in every form on purpose;
#     `python3 tools/check.py -v` lists where those can't be cast, as notes.
# 3. docs/CLASSES.md matches the class files (rerun tools/gen_classes_md.py if not).
# 4. wow-lazy.toc lists every Lua file, and every file it lists exists.
# 5. Every Lua file parses (needs luac5.1 or luac; skipped with a note if neither is installed).
# 6. Modules/ActionBars/Spells/ is what tools/gen_spells.py makes from the stored Forever tables
#    (data/forever/<build>/), so the spell data can't drift from Forever's own.
import contextlib, glob, io, os, re, shutil, subprocess, sys, tempfile

TOOLS = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(TOOLS, ".."))
sys.path.insert(0, TOOLS)
from gen_classes_md import class_plans, parse_value, render  # noqa: E402

errors, notes = [], []
VERBOSE = "-v" in sys.argv

# Which form each Fight bar shows in (the game swaps the main bar: Cat and Stealth to bonus bar 1 = slot 73,
# Defensive to 85, Bear and Berserker to 97). Every other class only has the main bar, in no form.
FORM_BARS = {
    "DRUID": {"MAIN": ["no form"], "FORM1": ["Cat Form"], "FORM2": ["Cat Form"], "FORM3": ["Bear Form", "Dire Bear Form"]},
    "WARRIOR": {"FORM1": ["Battle Stance"], "FORM2": ["Defensive Stance"], "FORM3": ["Berserker Stance"]},
    "ROGUE": {"MAIN": ["no form"], "FORM1": ["Stealth"]},
}


# Keys each plan may name, per layout (Layouts/<V>/Layout.lua grids).
# v1: Fight Q W R T A G on the main bar and Z X C on the bottom row (V B are the race's), Shift / Ctrl
#     Q W R T G, modes 1 2 3.
# v2: Fight Q W R T A G and the number row (4 is the race's), Shift Q W R T A G, Ctrl Q W R T G; the
#     bottom row (Z X C V B) is the game's.
KEYS = {
    "V1": {"FIGHT": set("QWRTAGZXC"), "SHIFT": set("QWRTG"), "CTRL": set("QWRTG"), "MODES": {"1", "2", "3"}},
    "V2": {"FIGHT": set("QWRTAG") | {"1", "2", "3", "5"}, "SHIFT": set("QWRTAG"), "CTRL": set("QWRTG")},
}


def rel(path):
    return os.path.relpath(path, ROOT)


def spell_data():
    """{ "DRUID": { name: { "passive": bool } } } from Spells/*.lua."""
    data = {}
    for path in glob.glob(os.path.join(ROOT, "Modules/ActionBars/Spells/*.lua")):
        src = open(path, encoding="utf-8").read()
        token = re.search(r"SPELLS\.(\w+) = \{", src).group(1)
        data[token] = {}
        for m in re.finditer(r'^  \["((?:[^"\\]|\\.)*)"\] = \{ (.*) \},$', src, re.M):
            name = m.group(1).replace('\\"', '"').replace("\\\\", "\\")
            blocked = re.search(r"notIn = \{ (.*?) \}", m.group(2))
            data[token][name] = {"passive": "passive = true" in m.group(2),
                                 "notIn": re.findall(r'"([^"]+)"', blocked.group(1)) if blocked else []}
    return data


def split_cond(s):
    """"[stance:3][combat] Pummel" -> ("[stance:3][combat]", "Pummel")."""
    m = re.match(r"^\s*((?:\[[^\]]*\])*)\s*(.*?)\s*$", s)
    return m.group(1), m.group(2)


def names_in(entry, cond=""):
    """(name, condition, role) for each spell in a plan entry. role "key": cast by the key; "needs": a
    spell you must also know for that choice (it only has to exist). Entries: see Modules/ActionBars/Macros.lua."""
    if entry is None or entry is False or entry is True:
        return []
    if isinstance(entry, str):
        c, name = split_cond(entry)
        return [(name, cond + c, "key")]
    if isinstance(entry, list):
        return [n for e in entry for n in names_in(e, cond)]
    out = []
    if entry.get("needs"):
        out.append((entry["needs"], cond, "needs"))
    for k in ("normal", "stealth", "lines", "clauses", "_list"):
        out += names_in(entry.get(k), cond)
    if "spell" in entry:
        out += names_in(entry["spell"], cond + entry.get("cond", ""))
    return out


def check_names(spells):
    for path in sorted(glob.glob(os.path.join(ROOT, "Layouts/*/Classes/*.lua"))):
        keys_for = KEYS[os.path.basename(os.path.dirname(os.path.dirname(path)))]
        src = open(path, encoding="utf-8").read()
        token = re.search(r"CLASSES\.(\w+) = \{", src).group(1)
        uses = []
        for bar, (_, keys) in class_plans(src).items():
            if bar == "CLICKS":  # a list, no keys: cast out of a fight, in no form
                uses += [(f"CLICKS {i + 1}", n, None, c, role) for i, e in enumerate(keys) for n, c, role in names_in(e)]
                continue
            forms = FORM_BARS.get(token, {}).get(bar, ["no form"] if bar == "MAIN" else None)
            allowed = keys_for.get("FIGHT" if bar == "MAIN" or bar.startswith("FORM") else bar, set())
            for key, entry in keys.items():
                if not key.startswith("FORM") and key not in allowed:
                    errors.append(f"{rel(path)}: {bar} {key}: no such key on this bar (keys: {' '.join(sorted(allowed))})")
                    continue
                if key.startswith("FORM"):  # a form's own Shift / Ctrl spells: must work in that form
                    if bar not in ("SHIFT", "CTRL") or key not in FORM_BARS.get(token, {}):
                        errors.append(f"{rel(path)}: {bar} {key}: form tables only go inside SHIFT or CTRL, for a form the class has")
                        continue
                    for k, e in entry.items():
                        if k not in keys_for[bar]:
                            errors.append(f"{rel(path)}: {bar} {key} {k}: no such key on this bar")
                        uses += [(f"{bar} {key} {k}", n, FORM_BARS[token][key], c, role) for n, c, role in names_in(e)]
                else:
                    uses += [(f"{bar} {key}", n, forms, c, role) for n, c, role in names_in(entry)]
        check_uses(path, token, uses, spells)
    for path in sorted(glob.glob(os.path.join(ROOT, "Modules/RaidFrames/ClickCasting/*.lua"))):
        src = open(path, encoding="utf-8").read()
        token = re.search(r"clickCasting\.(\w+) = \{", src).group(1)
        uses = []
        for m in re.finditer(r'button = "(\w+)",\s*mods = "([\w-]*)",\s*spell = ', src):
            entry = parse_value(src, m.end())[0]
            uses += [(f"{m.group(2) or 'plain'} {m.group(1)}", n, None, c, role) for n, c, role in names_in(entry)]
        check_uses(path, token, uses, spells)


def check_uses(path, token, uses, spells):
    known = spells.get(token)
    if known is None:
        errors.append(f"{rel(path)}: no Spells file for {token} (run tools/gen_spells.py)")
        return
    for where, name, forms, cond, role in uses:
        if name not in known:
            errors.append(f"{rel(path)}: {where}: \"{name}\" isn't a {token.lower()} spell in Forever's data")
        elif role == "needs":
            continue  # only has to exist (a talent of the spec the choice belongs to)
        elif known[name]["passive"]:
            errors.append(f"{rel(path)}: {where}: \"{name}\" is passive, so the key would do nothing")
        elif forms is not None and re.search(r"stance|bonusbar|form", cond):
            continue  # the macro condition already limits it to the stance or form it needs
        elif forms is not None:
            dead = [f for f in forms if f in known[name]["notIn"]]
            if dead:
                errors.append(f"{rel(path)}: {where}: \"{name}\" can't be cast in {', '.join(dead)}, where this bar shows")
        elif known[name]["notIn"]:
            notes.append(f"{rel(path)}: {where}: \"{name}\" not in {', '.join(known[name]['notIn'])}")


def check_classes_md():
    path = os.path.join(ROOT, "docs/CLASSES.md")
    if not os.path.exists(path) or open(path, encoding="utf-8").read() != render(ROOT):
        errors.append("docs/CLASSES.md is out of date: run python3 tools/gen_classes_md.py")


def check_toc():
    toc = os.path.join(ROOT, "wow-lazy.toc")
    listed = [l.strip().replace("\\", "/") for l in open(toc, encoding="utf-8")
              if l.strip() and not l.startswith("#")]
    for f in listed:
        if not os.path.exists(os.path.join(ROOT, f)):
            errors.append(f"wow-lazy.toc lists {f}, which doesn't exist")
    for d in ("Core", "Lib", "Modules"):
        for path in glob.glob(os.path.join(ROOT, d, "**/*.lua"), recursive=True):
            if rel(path).replace(os.sep, "/") not in listed:
                errors.append(f"{rel(path)} isn't listed in wow-lazy.toc, so the game never loads it")


def check_spells_generated():
    import gen_spells
    data = os.path.join(ROOT, "data", "forever", gen_spells.BUILD)
    have = {os.path.basename(p).split(".")[0] for p in glob.glob(os.path.join(data, "*.csv"))}
    missing = [t for t in gen_spells.TABLES + gen_spells.SHAPESHIFT_TABLES + gen_spells.TRAIT_TABLES if t not in have]
    if missing:
        errors.append(f"data/forever/{gen_spells.BUILD}/ lacks {', '.join(missing)} (see data/forever/README.md)")
        return
    ours = os.path.join(ROOT, "Modules", "ActionBars", "Spells")
    with tempfile.TemporaryDirectory() as out:
        with contextlib.redirect_stdout(io.StringIO()):
            gen_spells.generate(gen_spells.BUILD, data, out)
        for name in sorted(set(os.listdir(out)) | set(os.listdir(ours))):
            a, b = os.path.join(out, name), os.path.join(ours, name)
            if not os.path.exists(b) or not os.path.exists(a) or open(a, encoding="utf-8").read() != open(b, encoding="utf-8").read():
                errors.append(f"Modules/ActionBars/Spells/{name} doesn't match Forever's tables: run python3 tools/gen_spells.py")


def check_lua_syntax():
    luac = shutil.which("luac5.1") or shutil.which("luac")
    files = [p for d in ("Core", "Lib", "Modules") for p in glob.glob(os.path.join(ROOT, d, "**/*.lua"), recursive=True)]
    if not luac:
        print("note: no luac5.1 or luac found, Lua syntax not checked")
        return
    for path in files:
        r = subprocess.run([luac, "-p", path], capture_output=True, text=True)
        if r.returncode:
            errors.append((r.stderr or r.stdout).strip())


if __name__ == "__main__":
    check_names(spell_data())
    check_classes_md()
    check_spells_generated()
    check_toc()
    check_lua_syntax()
    for e in errors:
        print(e)
    if notes:
        print("\n".join("note: " + n for n in notes) if VERBOSE else
              f"note: {len(notes)} spells on shared bars or clicks can't be cast in some form (run with -v to list)")
    print(f"{len(errors)} problem(s)" if errors else "all checks passed")
    sys.exit(1 if errors else 0)
