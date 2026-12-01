# Generates docs/CLASSES.md from Modules/ActionBars/Classes/*.lua and Races/*.lua.
import re, glob, os, sys
root = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), "..")
def parse_value(s, i):
    while s[i] in " \n": i += 1
    if s[i] == '"':
        j = s.index('"', i + 1); return s[i+1:j], j + 1
    if s.startswith("false", i): return None, i + 5
    if s[i] == "{":
        i += 1; items = []; d = {}
        while True:
            while s[i] in " ,\n": i += 1
            if s[i] == "}": return (d if d else items), i + 1
            m = re.match(r"(\w+)\s*=\s*", s[i:])
            if m:
                k = m.group(1); v, i = parse_value(s, i + m.end()); d[k] = v
            else:
                v, i = parse_value(s, i); items.append(v)
    raise ValueError(s[i:i+20])
def show(x):
    if x is None: return "—"
    if isinstance(x, str): return x
    if isinstance(x, dict): return f"{show(x['normal'])} (stealth: {show(x['stealth'])})"
    return " / ".join(show(i) for i in x)
FIGHT = ["W","R","Q","T","G","X","C","A","Z"]; FJOB = ["builder","second attack","opener","finisher","execute / taunt","cooldown","mobility","interrupt / stealth","pull"]
MOD = ["W","R","Q","T","G"]
SHIFTJ = ["heal / defend 1","heal / defend 2","emergency","crowd control","dispel / cleanse"]
CTRLJ = ["buff 1","buff 2","mount / travel","food / water / conjure","Hearthstone"]
NAMES = {"MAIN":"Fight","FORM1":"Fight","FORM2":"Fight","FORM3":"Fight"}
out = ["# Every class, every key\n",
"Generated from `Modules/ActionBars/Classes/*.lua` by `tools/gen_classes_md.py`. Don't edit by hand.\n",
"Same key, same job, on every class and in every form. Learn it once.\n",
"| Bar | Keys | Job |\n|---|---|---|",
"| **Modes** (top) | 1 2 3 · V B | forms / stances / auras / aspects / totems / pets · racials |",
"| **Ctrl** | Ctrl + W R Q T G | " + " · ".join(CTRLJ) + " |",
"| **Shift** | Shift + W R Q T G | " + " · ".join(SHIFTJ) + " |",
"| **Fight** (bottom) | W R Q T G X C A Z | " + " · ".join(FJOB) + " |\n",
"The Fight bar changes with your form or stance; the other three stay the same.\n"]
for path in sorted(glob.glob(os.path.join(root, "Modules/ActionBars/Classes/*.lua"))):
    src = open(path).read()
    cls = os.path.basename(path)[:-4]
    out.append(f"## {cls}\n")
    rows = re.findall(r"-- (.*)\n  \[S\.(\w+)\] = ", src)
    plans = {}
    for note, slot in rows:
        i = src.index(f"[S.{slot}] = ") + len(f"[S.{slot}] = ")
        plans[slot] = (note, parse_value(src, i)[0])
    fights = [(k, v) for k, v in plans.items() if k.startswith("MAIN") or k.startswith("FORM")]
    if fights:
        head = "| Key | Job | " + " | ".join(n.split(" (")[0].replace("Fight, ", "").replace("Fight", "no form") for _, (n, _) in fights) + " |"
        out.append(head); out.append("|---" * (2 + len(fights)) + "|")
        for i, k in enumerate(FIGHT):
            out.append(f"| **{k}** | {FJOB[i]} | " + " | ".join(show(v[i]) if i < len(v) else "—" for _, (_, v) in fights) + " |")
        out.append("")
    for slot, title, jobs in (("SHIFT","Shift +",SHIFTJ),("CTRL","Ctrl +",CTRLJ)):
        v = plans.get(slot, ("", []))[1]
        cells = []
        for i, k in enumerate(MOD):
            val = "Hearthstone" if (slot == "CTRL" and i == 4) else (show(v[i]) if i < len(v) else "—")
            cells.append(f"{k} {val}")
        out.append(f"**{title}** " + " · ".join(cells) + "  ")
    m = plans.get("MODES", ("", []))[1]
    out.append("**Modes** " + " · ".join(f"{i+1} {show(m[i]) if i < len(m) else '—'}" for i in range(3)) + " · V/B racials\n")
out.append("## Racials (V combat · B utility)\n\n| Race | V | B |\n|---|---|---|")
for path in sorted(glob.glob(os.path.join(root, "Modules/ActionBars/Races/*.lua"))):
    src = open(path).read()
    v = re.search(r"MODES \+ 3\] = (.*?), -- V", src).group(1); b = re.search(r"MODES \+ 4\] = (.*?), -- B", src).group(1)
    pv = parse_value(v, 0)[0]; pb = parse_value(b, 0)[0]
    out.append(f"| {os.path.basename(path)[:-4]} | {show(pv)} | {show(pb)} |")
open(os.path.join(root, "docs/CLASSES.md"), "w").write("\n".join(out) + "\n")
