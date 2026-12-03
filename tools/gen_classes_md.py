# Generates docs/CLASSES.md (layout v2) from Layouts/V2/Classes/*.lua and Modules/ActionBars/Races/*.lua.
# Layout v1 is frozen; its list is docs/CLASSES.md as released in 1.6.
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
    if s.startswith("false", i): return False, i + 5
    if s.startswith("true", i): return True, i + 4
    if s[i] == "{":
        i += 1; items = []; d = {}
        while True:
            i = skip(s, i)
            if s[i] == "}":
                if d and items: d["_list"] = items  # { "Rejuvenation", dropForm = true }
                return (d if d else items), i + 1
            m = re.match(r'(?:(\w+)|\["([^"]+)"\]|\[S\.(\w+)\])\s*=\s*', s[i:])
            if m:
                k = m.group(1) or m.group(2) or m.group(3); v, i = parse_value(s, i + m.end()); d[k] = v
            else:
                v, i = parse_value(s, i); items.append(v)
    raise ValueError(s[i:i+20])

def class_plans(src):
    """{ "MAIN": (comment, { key: entry }), "SHIFT": ..., ... } from a class file's source.
    A Shift or Ctrl plan can hold form tables ("FORM3": { key: entry }): that form's own spells."""
    plans = {}
    for m in re.finditer(r"(?m)(?:^  -- (.*)\n)?^  \[S\.(\w+)\] = ", src):
        plans[m.group(2)] = (m.group(1) or "", parse_value(src, m.end())[0])
    return plans

def show(x):
    """A plan entry as text: "A / B" first known, "a + b" one press tries a then b, "a ; b" one /cast
    line with conditions, [..] macro conditions."""
    if x is None or x is False: return "—"
    if isinstance(x, str): return x
    if isinstance(x, list): return " / ".join(show(i) for i in x)
    if "normal" in x: s = f"{show(x['normal'])} (stealth: {show(x['stealth'])})"
    elif "lines" in x: s = " + ".join(show(l) for l in x["lines"])
    elif "clauses" in x: s = " ; ".join(show(c) for c in x["clauses"])
    elif "spell" in x: s = f"{x.get('cond', '')} {show(x['spell'])}".strip()
    else: s = " / ".join(show(i) for i in x.get("_list", []))
    if x.get("needs"): s += f" (with {x['needs']})"
    if x.get("dropForm"): s += " (leaves the form)"
    return s

# Keyboard order, with each key's job.
FIGHT = [("1","pull"),("2","cooldown"),("3","mobility"),("5","one more"),
         ("Q","opener"),("W","builder"),("R","second attack"),("T","finisher"),
         ("A","interrupt / stealth"),("G","execute / taunt")]
SHIFT = [("Q","emergency"),("W","heal / defend 1"),("R","heal / defend 2"),("T","crowd control"),
         ("G","cleanse"),("A","second cleanse")]
CTRL  = [("Q","mount / travel"),("W","buff 1"),("R","buff 2"),("T","food / water / conjure")]

def jobs(row): return " · ".join(f"{k} {j}" for k, j in row)

def render(root):
    out = ["# Every class, every key\n",
    "Layout v2 (`/lazy v2`). Generated from `Layouts/V2/Classes/*.lua` by `tools/gen_classes_md.py`. Don't edit by hand. Layout v1 (`/lazy`, `/lazy v1`) is frozen as released in 1.6: [its list](https://github.com/er1cAk/wow-lazy/blob/v1.6.0/docs/CLASSES.md).\n",
    "Same key, same job, on every class and in every form. Every button sits at its key's spot (see KEYBINDS.md).\n",
    "| Bar | Keys |\n|---|---|",
    "| **Fight** | " + jobs(FIGHT) + " · 4 combat racial |",
    "| **Shift** | " + jobs(SHIFT) + " · 1-5 your fight items |",
    "| **Ctrl** | " + jobs(CTRL) + " · 1-5 pet bar |",
    "| **Clicks** | no keys: what you set once between fights (auras, aspects, armors, pets), then the utility racial |\n",
    "The Fight keys change with your form or stance. Shift and Ctrl stay the same, except a key a form gives its own spell (in brackets). The keyboard is for fighting: forms and stances are clicks on the game's stance bar, and the bottom row (Z X C V B) is the game's own.\n",
    "How to read a key: `A / B` the first one you know · `a + b` one press tries a, then b (b fires when a can't, or both when a is off the global cooldown) · `[...]` a macro condition (`[combat]` in combat, `[stance:3]` Berserker Stance, `[swimming]`...) · (leaves the form) drops Cat or Bear and casts in the same press · 2 also casts your race's burst racial. Friendly spells go to the friend under the mouse, else your friendly target, else you (the game's mouseover and self cast, set by `/lazy`).\n"]

    for path in sorted(glob.glob(os.path.join(root, "Layouts/V2/Classes/*.lua"))):
        src = open(path).read()
        out.append(f"## {os.path.basename(path)[:-4]}\n")
        plans = class_plans(src)
        fights = [(k, v) for k, v in plans.items() if k == "MAIN" or k.startswith("FORM")]
        names = [n.split(" (")[0].replace("Fight, ", "").replace("Fight", "no form") or k for k, (n, _) in fights]
        form_name = {k: name for (k, _), name in zip(fights, names)}
        if fights:
            out.append("| Key | Job | " + " | ".join(names) + " |")
            out.append("|---" * (2 + len(fights)) + "|")
            for k, job in FIGHT:
                out.append(f"| **{k}** | {job} | " + " | ".join(show(v.get(k)) for _, (_, v) in fights) + " |")
            out.append("")
        for slot, title, row in (("SHIFT", "Shift +", SHIFT), ("CTRL", "Ctrl +", CTRL)):
            v = plans.get(slot, ("", {}))[1]
            cells = []
            for k, _ in row:
                cell = f"{k} {show(v.get(k))}"
                own = {}  # spell -> forms that cast it on this key
                for form in sorted(f for f in v if f.startswith("FORM")):
                    if k in v[form]:
                        own.setdefault(show(v[form][k]), []).append(form_name.get(form, form))
                if own:
                    cell += " (" + " · ".join(f"{', '.join(fs)}: {sp}" for sp, fs in own.items()) + ")"
                cells.append(cell)
            out.append(f"**{title}** " + " · ".join(cells) + "  ")
        clicks = plans.get("CLICKS", ("", []))[1]
        out.append("**Clicks** " + (" · ".join(show(c) for c in clicks) if clicks else "—") + "\n")

    out.append("## Racials (burst with 2 · combat on 4 · utility a click)\n\n"
               "The burst racial fires with your cooldown on 2 in one press (a class that keeps 2 for something else gets it on 5).\n\n"
               "| Race | with 2 | 4 | click |\n|---|---|---|---|")
    for path in sorted(glob.glob(os.path.join(root, "Modules/ActionBars/Races/*.lua"))):
        src = open(path).read()
        m = re.search(r"RACES\.\w+ = ", src)
        r = parse_value(src, m.end())[0]
        out.append(f"| {os.path.basename(path)[:-4]} | {show(r.get('burst'))} | {show(r.get('combat'))} | {show(r.get('utility'))} |")
    return "\n".join(out) + "\n"

if __name__ == "__main__":
    root = sys.argv[1] if len(sys.argv) > 1 else ROOT
    open(os.path.join(root, "docs/CLASSES.md"), "w").write(render(root))
