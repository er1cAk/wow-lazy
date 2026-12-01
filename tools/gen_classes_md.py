# Generates docs/CLASSES.md from Modules/ActionBars/Classes/*.lua and Races/*.lua.
# Class and race files are keyed by physical key (Q = "Shred"), so this reads them the same way.
# tools/check.py imports parse_value, class_plans and render from here.
import re, glob, os, sys
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

def skip(s, i):
    while i < len(s):
        if s[i] in " \t\n,": i += 1
        elif s.startswith("--", i): i = s.index("\n", i) + 1
        else: break
    return i

def parse_value(s, i):
    i = skip(s, i)
    if s[i] == '"':
        j = s.index('"', i + 1); return s[i+1:j], j + 1
    if s.startswith("false", i): return None, i + 5
    if s[i] == "{":
        i += 1; items = []; d = {}
        while True:
            i = skip(s, i)
            if s[i] == "}": return (d if d else items), i + 1
            m = re.match(r'(?:(\w+)|\["([^"]+)"\])\s*=\s*', s[i:])
            if m:
                k = m.group(1) or m.group(2); v, i = parse_value(s, i + m.end()); d[k] = v
            else:
                v, i = parse_value(s, i); items.append(v)
    raise ValueError(s[i:i+20])

def class_plans(src):
    """{ "MAIN": (comment, { key: entry }), "SHIFT": ..., ... } from a class file's source."""
    plans = {}
    for m in re.finditer(r"(?:-- (.*)\n)?  \[S\.(\w+)\] = ", src):
        plans[m.group(2)] = (m.group(1) or "", parse_value(src, m.end())[0])
    return plans

def show(x):
    if x is None: return "—"
    if isinstance(x, str): return x
    if isinstance(x, dict): return f"{show(x['normal'])} (stealth: {show(x['stealth'])})"
    return " / ".join(show(i) for i in x)

# Keyboard order, with each key's job.
FIGHT = [("Q","opener"),("W","builder"),("R","second attack"),("T","finisher"),
         ("A","interrupt / stealth"),("G","execute / taunt"),
         ("Z","pull"),("X","cooldown"),("C","mobility")]
SHIFT = [("Q","emergency"),("W","heal / defend 1"),("R","heal / defend 2"),("T","crowd control"),("G","dispel")]
CTRL  = [("Q","mount / travel"),("W","buff 1"),("R","buff 2"),("T","food / water / conjure"),("G","Hearthstone")]
MODES = ["1","2","3"]

def jobs(row): return " · ".join(f"{k} {j}" for k, j in row)

def render(root):
    out = ["# Every class, every key\n",
    "Generated from `Modules/ActionBars/Classes/*.lua` by `tools/gen_classes_md.py`. Don't edit by hand.\n",
    "Same key, same job, on every class and in every form. Every button sits at its key's spot (see KEYBINDS.md).\n",
    "| Bar | Keys |\n|---|---|",
    "| **Modes** (top) | 1 2 3 forms / stances / auras / aspects / totems / pets · V B racials |",
    "| **Ctrl** | " + jobs(CTRL) + " |",
    "| **Shift** | " + jobs(SHIFT) + " |",
    "| **Fight** (bottom) | " + jobs(FIGHT) + " |\n",
    "The Fight bar changes with your form or stance; the other three stay the same.\n"]

    for path in sorted(glob.glob(os.path.join(root, "Modules/ActionBars/Classes/*.lua"))):
        src = open(path).read()
        out.append(f"## {os.path.basename(path)[:-4]}\n")
        plans = class_plans(src)
        fights = [(k, v) for k, v in plans.items() if k == "MAIN" or k.startswith("FORM")]
        if fights:
            names = [n.split(" (")[0].replace("Fight, ", "").replace("Fight", "no form") or k for k, (n, _) in fights]
            out.append("| Key | Job | " + " | ".join(names) + " |")
            out.append("|---" * (2 + len(fights)) + "|")
            for k, job in FIGHT:
                out.append(f"| **{k}** | {job} | " + " | ".join(show(v.get(k)) for _, (_, v) in fights) + " |")
            out.append("")
        for slot, title, row in (("SHIFT", "Shift +", SHIFT), ("CTRL", "Ctrl +", CTRL)):
            v = plans.get(slot, ("", {}))[1]
            cells = [f"{k} {'Hearthstone' if slot == 'CTRL' and k == 'G' else show(v.get(k))}" for k, _ in row]
            out.append(f"**{title}** " + " · ".join(cells) + "  ")
        m = plans.get("MODES", ("", {}))[1]
        out.append("**Modes** " + " · ".join(f"{k} {show(m.get(k))}" for k in MODES) + " · V/B racials\n")

    out.append("## Racials (V combat · B utility)\n\n| Race | V | B |\n|---|---|---|")
    for path in sorted(glob.glob(os.path.join(root, "Modules/ActionBars/Races/*.lua"))):
        src = open(path).read()
        m = re.search(r"RACES\.\w+ = ", src)
        r = parse_value(src, m.end())[0]
        out.append(f"| {os.path.basename(path)[:-4]} | {show(r.get('V'))} | {show(r.get('B'))} |")
    return "\n".join(out) + "\n"

if __name__ == "__main__":
    root = sys.argv[1] if len(sys.argv) > 1 else ROOT
    open(os.path.join(root, "docs/CLASSES.md"), "w").write(render(root))
