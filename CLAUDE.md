# CLAUDE.md — notes for future sessions

Personal WoW: Forever addon for Erik. One command (`/lazy`) sets left-hand ESDF keybinds and fills action bars for any class. Distributed as a public GitHub repo installed via WowUp on several computers; releases are built by the BigWigs packager on version tags.

## Map

| Path | What it is |
|---|---|
| `LazyBars.toc` | Addon manifest. Interface `16001, 11507` is a guess for Forever; verify in game (`/dump select(4, GetBuildInfo())`). `@project-version@` is filled by the packager. |
| `Data.lua` | Everything a user edits: key layout, slot numbers, per-class spell plans (`ns.CLASSES`). |
| `Core.lua` | Logic: spellbook scan (highest rank = last entry per name), `place`, `ns.SetBindings`, `ns.FillBars`, `/lazy` slash command. |
| `docs/KEYBINDS.md` | Moonlander/Oryx setup and a no-addon `/run` fallback. |
| `README.md` | User-facing description, usage, limitations, known issues, roadmap. |
| `CHANGELOG.md` | Version history. |
| `.pkgmeta` | BigWigs packager config (package name, files excluded from the zip). |
| `.github/workflows/release.yml` | Builds and publishes a release on `v*` tags. |

## Design rules

- Keys bind to action **slots**, never to spells; each slot has the same role on every class (see README table). Keep that contract when editing plans.
- A plan entry is a spell name or a list of fallbacks; first known spell wins. Always highest rank (Erik confirmed).
- Bar slot starts: main 1, FORM1 73, FORM2 85, FORM3 97, Bar 2 = 61, Bar 3 = 49 (Classic numbering).
- Never act in combat (`InCombatLockdown` guard). No gameplay automation.
- Erik wants one canonical copy of files; don't leave duplicate/backup files around.

## Status

- v1.0.0: untested in game. No Lua syntax checker was available when written.
- Supports Erik's classes generically (he plays five; main is a Tauren Feral druid, also a fury/prot warrior hybrid).

## Open work / ideas

- Fix spell names and slot numbers after first in-game test (Erik reports empty slots).
- Edit Mode layout: save Erik's own bar positions (Edit Mode export string) and apply on each character. Started discussing, paused by Erik — confirm Forever has Edit Mode first.
- Optional in-game editor for `ns.CLASSES` (SavedVariables per class). Not started.
