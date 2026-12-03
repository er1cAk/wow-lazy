<p align="center"><img src="assets/logo.svg" width="160" alt="Lazy logo: a stone keycap dozing by a campfire"></p>

# Lazy

My plug-and-play UI setup for World of Warcraft: Forever. Install it on any computer, type `/lazy`, and the UI comes out the same every time. When I change something, I update it here and every computer gets the change through WowUp.

> **Built for split keyboards, works on any keyboard.** The left half does everything: ESDF movement, abilities around it, Shift on the outer pinky column, Space and Ctrl on the thumbs, the bottom row left to the game. The right hand stays on the mouse and only types in chat. Only keys every keyboard has are bound, so it works the same on a ZSA Moonlander, a ZSA Voyager, other split boards, or a normal keyboard.

**For lazy players:** install, type `/lazy`, play. Keybinds, bars, bar positions, game options, raid frames and click casting are done for you, on every character and every computer.

Every key has the **same job on every class**: W is always your main button, T your big hit, Shift+T your crowd control, Ctrl+W your main buff. Switch characters and your hands already know where things are.

- **How to fight with it**, class by class: [docs/play/](docs/play/README.md) (all nine classes)
- **Why it's built this way:** [docs/DESIGN.md](docs/DESIGN.md)
- **Every key of every class:** [docs/CLASSES.md](docs/CLASSES.md)

> Status: early and **untested in game**. Spell names come from Forever's own game data (build 1.60.1.71139) and are checked on every change, so a key never names a spell Forever doesn't have.

## Lazy start

1. Install with WowUp (below).
2. Out of combat, type `/lazy`, then press **Reload** when it asks. Do it once per character, and again when you learn new spells.
3. Open your class's [play guide](docs/play/README.md) and go.

## Install

> **The addon folder is now `wow-lazy`** (from v1.3.0; it was `Lazy`, and `LazyBars` before that). After updating, delete the old `Interface/AddOns/Lazy` (and `LazyBars`) folder, otherwise both copies load. Lazy warns in chat while an old copy is still there. The `/lazy` command, your layout and macros stay the same.

