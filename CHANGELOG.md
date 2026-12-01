# Changelog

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
