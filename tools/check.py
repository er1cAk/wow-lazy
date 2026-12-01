# Checks the repo the way CI does (.github/workflows/check.yml). Run before pushing:
#   python3 tools/check.py
# 1. Every spell named in a class file or click-casting file exists for that class in
#    Modules/ActionBars/Spells/<Class>.lua (the game's own data, from tools/gen_spells.py).
# 2. No passive spell sits on a key or a click (it can't be cast, so the key would be dead).
# 3. docs/CLASSES.md matches the class files (rerun tools/gen_classes_md.py if not).
# 4. wow-lazy.toc lists every Lua file, and every file it lists exists.
# 5. Every Lua file parses (needs luac5.1 or luac; skipped with a note if neither is installed).
import glob, os, re, shutil, subprocess, sys

TOOLS = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(TOOLS, ".."))
sys.path.insert(0, TOOLS)
from gen_classes_md import class_plans, parse_value, render  # noqa: E402

errors = []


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
            data[token][name] = {"passive": "passive = true" in m.group(2)}
    return data


def names_in(entry):
    """Spell names in a plan entry: a name, a list of fallbacks, or { normal, stealth }."""
    if entry is None:
        return []
    if isinstance(entry, str):
        return [entry]
    if isinstance(entry, dict):
        return names_in(entry.get("normal")) + names_in(entry.get("stealth"))
    return [n for e in entry for n in names_in(e)]


def check_names(spells):
    for path in sorted(glob.glob(os.path.join(ROOT, "Modules/ActionBars/Classes/*.lua"))):
        src = open(path, encoding="utf-8").read()
        token = re.search(r"CLASSES\.(\w+) = \{", src).group(1)
        uses = []
        for bar, (_, keys) in class_plans(src).items():
            for key, entry in keys.items():
                uses += [(f"{bar} {key}", n) for n in names_in(entry)]
        check_uses(path, token, uses, spells)
    for path in sorted(glob.glob(os.path.join(ROOT, "Modules/RaidFrames/ClickCasting/*.lua"))):
        src = open(path, encoding="utf-8").read()
        token = re.search(r"clickCasting\.(\w+) = \{", src).group(1)
        uses = []
        for m in re.finditer(r'button = "(\w+)",\s*mods = "([\w-]*)",\s*spell = ', src):
            entry = parse_value(src, m.end())[0]
            uses += [(f"{m.group(2) or 'plain'} {m.group(1)}", n) for n in names_in(entry)]
        check_uses(path, token, uses, spells)


def check_uses(path, token, uses, spells):
    known = spells.get(token)
    if known is None:
        errors.append(f"{rel(path)}: no Spells file for {token} (run tools/gen_spells.py)")
        return
    for where, name in uses:
        if name not in known:
            errors.append(f"{rel(path)}: {where}: \"{name}\" isn't a {token.lower()} spell in Forever's data")
        elif known[name]["passive"]:
            errors.append(f"{rel(path)}: {where}: \"{name}\" is passive, so the key would do nothing")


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
    check_toc()
    check_lua_syntax()
    for e in errors:
        print(e)
    print(f"{len(errors)} problem(s)" if errors else "all checks passed")
    sys.exit(1 if errors else 0)
