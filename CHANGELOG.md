# Changelog

## Unreleased
- More game settings: key-down casting, spell queue, self-cast, loot under mouse, locked bars, health/mana numbers, threat warning, class colours, quick quest text, no tutorials, steady camera, sound in background, interact key setting. Reasons in `docs/SETTINGS.md`.
- `/lazy export settings all` saves every setting the client has (value, default, description) to SavedVariables. Settings listing now also works on clients without `C_Console`.
- Spells you haven't learned yet are listed one per line with the level you get them at (or "talent"), soonest first, each only once. Levels for Druid so far (`Modules/ActionBars/Levels/`).
- `/lazy` prints one status line per part (ok, warning, skipped, FAILED) with what it did and what's missing, then a summary. `/lazy log` copies the full report.
- `/lazy export settings` now copies every setting you changed from the game default (graphics and account values left out), to use as the baseline in `CVars.lua`.
- New docs for players: `docs/DESIGN.md` (why it's built this way) and `docs/play/` (how to fight, one guide per class: Druid, Warrior, Priest, Paladin, Hunter, Shaman, Mage).
- Buttons now sit in keyboard order: Fight bar Q W R T · A G · Z X C, Shift/Ctrl bars Q W R T G. Each key keeps its job.
- Class and race files are written by key, in keyboard rows (`Q = "Shred",  W = "Claw"`), so a file reads like your keyboard. Leave a key out for an empty button.
- The game's default number keys 4–0, -, = and old Alt+1–5 binds are cleared, so buttons answer only to their Lazy key (Rip no longer also on 4).
- The game's stance bar is hidden (forms are on the Modes bar), and stays hidden after reloads.
- Fix: `/lazy bars` failed with "attempt to call a nil value" in `Lib/ActionSlot.lua` (PickupItem moved to `C_Item.PickupItem` in the modern client).
- Removed `useCompactPartyFrames`, which Forever doesn't have.
- Renamed to **Lazy** (was LazyBars): addon folder `Lazy`, Edit Mode layout `Lazy`, macros `Lazy Claw` / `Lazy Rake`. If you had LazyBars installed, delete the old `AddOns/LazyBars` folder and the old `LB Claw` / `LB Rake` macros.
- **Four semantic bars**, one per keyboard layer, stacked and centered: Modes (1 2 3 forms/stances, V B racials), Ctrl (buffs, mount, food, Hearthstone), Shift (heal, defend, control, dispel), Fight (the rotation, swaps with form). Same key, same job on every class.
- All nine class plans rewritten to that scheme; racials moved to the Modes bar.
- Edit Mode layout in the repo: each bar shows exactly its buttons, unused bars hidden.
- `docs/CLASSES.md`: every class, every key, generated from the class files.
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
