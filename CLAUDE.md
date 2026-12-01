# CLAUDE.md — notes for future sessions

Erik's personal plug-and-play UI setup for WoW: Forever. Goal: install on any computer, type `/lazy`, get the identical UI. When Erik changes his setup, the change is captured here and distributed via a public GitHub repo (er1cAk/wow-lazy) installed with WowUp on several computers; releases are built by the BigWigs packager on `v*` tags.

## Map

| Path | What it is |
|---|---|
| `LazyBars.toc` | Manifest and **load order** (Init → Config → Classes → Spellbook → Modules → Commands). New files must be listed here. Interface `16001, 11507` is a guess for Forever; verify in game (`/dump select(4, GetBuildInfo())`). |
| `Config/Keys.lua` | `ns.KEYS`: main/bar2 key lists, ESDF movement, extra binds. |
| `Config/Slots.lua` | `ns.SLOT` bar start slots, `ns.ITEMS` fixed items (Hearthstone). |
| `Classes/*.lua` | One file per class, `ns.CLASSES.<CLASS> = { [S.MAIN] = {...}, ... }`. |
| `Modules/Keybinds.lua` | Module `binds`: applies `ns.KEYS`, `SaveBindings(1)`. |
| `Modules/ActionBars.lua` | Module `bars`: places class plan + items. |
| `Core/Init.lua` | Namespace, `ns.Print`, `ns.RegisterModule`, `ns.GetModule`. |
| `Core/Spellbook.lua` | `ns.Spellbook.Scan/Pickup` (modern C_SpellBook + Classic fallback). |
| `Core/Commands.lua` | `/lazy` (all modules in `order`), `/lazy <name>`, `/lazy help`. pcall per module. |
| `docs/KEYBINDS.md` | Moonlander/Oryx setup and a no-addon `/run` fallback. |
| `README.md` | User-facing description, structure, usage, limitations, known issues, roadmap. |
| `CHANGELOG.md` | Version history. |
| `.pkgmeta`, `.github/workflows/release.yml` | Packaging and release. |

## Adding a part of the UI

New file in `Modules/`, call `ns.RegisterModule({ name, order, description, run })`, add it to the `.toc` before `Core\Commands.lua`. Data it needs goes in `Config/`.

## Design rules

- Keys bind to action **slots**, never to spells; each slot has the same role on every class (see README table). Keep that contract.
- A plan entry is a spell name or a list of fallbacks; first known spell wins. Always highest rank (Erik confirmed).
- Bar slot starts (Classic numbering): main 1, FORM1 73, FORM2 85, FORM3 97, Bar 2 = 61, Bar 3 = 49.
- Never act in combat (`InCombatLockdown` guard). No gameplay automation.
- Erik wants one canonical copy of files; don't leave duplicate/backup files around.
- Erik prefers short answers without recaps.

## Status

- v1.0.0 flat layout on `main`; v1.1.0 restructure (Config/Classes/Modules/Core). Untested in game; no Lua syntax checker was available.
- Pushing tags from the Claude session was blocked (HTTP 403); Erik pushes tags from his own machine.

## Open work / ideas

- Fix spell names and slot numbers after first in-game test.
- `Modules/EditMode.lua`: store Erik's Edit Mode export string and apply it on every character. Confirm Forever has Edit Mode and its import API first.
- `Modules/Settings.lua`: apply Erik's CVars (e.g. action targeting, sticky targeting).
- Optional in-game editor for class plans (SavedVariables per class).