> **Two layouts.** `/lazy` (and `/lazy v1`) keeps the 1.x layout you know, frozen as released in 1.6 ([its docs](https://github.com/er1cAk/wow-lazy/tree/v1.6.0/docs)). **`/lazy v2`** switches this character to the new one, **the keyboard for fighting**: each layer uses the number, top and home rows, the bottom row (Z X C V B) is the game's again (sheathe, sit, character, nameplates, bags), pull, cooldown, mobility and the racial move up to **1 2 3 4**, your fight items to **Shift 1–5**, and forms, stances, auras, aspects and pet summons become clicks. Lazy remembers the choice per character; `/lazy v1` goes back. The first `/lazy v2` moves your potions from 4 5 to Shift 1–5 (or a click-only room), the Hearthstone off Ctrl G, and gives the bottom-row keys back to the game. Party targeting leaves Shift 1–5 in v2: use the game's F1–F5, mouseover or a frame click. This page and the docs describe v2.

**With WowUp (recommended, updates automatically on every computer)**
1. In WowUp choose **Get Addons → Install from URL**.
2. Paste this repository's GitHub URL.
3. New releases show up in WowUp like any other addon update.

**By hand**
Download the zip from the latest GitHub release and unzip it into `World of Warcraft/_forever_/Interface/AddOns/` (the exact folder name for Forever may differ).

If the addon list shows Lazy as out of date, tick **Load out of date AddOns** on the character screen.

## First-time setup

1. **Keyboard:** set up a gaming layer on your split keyboard (recommended). Two layers: [docs/KEYBOARD.md](docs/KEYBOARD.md) is the keyboard (Oryx) layer, which key sends what; [docs/KEYBINDS.md](docs/KEYBINDS.md) is the WoW layer, what each key and click does.
2. **In game, out of combat:** type `/lazy`. It turns on the bars it uses and saves keybinds for this character (the game's Character Specific Keybindings turns on by itself). When it's done it asks you to reload: press **Reload** (or type `/reload`).

Run `/lazy` once on each character. Run it again whenever you learn new spells.

## Commands

| Command | What it does |
|---|---|
| `/lazy` | Sets up everything (runs every module) with this character's layout (v1 until you choose) |
| `/lazy v1` / `/lazy v2` | Switches this character to that layout and sets up everything; `/lazy v2 bars` runs one part |
| `/lazy settings` | Game options (CVars) |
| `/lazy editmode` | Edit Mode layout |
| `/lazy raidframes` | Native party/raid frames + click casting |
| `/lazy binds` | Keybinds only (saved for this character; keys with nothing on them keep your own bind or the game's action) |
| `/lazy bars` | Action bars only (for the current character) |
| `/lazy export editmode` | Copy your current Edit Mode layout, to paste into the repo |
| `/lazy export raidframes` | Copy your current raid frame options and click casting |
| `/lazy export settings` | Copy every setting you changed from the game default (graphics and account values left out) |
| `/lazy export settings all` | Save every setting the client has to `SavedVariables/Lazy.lua` (after `/reload`) |
| `/lazy log` | Copy the full report of the last run (to paste when something needs fixing) |
| `/lazy help` | Lists all parts |

After each run, Lazy prints one line per part, with what it did and what went wrong:

```
Lazy: settings ok - 8 set
Lazy: bars warning - 28 spells placed; 3 not learned yet (run /lazy again when you learn them)
    Lacerate - level 25
    Dash - level 26
    Primal Bite - level 40
Lazy: binds ok - 52 keys bound; changes:
    the game's again: B Open All Bags, C Character Info, X Sit/Move Down, Z Sheathe/Unsheathe Weapon
Lazy: editmode skipped - Edit Mode isn't available in this client
Lazy: raidframes ok - frame options set; 8 click bindings
Lazy: done: 3 ok, 1 warning, 0 failed, 1 skipped.
Lazy: /reload to finish: until then your action bars can throw errors in combat.
```

Then a popup asks to reload. Reload: while `/lazy` runs, the game's own bar, settings and Edit Mode code runs inside Lazy's addon code, and until a reload Forever treats those frames as touched by an addon: in combat each ability press throws *"Secret values are only allowed during untainted execution"* on the action buttons. Everything Lazy set stays after the reload. Copy the report with `/lazy log` first if you need it; a reload clears it.

## The layout (v2)

The bars are a picture of your keyboard: every button sits at its key's spot, one small keyboard per layer side by side at the bottom of the screen: Shift on the left, plain in the middle, Ctrl on the right, three rows each (number, top, home). Rows are the keyboard's rows, columns its columns; movement keys and keys without a button are empty spots. Every key has the **same job on every class and in every form**, so a new character or a new form needs no learning. **The keyboard is for fighting**: the bottom row (Z X C V B, with or without Shift or Ctrl) keeps the game's own keys, and what you set once between fights is a click.

```
                               [ stance bar: click ]
      Shift                    plain                    Ctrl                    click only
[1] [2] [3] [4] [5]      [1] [2] [3] [4] [5]      pet bar 1-5              [ ] [ ] [ ] [ ]
[Q] [W]  ·  [R] [T]      [Q] [W]  ·  [R] [T]      [Q] [W]  ·  [R] [T]      [ ] [ ] [ ] [ ]
[A]  ·   ·   ·  [G]      [A]  ·   ·   ·  [G]       ·   ·   ·   ·  [G]      [ ] [ ] [ ] [ ]
                         [ Lazy's click bar ]     [ click only     ]
```

| Key | Plain | **Shift** + | **Ctrl** + |
|---|---|---|---|
| 1 2 3 | pull · cooldown (+ burst racial) · mobility | your fight items | pet bar |
| 4 5 | combat racial · one more fight spell | your fight items | pet bar |
| Q | opener | emergency | mount / travel |
| W | builder | heal / defend 1 | buff 1 |
| R | second attack | heal / defend 2 | buff 2 |
| T | finisher | crowd control | food / water / conjure |
| A · G | interrupt / stealth · execute / taunt | second cleanse · cleanse | interact · |
| Z X C V B | the game's: sheathe, sit, character, nameplates, bags | the game's | the game's |

**Clicks:** forms and stances on the game's stance bar on top of the number row. Auras, aspects, armors, pet summons and the utility racial on Lazy's click bar under the main bar. Your Hearthstone, food and anything else you'd rather click in the click-only rooms (under and right of the Ctrl grid).

**Your items:** Shift 1–5 are yours: Lazy binds them but never fills or clears them. Potions, bandage and trinkets go there; empty buttons stay hidden. An item on a key Lazy fills now moves there (or to a click-only room) by itself. Game keys Lazy took (reply, target last hostile, sound) move to Ctrl + a right-hand letter; see [docs/KEYBINDS.md](docs/KEYBINDS.md). A key with nothing on it on this character keeps the game's own action. Movement is **ESDF**, also with Shift or Ctrl held. The Fight keys change with form or stance (W is Claw in Cat, Lacerate in Bear): the main bar swaps by itself, and 1 2 3, which sit on their own bar, get a small macro per key where the spell differs by form. Shift and Ctrl keys stay the same in every form, except where a form can't cast the caster spell and gets its own instead (druid: Shift Q is Frenzied Regeneration in Bear, Barkskin in Cat); those get the same kind of macro. A caster heal, cleanse or buff that has no form version leaves the form and casts in one press; a warrior key whose spell needs another stance switches first, press again to cast. Spells cast on the unit under your mouse (game setting, see below), else your target, else you. Full per-class list: [docs/CLASSES.md](docs/CLASSES.md).

## How it works

- `/lazy bars` reads your class, looks up that class's plan in your layout (`Layouts/V2/Classes/<Class>.lua` for v2, `Layouts/V1/...` for v1), and scans your spellbook.
- Each key lists one or more spells in order of preference. The first one the character knows is placed, so the bars follow your talents (for example the warrior strike slot tries Mortal Strike, then Bloodthirst, then Shield Slam).
- Spells always go in at their **highest known rank**.
- Classes with forms or stances get each bar filled at once: druid Cat, Prowl and Bear bars; warrior Battle, Defensive and Berserker bars; rogue Stealth bar. Hybrid specs (feral cat/bear, fury/protection) are covered this way.
- A key can be a small **smart macro** that still does one thing per press: the first spell that applies (warrior A: Shield Bash with a shield, Pummel in Berserker, else switch to Berserker), two spells where the first is off the global cooldown (druid Shift Q: Nature's Swiftness + Healing Touch), or leave the form and cast (druid heals). Lazy writes them as `Lazy Key …` character macros; the game shows the spell's icon. No automation: every press is yours, and a macro never chooses targets or timing for you.
- Racials: a race's burst (Orc Blood Fury, Troll Berserking, Night Elf Elune's Light, Gnome Eureka!) fires with your cooldown on 2 in the same press; the combat racial goes on 4 (the number row works in every form), the utility one (Perception, Find Treasure, Cannibalize) on the click bar. Warlocks keep 2 for Life Tap, so their burst racial goes on 5. Each race has its own file in `Modules/ActionBars/Races/`; the addon picks yours automatically.
- **Mouseover cast** is the game's own setting (`enableMouseoverCast`, turned on by `/lazy settings`): a spell goes to the unit under your mouse, on the world or on a frame, else your target, else you for a helpful spell. No mouseover macros needed.
- Spells you don't know yet are skipped and listed in chat with the level you learn them at. Run `/lazy` again after you learn them.
- Every spell name is checked against Forever's own data: `Modules/ActionBars/Spells/<Class>.lua` lists every spell each class can learn (level, ranks, talent, passive, forms it can't be cast in), generated from the game client's tables by `tools/gen_spells.py`.

## Project structure

Grouped by feature: each module owns its logic and its data. Delete a module folder and the feature is gone. Each layout owns what it decides (keys, bars, Edit Mode, class plans): delete `Layouts/V1/` and v1 is gone.

```
wow-lazy.toc             load order (Core -> Lib -> Layouts -> Modules -> Commands)
Core/
  Init.lua                   namespace, module and layout registry (no WoW logic)
  Commands.lua               the /lazy command (and /lazy v1, /lazy v2)
Lib/                         shared, stateless helpers
  Log.lua                    chat output
  KeyOrder.lua               which button each key sits on (its spot on the keyboard)
  Player.lua                 your class and race
  Spellbook.lua              finds known spells (highest rank, fallbacks)
  ActionSlot.lua             puts spells and items on action slots
  Copy.lua                   copy-text popup used by exports
  CVar.lua                   read/write game options
Layouts/
  V1/                        /lazy, /lazy v1: the 1.x layout, frozen as released in 1.6
    Layout.lua               key grid, keybinds, bar slots, Edit Mode string
    Classes/Druid.lua …      spells per key, one file per class
  V2/                        /lazy v2: the keyboard for fighting
    Layout.lua               key grid, keybinds, bar slots, Edit Mode string  <- edit
    Classes/Druid.lua …      spells per key, one file per class  <- edit
Modules/
  Keybinds/                  /lazy binds
    Keybinds.lua             applies the layout's keybinds
  ActionBars/                /lazy bars
    Init.lua                 shared data: races, spells
    Races/Tauren.lua …       racial actives, one file per race (burst, combat, utility)  <- edit
    Spells/Druid.lua …       every spell each class can learn, from the game's data (generated)
    ActionBars.lua           applies your layout's plan for your class
  Settings/                  /lazy settings
    CVars.lua                game options to set  <- edit
    Settings.lua             applies them
  EditMode/                  /lazy editmode
    EditMode.lua             imports and activates your layout's Edit Mode string
  RaidFrames/                /lazy raidframes
    Options.lua              native raid frame options  <- edit
    ClickCasting/Druid.lua … click-cast spells per class  <- edit
    RaidFrames.lua           applies them
docs/DESIGN.md               why it's built this way
docs/SETTINGS.md             every game setting Lazy sets, and why
docs/play/                   how to fight, one guide per class
docs/KEYBOARD.md             layer 1: keyboard / Oryx (Moonlander, Voyager)
docs/KEYBINDS.md             layer 2: WoW keys + click casting, no-addon fallback
docs/CLASSES.md              every class, every key (generated by tools/gen_classes_md.py)
data/forever/<build>/        WoW Forever's own client tables (CSV), the only spell source (not packaged)
tools/gen_spells.py          builds Modules/ActionBars/Spells/ from those tables
tools/db.py                  looks up a spell or table rows in them
tools/check.py               the pull-request check: spell names, passives, forms, CLASSES.md, .toc, Lua syntax
```

Dependencies only point one way: Modules use Layouts, Lib and Core; Layouts are data; Lib uses Core; Core uses nothing.

## Customising

- **Change a key:** edit `binds` and `grids` in `Layouts/V2/Layout.lua` (v1 is frozen).
- **Change a race's racials:** edit `Modules/ActionBars/Races/<Race>.lua`.
- **Change a class's spells:** edit `Layouts/V2/Classes/<Class>.lua`. Spells are written by the key you press, in keyboard rows (`Q = "Shred",  W = "Claw"`). Leave a key out to keep it empty. Use `{"Spell A", "Spell B"}` for fallbacks. Names must match `Modules/ActionBars/Spells/<Class>.lua`. Run `python3 tools/gen_classes_md.py` afterwards to refresh `docs/CLASSES.md`, then `python3 tools/check.py` (the same check runs on every pull request).
- **After a Forever patch:** put the new build's tables in `data/forever/<new build>/` (see its README), run `python3 tools/gen_spells.py --build <new build>`, then `python3 tools/check.py` lists every key whose spell changed.
- **Change game options:** edit `Modules/Settings/CVars.lua`. To start from your own setup, type `/lazy export settings` and paste the result in; or send the `SET` lines from `WTF/Config.wtf`.
- **Save your bar positions:** arrange the UI in Edit Mode and save it as a custom layout, type `/lazy export editmode`, copy the string into `editMode.layout` in `Layouts/V2/Layout.lua`, commit and release. Every computer gets the same layout on the next `/lazy`.
- **Click casting:** edit `Modules/RaidFrames/ClickCasting/<Class>.lua`, or set it up in the game's Click Casting window and copy it with `/lazy export raidframes`. There's a file for every class.
- **Add a new part of the UI:** create `Modules/<Name>/` with a data file and a logic file that calls

  ```lua
  ns.RegisterModule({
    name = "editmode",          -- /lazy editmode
    order = 30,                 -- order inside plain /lazy
    description = "UI layout",
    apply = function(report) ... end, -- set it up; report:Done/Warn/Skip/Fail(text)
    export = function() ... end -- optional: capture the current UI
  })
  ```

  then list the files in `wow-lazy.toc` before `Core\Commands.lua`. `/lazy` picks it up automatically.

Commit and tag a new version; WowUp updates it on every computer.

## Native first

The goal is as few addons as possible. Lazy sets up Blizzard's own features instead:
- **Party/raid frames + click casting** instead of VuhDo/HealBot (`/lazy raidframes`). Every class uses the same mouse scheme: Shift+Left quick heal, Shift+Right second heal, Ctrl+Left big heal, Ctrl+Right dispel, Middle second dispel, Shift+Ctrl+Left/Right buffs (no Alt needed), Shift+Middle emergency or resurrect (druids: Ctrl+Middle Rebirth in combat). Plain left click still targets.
- **Combined bags** instead of Bagnon, if Forever's client has the option (`combinedBags` in Settings).

Gap: native frames show fewer of your own buffs than VuhDo, so a missing Mark of the Wild is slightly harder to spot.

## Limitations

- Must be run **out of combat** (WoW blocks bar and binding changes in combat).
- `/lazy bars` **empties only what it fills**: the keys your class plan names (in every form), the racial keys and the click bar, so nothing from an older setup stays behind. An item on one of those keys (a potion on 4 from an older layout) moves to a free Shift 1–5 key or a click-only room first, and once per character the Hearthstone moves off Ctrl G the same way. Everything you put on any other key stays, so add your own spells and items wherever Lazy has nothing. Spots without a key stay empty, and a spell Lazy places that also sits on one of your keys is taken off; the report lists it. The click-only rooms (bars 5 and 8) are never emptied. Set `CLEAR_FIRST = false` in your layout's `Layout.lua` to empty nothing.
- `/lazy bars` turns on Action Bars 2 to 8; the Edit Mode layout decides where they sit.
- Prowl: Classic clients don't switch to a separate bar while prowling, so Cat Form W and R are small character macros (`Lazy Claw`, `Lazy Rake`) that cast Ravage / Pounce while stealthed. Smart keys and form keys are character macros too: a level-60 druid uses 13 of its 30 character macro slots, other classes fewer.
- Action bars and keybinds are saved **per character**, so run `/lazy` on each one (keybinds turn on the game's Character Specific Keybindings). A character that hasn't run it yet uses the binds an older Lazy saved for the whole account.
- It does not set up items (Hearthstone, mounts, food): drag them where you want them, the click-only rooms are made for it. It does not move or resize bars.
- It does not automate anything in combat; it only sets things up.

## Known issues

- Untested in WoW Forever. Spell names come from Forever's data, but the interface number in the `.toc` and the action slot numbers for forms (73 / 85 / 97, in `Layouts/<V>/Layout.lua`) are taken from Classic.
- Click casting uses the modern `C_ClickBindings` API; if Forever doesn't have it, only the frame options are set.
- Edit Mode uses the modern `C_EditMode` API. If Forever's client doesn't have it, `/lazy editmode` says so and skips.
- Some option names (CVars) may differ in Forever; unknown ones are skipped and listed in chat. Action Targeting is left commented out until its CVar name is confirmed.
- Racial names are checked against Forever's client data, but whether a burst racial is off the global cooldown (needed for 2 to fire both) is still to verify in game.
- Smart macros (form, stance and `[equipped:Shields]` conditions, leaving a form before a heal) are untested in Forever; the list to check is in the pull request that added them.
- Mounts that Forever keeps in the mount journal (the warlock's Felsteed and Dreadsteed) aren't spells, so the warlock's Ctrl Q is empty.
- The druid Prowl bar (slot 85) assumes Forever keeps Classic's separate stealth bar for cat form.

## Roadmap

- Macros, chat windows, addon profiles (VuhDo, Questie, GatherMate) as modules.
- Mount keys from the mount journal.
- Optional in-game editor for the class plans.

## Releasing (for the maintainer)

Releases are automatic. You only publish.

1. **Write commits (or squash-merged pull request titles) as [Conventional Commits](https://www.conventionalcommits.org):**
   - `feat: ...` new feature → minor version (1.2.0 → 1.3.0)
   - `fix: ...` bug fix → patch version (1.2.0 → 1.2.1)
   - `feat!: ...` or a `BREAKING CHANGE:` footer → major version (1.2.0 → 2.0.0)
   - `docs:`, `refactor:`, `ci:`, `chore:`, `test:` → no release on their own (`docs` still shows in the changelog)
   - Optional scope: `feat(bars): ...`, `fix(settings): ...`
2. **On every push to `main`**, the Release action keeps one pull request called `chore(main): release x.y.z` up to date, with the next version and its `CHANGELOG.md` entry.
3. **To publish, merge that pull request.** The action tags `vx.y.z`, creates the GitHub release with the changelog, builds the addon zip and attaches it. WowUp picks it up.

Pull request titles are checked against the same format. Squash merging keeps one clean commit per pull request. To rebuild the zip of an existing tag, run **Build addon release** by hand from the Actions tab.

## License

MIT
