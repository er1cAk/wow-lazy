# CLAUDE.md — notes for future sessions

Erik's personal plug-and-play UI setup for WoW: Forever. Goal: install on any computer, type `/lazy`, get the identical UI. When Erik changes his setup, the change is captured here and distributed via a public GitHub repo (er1cAk/wow-lazy) installed with WowUp on several computers; releases are built by the BigWigs packager on `v*` tags.

**Designed mainly for a split keyboard (ZSA Moonlander, configured in Oryx).** Left half does everything: ESDF movement, abilities around it, Shift/Ctrl/Alt on the left thumb cluster; right hand on the mouse, right half only for typing. Keep new keybinds reachable from the left half without stretching, and keep modifiers on the thumbs. Normal keyboards are a secondary target.

## Map

| Path | What it is |
|---|---|
| `LazyBars.toc` | Manifest and **load order** (Core/Init → Lib → Modules → Core/Commands). New files must be listed here. Interface `16001, 11507` is a guess for Forever; verify in game (`/dump select(4, GetBuildInfo())`). |
| `Core/Init.lua` | Namespace, module registry (`ns.RegisterModule`, `ns.GetModule`), the module contract. No WoW logic. |
| `Core/Commands.lua` | `/lazy` (all modules by `order`), `/lazy <name>`, `/lazy help`. `pcall` per module. Loaded last. |
| `Lib/Log.lua` | `ns.Log.Print`. |
| `Lib/Spellbook.lua` | `ns.Spellbook.Scan/Pickup` (modern C_SpellBook + Classic fallback). Stateless. |
| `Modules/Keybinds/Layout.lua` | `ns.Keybinds` data: main/bar2 key lists, ESDF movement, extra binds. |
| `Modules/Keybinds/Keybinds.lua` | Module `binds`: applies the layout, `SaveBindings(1)`. |
| `Modules/ActionBars/Slots.lua` | Creates `ns.ActionBars` with `SLOT`, `CLASSES = {}`, `RACES = {}`, `ITEMS` (Hearthstone). Loads first in the module. |
| `Modules/ActionBars/Classes/*.lua` | One file per class, `ns.ActionBars.CLASSES.<CLASS> = { [S.MAIN] = {...}, ... }`. |
| `Modules/ActionBars/Races/*.lua` | One file per race (Erik wants each combination reviewable on its own), `ns.ActionBars.RACES.<RACETOKEN> = { [S.BAR3+1] = combat (V), [S.BAR3+2] = utility (B) }`. Keyed by upper-case `UnitRace` token (Undead = SCOURGE). Unknown token (Skyborne guessed) falls back to trying every race. Names from pre-launch guides. |
| `Modules/ActionBars/ActionBars.lua` | Module `bars`: places the class plan + items. |
| `docs/ORYX.md` | Moonlander/Oryx WoW layer: diagram + steps. Keep in sync with `Modules/Keybinds/Layout.lua`. |
| `docs/KEYBINDS.md` | In-game bind setup order and a no-addon `/run` fallback. |
| `README.md` | User-facing description, structure, usage, limitations, known issues, roadmap. |
| `CHANGELOG.md` | Version history. |
| `.pkgmeta`, `.github/workflows/build-addon-release.yml` | Packaging and release. |

## Architecture (Erik's call, staff-engineer view: isolation, long-term maintenance)

- Group by **feature**, not by type. Each `Modules/<Name>/` owns its data file(s) and its logic; deleting the folder removes the feature.
- **Core** stays tiny: registry + `/lazy` dispatch, no WoW knowledge.
- **Lib** holds shared, stateless helpers. Dependencies point Modules → Lib → Core only.
- Module data lives in its own namespace table (`ns.Keybinds`, `ns.ActionBars`), not loose on `ns`.
- Contract: `{ name, order, description, apply, export? }`.

## Adding a part of the UI

Create `Modules/<Name>/` with a data file and a logic file calling `ns.RegisterModule`, list them in the `.toc` before `Core\Commands.lua`.

## Design rules

- Keys bind to action **slots**, never to spells; each slot has the same role on every class (see README table). Keep that contract.
- A plan entry is a spell name or a list of fallbacks; first known spell wins. Always highest rank (Erik confirmed).
- Bar slot starts (Classic numbering): main 1, FORM1 73, FORM2 85, FORM3 97, Bar 2 = 61, Bar 3 = 49 (49 Hearthstone, 50 combat racial, 51 utility racial).
- Never act in combat (`InCombatLockdown` guard). No gameplay automation.
- Erik wants one canonical copy of files; don't leave duplicate/backup files around.
- Erik prefers short answers without recaps.
- Prefer one small file per variant (class, race, ...) over one big table, so each can be reviewed alone.

## Status

- v1.0.0 flat layout on `main`; v1.1.0 feature-based restructure in PR #1 (branch `restructure`). Untested in game; no Lua syntax checker was available.
- Pushing tags from the Claude session was blocked (HTTP 403); Erik pushes tags from his own machine.

## Open work / ideas

- Fix spell names and slot numbers after first in-game test.
- `Modules/EditMode/`: store Erik's Edit Mode export string and apply it on every character (`export` captures it). Confirm Forever has Edit Mode and its import API first.
- `Modules/Settings/`: apply Erik's CVars (e.g. action targeting, sticky targeting).
- Optional in-game editor for class plans (SavedVariables per class).
