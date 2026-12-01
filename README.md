# LazyBars

A small World of Warcraft: Forever addon. One command, `/lazy`, sets up left-hand keybinds (made for a split keyboard like the ZSA Moonlander, but it works on any keyboard) and fills your action bars for whatever class you are playing.

Keys are bound to action bar **slots**, and every slot has the same **role** on every class: W is always your main filler, T your finisher, Shift+T your crowd control, Ctrl+W your main buff, and so on. Switch characters and your hands already know where things are.

> Status: early and **untested in game**. Spell names come from Classic and may differ in Forever. Expect a few empty slots until the names are fixed.

## Install

**With WowUp (recommended, updates automatically on every computer)**
1. In WowUp choose **Get Addons → Install from URL**.
2. Paste this repository's GitHub URL.
3. New releases show up in WowUp like any other addon update.

**By hand**
Download the zip from the latest GitHub release and unzip it into `World of Warcraft/_forever_/Interface/AddOns/` (the exact folder name for Forever may differ).

If the addon list shows LazyBars as out of date, tick **Load out of date AddOns** on the character screen.

## First-time setup

1. **Keyboard (optional):** set up a gaming layer on your keyboard. See [docs/KEYBINDS.md](docs/KEYBINDS.md) for the Moonlander / Oryx steps.
2. **Game options:** Esc → Options → Keybindings: turn **Character Specific Keybindings** off. Esc → Options → Action Bars: turn on **Action Bar 2** and **Action Bar 3** (do this on each character).
3. **In game, out of combat:** type `/lazy`.

Run `/lazy` once on each character. Run it again whenever you learn new spells.

## Commands

| Command | What it does |
|---|---|
| `/lazy` | Sets keybinds and fills the action bars |
| `/lazy binds` | Sets keybinds only (saved for the whole account) |
| `/lazy bars` | Fills action bars only (for the current character) |
| `/lazy help` | Lists the commands |

## The layout

Movement is **ESDF** (E forward, D back, S/F strafe). Turn with the mouse.

| Key | Role | Feral druid example (cat / bear) |
|---|---|---|
| W | Main filler / builder | Claw / Maul |
| R | Second rotation ability | Rake / Swipe |
| Q | Third ability / opener | Shred / Demoralizing Roar |
| T | Finisher / big hit | Rip / Bash |
| G | Execute / taunt / 2nd finisher | Ferocious Bite / Growl |
| X | Damage cooldown | Tiger's Fury / Enrage |
| C | Gap closer / escape | Dash / Feral Charge |
| A | Stealth / interrupt | Prowl / Frenzied Regeneration |
| Z | Ranged pull / debuff | Faerie Fire (Feral) |
| 1, 2, 3 | Forms, stances, pets | Cat, Bear, Travel Form |
| Shift+W / R / Q | Heals or defensives | Rejuvenation, Regrowth, Healing Touch |
| Shift+T | Crowd control | Entangling Roots |
| Shift+G | Dispel / cleanse | Remove Curse / Cure Poison |
| Ctrl+W / R | Buffs | Mark of the Wild, Thorns |
| Ctrl+Q | Mount | |
| Ctrl+T | Free (food, water, bandage) | |
| Ctrl+G | Hearthstone | |
| Alt+1 … Alt+5 | Target yourself, party members 1–4 | |

## How it works

- `/lazy` reads your class, looks up that class's plan in `Data.lua`, and scans your spellbook.
- Each slot lists one or more spells in order of preference. The first one the character knows is placed, so the bars follow your talents (for example the warrior strike slot tries Mortal Strike, then Bloodthirst, then Shield Slam).
- Spells always go in at their **highest known rank**.
- Classes with forms or stances get each bar filled at once: druid Cat, Prowl and Bear bars; warrior Battle, Defensive and Berserker bars; rogue Stealth bar. Hybrid specs (feral cat/bear, fury/protection) are covered this way.
- Spells you don't know yet are skipped and listed in chat. Run `/lazy` again after you learn them.

## Customising

Open `Data.lua` in a text editor and change the `ns.CLASSES` table. Each class has a list per bar, in key order W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T). Use a list like `{"Spell A", "Spell B"}` to give fallbacks.

## Limitations

- Must be run **out of combat** (WoW blocks bar and binding changes in combat).
- It **overwrites** the slots in its plan. Slots and bars it doesn't plan are left alone.
- It cannot turn action bars on; do that in Options.
- Action bar contents are saved **per character**, so run `/lazy` on each one. Keybinds are account-wide.
- It does not set up mounts or food that are items (except the Hearthstone), and does not move or resize bars.
- It does not automate anything in combat; it only sets things up.

## Known issues

- Untested in WoW Forever. Spell names, the interface number in the `.toc`, and the action slot numbers for forms (73 / 85 / 97) are taken from Classic.
- Some Forever spells were renamed or added (for example *Primal Bite*); those are not in the plans yet.
- The druid Prowl bar (slot 85) assumes Forever keeps Classic's separate stealth bar for cat form.

## Roadmap

- Save and restore your own **Edit Mode** layout (bar positions) on every character.
- Fix spell names after in-game testing.
- Optional in-game editor for the class plans.

## Releasing (for the maintainer)

Push a version tag (`git tag v1.0.1 && git push --tags`). The GitHub Action in `.github/workflows/release.yml` runs the BigWigs packager, builds the zip and creates the GitHub release that WowUp picks up.

## License

MIT
