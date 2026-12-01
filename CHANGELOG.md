# Changelog

## Unreleased
- Cat Form W/R become Claw/Ravage and Rake/Pounce macros that switch while prowling.
- `/lazy bars` turns on Action Bar 2 and 3.
- `/lazy bars` empties the bars it manages before placing spells, so old copies (e.g. a second Prowl or Mark of the Wild) disappear. `CLEAR_FIRST = false` keeps them.

## v1.2.0 — 2026-12-01
- New module `settings`: sets game options from `Modules/Settings/CVars.lua` (auto loot, sticky targeting, nameplates, camera zoom...). Unknown options are skipped.
- New module `editmode`: imports your Edit Mode layout from `Modules/EditMode/Layout.lua` and activates it.
- New module `raidframes`: Blizzard party/raid frame options and native click casting for every class, same mouse scheme, replacing VuhDo/HealBot.
- `combinedBags` option (native replacement for Bagnon, if available).
- `/lazy export editmode`, `/lazy export settings` and `/lazy export raidframes` show the current values in a copy box, to paste into the repo.

## v1.1.0 — 2026-12-01
- Restructured by feature: `Core/` (registry, command), `Lib/` (shared helpers), `Modules/Keybinds/` and `Modules/ActionBars/` (each with its own data; class plans live under ActionBars).
- Module system with a fixed contract (`name`, `order`, `description`, `apply`, optional `export`): `/lazy` applies every module, `/lazy <name>` one, `/lazy help` lists them.
- Racial actives on V (combat) and B (utility), one file per race under `Modules/ActionBars/Races/`, placed on Action Bar 3 so they work in every form.
- Each module runs protected, so one failure doesn't stop the rest.

## v1.0.0 — 2026-12-01
- First version: `/lazy`, `/lazy binds`, `/lazy bars`, `/lazy help`.
- ESDF left-hand keybinds, saved account-wide.
- Action bar plans for all nine classes, including druid cat/prowl/bear and warrior stance bars.
- Highest-rank spell placement with per-slot fallbacks.
- Hearthstone on Ctrl+G.
