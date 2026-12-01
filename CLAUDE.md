# CLAUDE.md — notes for future sessions

Erik's personal plug-and-play UI setup for WoW: Forever. Goal: install on any computer, type `/lazy`, get the identical UI. When Erik changes his setup, the change is captured here and distributed via a public GitHub repo (er1cAk/wow-lazy) installed with WowUp on several computers; releases are built by the BigWigs packager on `v*` tags.

**Built for split keyboards, portable to any keyboard.** Erik uses a ZSA Moonlander (may switch to a Voyager) and wants the repo usable by others. Left half does everything: ESDF movement, abilities around it, outer pinky column = Esc, Tab, Backspace, Shift (Erik's own), thumbs = Space (closest key) + Ctrl, no Alt needed (party targeting on Shift+1–5; Moonlander: extra row under Z = Ctrl, Alt like a normal keyboard, layer-switch/hold keys moved to the arrows; Alt only needed for Alt+click buffs); right half only for typing. **Only bind keys every keyboard has** (number row 1–5, letter rows Q–T / A–G / Z–B, Shift, Ctrl, Space) and design for the smallest common split board (Voyager: 6 columns, 4 rows, 2 thumb keys). No tap-hold on the WoW layer.

## Map

| Path | What it is |
|---|---|
| `wow-lazy.toc` | Manifest (the addon folder and package are `wow-lazy`, matching the repo, which is also the name WowUp gives it; title `wow-lazy`; `/lazy`, the Edit Mode layout "Lazy" and the "Lazy …" macros keep their names) and **load order** (Core/Init → Lib → Modules → Core/Commands). New files must be listed here. Interface `16001, 11507` is a guess for Forever; verify in game (`/dump select(4, GetBuildInfo())`). |
| `Core/Init.lua` | Namespace, module registry (`ns.RegisterModule`, `ns.GetModule`), the module contract. No WoW logic. |
| `Core/Commands.lua` | `/lazy` (all modules by `order`), `/lazy <name>`, `/lazy export <name>`, `/lazy log`, `/lazy help`; prints one status line per module and a summary; runs each module's optional `onLogin` on PLAYER_LOGIN. `pcall` per module. Loaded last. |
| `Lib/Log.lua` | `ns.Log.Print`; per-module status reports: `NewReport(name)` with `:Done/:Warn/:Skip/:Fail(text)`, `Status`, `Summary` (one coloured line per module + totals), `ShowLast` (`/lazy log`). |
| `Lib/KeyOrder.lua` | Single source for button positions: the **strict keyboard grid**. `GRIDS` holds each bar kind's rows as strings (`"QW.RT"`, `.` = empty spot), 6 columns per bar. `Keys(kind, prefix, frame)` → `{ [button] = key }`, `Button(kind, key, frame)` → button number; both read the frame's `addButtonsToTop`/`addButtonsToRight` (MainActionBar and bars 2, 3, 6, 7 fill bottom-up; bars 4 and 5 top-down). Used by Keybinds and ActionBars. |
| `Lib/Copy.lua` | `ns.Copy.Show(title, text)`: StaticPopup with a selected edit box for copying exports. |
| `Lib/CVar.lua` | `ns.CVar.Get/Set/ApplyAll/Export`, shared by Settings and RaidFrames. |
| `Lib/Player.lua` | `ns.Player.Class()`, `ns.Player.Race()` (upper-case tokens), `ns.Player.RaceID()` (numeric, for race masks). |
| `Lib/Macro.lua` | `ns.Macro.Ensure(name, body)` (per-character `Lazy ` macros), `StealthBody`. |
| `Lib/ActionSlot.lua` | `ns.ActionSlot.PlaceSpell(slot, entry)`, `PlaceMacro`, `PlaceItem(slot, itemID)`, `Clear(slot)`, `ClearRange(first, count)`. |
| `Lib/Spellbook.lua` | `ns.Spellbook.Scan/FindFirst/Pickup` (entries carry `spellID`; `FindFirst` resolves a name or fallback list) (modern C_SpellBook + Classic fallback). Stateless. |
| `Modules/Keybinds/Layout.lua` | `ns.Keybinds.bars` (binding prefix + keys from KeyOrder), ESDF movement, Shift+1–5 targeting, `clear` (default 6–0, -, =, Shift+mouse wheel paging, old Alt+1–5), panels, interact, pet bar, `moved` (old key -> new Ctrl + right-hand key for displaced game actions). Movement keys also bound with Shift/Ctrl (game's Ctrl+S mutes sound). |
| `Modules/Keybinds/Keybinds.lua` | Module `binds`: reads what the game has on every key it will change (`GetBindingAction`), applies the layout, moves displaced game actions per `moved`, reports moved/freed keys as detail lines, `SaveBindings(1)`. |
| `Modules/ActionBars/Slots.lua` | Creates `ns.ActionBars` with `SLOT`, `FRAME` (bar frame per slot start), `CLEAR_FIRST`/`MANAGED` (whole bars emptied before placing)/`MANAGED_KEYS` (only these keys emptied, e.g. 1 2 3 on the number row)/`BAR_SIZE`, `CLASSES = {}`, `RACES = {}`, `SPELLS = {}`, `ITEMS` (`{ bar, kind, key, item }`: Hearthstone on Ctrl G). Loads first in the module. |
| `Modules/ActionBars/Classes/*.lua` | One file per class: `[S.MAIN]`/`FORM1-3` (Fight), `[S.SHIFT]`, `[S.CTRL]`, `[S.MODES]`, each keyed by **physical key** in keyboard rows (`Q = "Shred"`, `["1"] = "Cat Form"`); omitted key = empty button. Ctrl G is the Hearthstone (`ITEMS`). |
| `Modules/ActionBars/Races/*.lua` | One file per race (Erik wants each combination reviewable on its own), `ns.ActionBars.RACES.<RACETOKEN> = { V = combat, B = utility }` (plain bottom row, bar 7). Keyed by upper-case `UnitRace` token (Undead = SCOURGE). Unknown token (Skyborne guessed) falls back to trying every race. Names from pre-launch guides. |
| `Modules/ActionBars/Spells/*.lua` | **Generated** by `python3 tools/gen_spells.py` from Forever's client tables; don't edit. `ns.ActionBars.SPELLS.<CLASS> = { [name] = { level?, talent?, passive?, notIn? = { form names }, races? = { lowMask, highMask }, ranks = { ids } } }`: every spell the class can learn. Used for the not-learned list (level, talent, race filter) and by `tools/check.py`. |
| `Modules/ActionBars/ActionBars.lua` | Module `bars`: `placeClass` (Fight keys on the main bar; bottom-row Z X C via `placeBottomKey`: a spell if the same in every form, else a `Lazy Key <K>` character macro with `[bonusbar:N]` branches), `placeRace`, `placeItems` via Lib helpers; `notLearned` lists missing spells with their level from `SPELLS`, skipping ones the race can never learn. |
| `Modules/Settings/CVars.lua` | `ns.Settings.cvars`: CVar = value. |
| `Modules/Settings/Settings.lua` | Module `settings` (order 5): sets known CVars, lists unknown; `export` copies every CVar that differs from its default (`C_Console.GetAllCommands` + `GetCVarDefault`), minus `ns.Settings.skip` patterns (graphics, account); falls back to the managed list. `export all` saves every CVar (value, default, help) to `LazyDB.cvars` (SavedVariables). Listing falls back to global `ConsoleGetAllCommands` (Classic Era 1.15.0 lacked `C_Console`). |
| `Modules/EditMode/Layout.lua` | `ns.EditMode = { name, layout }`: Erik pastes his Edit Mode export string here. |
| `Modules/EditMode/EditMode.lua` | Module `editmode` (order 30): imports the string as an Account layout named `name` (replacing an existing one), saves, activates (index offset by preset count). `export` copies the active custom layout. No-op if `C_EditMode` is missing. |
| `Modules/RaidFrames/Options.lua` | `ns.RaidFrames = { cvars, clickCasting = {} }`: native raid frame CVars. |
| `Modules/RaidFrames/ClickCasting/*.lua` | One file per class: `{ button, mods, spell }` list, same mouse scheme for every class (see file header). |
| `Modules/RaidFrames/RaidFrames.lua` | Module `raidframes` (order 40): applies CVars, merges click bindings into the current `C_ClickBindings` profile (keeps plain target/menu). Modifier masks learned by probing `GetStringFromModifiers`. `export` dumps options + spell bindings. |
| `docs/KEYBOARD.md` | **Layer 1 (keyboard/Oryx):** which physical key sends which keystroke. Portable diagram, Oryx steps (Moonlander/Voyager). |
| `docs/SETTINGS.md` | Every CVar Lazy sets with the reason, what's left out, how to see all. Keep in sync with `Modules/Settings/CVars.lua`. |
| `docs/DESIGN.md` | Why Lazy is built this way (rules and decisions), for players. Update when a design decision changes. |
| `docs/play/*.md` | One play guide per class (before → open → loop → in trouble → after), written by key. Keep in sync with the class files. Erik's audience: lazy players who want to type `/lazy` and play. |
| `docs/CLASSES.md` | Every class, every key. **Generated** by `python3 tools/gen_classes_md.py` from the class/race files; rerun after editing them. |
| `docs/KEYBINDS.md` | **Layer 2 (WoW):** what each key, modifier and raid-frame click does; setup order; no-addon `/run` fallback. Keep in sync with `Modules/Keybinds/Layout.lua` and the click-casting files. |
| `README.md` | User-facing description, structure, usage, limitations, known issues, roadmap. |
| `CHANGELOG.md` | Version history. |
| `assets/logo.svg`, `Media/Logo.tga` | Logo (original design: stone keycap dozing by a campfire, gold frame). The SVG is the source and the README image (not packaged); the 64×64 TGA is the AddOns-list icon (`## IconTexture: Interface\AddOns\wow-lazy\Media\Logo`), rendered from the SVG with `rsvg-convert -w 64` then ImageMagick `convert ... -compress none Media/Logo.tga`. |
| `tools/gen_spells.py` | Builds `Modules/ActionBars/Spells/` from wago.tools CSVs of one build (`BUILD` at the top; tables cached in `tools/.cache/<build>/`, gitignored; downloads missing ones when online). Data rules it relies on are under "Forever data" below. |
| `tools/check.py` | What CI runs (`.github/workflows/check.yml`, every PR and push to main): class-file and click-casting names exist in `Spells/<Class>.lua`, no passive spell on a key, `docs/CLASSES.md` up to date, a Fight bar spell can be cast in that bar's form or stance (`-v` lists shared-bar spells blocked in some form), `.toc` lists every Lua file and nothing missing, `luac -p` on all Lua (CI installs lua5.1; locally `texlua` can stand in). Run it before pushing. |
| `tools/gen_classes_md.py` | Writes `docs/CLASSES.md`; exposes `parse_value`, `class_plans`, `render` for `check.py`. |
| `.pkgmeta` | Packaging (what's left out of the zip). |
| `.github/workflows/release.yml`, `release-please-config.json`, `.release-please-manifest.json` | release-please: on push to main keeps a release PR (next semver + CHANGELOG from Conventional Commits); merging it tags, creates the release, calls the build. |
| `.github/workflows/build-addon-release.yml` | Reusable build (also manual): checks out the tag and BigWigs packager v2 into `.packager`, runs `release.sh -d` with `GITHUB_EVENT_NAME=workflow_call` (on a branch push with a tagged HEAD the packager prints "Found future tag" and builds nothing), writes `release.json` (WowUp matches the flavor, `forever` for 16xxx; without it WowUp ignores a Forever release unless the zip ends in `-forever.zip`), attaches both with softprops/action-gh-release. |
| `.github/workflows/pr-title.yml` | PR titles must be Conventional Commits. |

## Architecture (Erik's call, staff-engineer view: isolation, long-term maintenance)

- Group by **feature**, not by type. Each `Modules/<Name>/` owns its data file(s) and its logic; deleting the folder removes the feature.
- **Core** stays tiny: registry + `/lazy` dispatch, no WoW knowledge.
- **Lib** holds shared, stateless helpers. Dependencies point Modules → Lib → Core only.
- Module data lives in its own namespace table (`ns.Keybinds`, `ns.ActionBars`), not loose on `ns`.
- Contract: `{ name, order, description, apply, export?, onLogin? }`; each gets a `report` and tells it how it went (no direct `Print` in modules). A Lua error is caught and reported as a failure.
- Anything two modules need goes into `Lib/` (e.g. first-known-spell lookup, slot placement, player class/race, CVars). Modules don't call WoW APIs for these directly.

## Adding a part of the UI

Create `Modules/<Name>/` with a data file and a logic file calling `ns.RegisterModule`, list them in the `.toc` before `Core\Commands.lua`.

## Design rules

- Keys bind to action **slots**, never to spells; each slot has the same role on every class (see README table). Keep that contract.
- A plan entry is a spell name, a list of fallbacks, or `{ normal, stealth }` (stealth-conditional macro, since Forever/Classic has no separate Prowl bar — Erik saw no switch); first known spell wins. Always highest rank (Erik confirmed).
- **Strict keyboard layout** (Erik's call: "layout should be strict, it eases the mind"; replaced the four one-row layer bars): every button sits at its key's spot. One small keyboard per layer, side by side, Shift | plain | Ctrl (Erik: plain in the middle, Shift left, Ctrl right; the main bar is the Edit Mode anchor, bars 2/3 hang off it); rows = keyboard rows (number, top, home, bottom), columns = keyboard columns (straight on Moonlander/Voyager); E S D F and keys without a button are empty, hidden spots, never filled with something else. Bars (each 6 wide, the empty 6th column is the gap between layers): plain number row = bar 4 (slots 25+: 1 2 3 forms/stances/auras/aspects/totems/pets, 4 5 Erik's potions); plain top + home = main bar, 2 rows (Q opener, W builder, R second, T finisher, A interrupt/stealth, G execute/taunt; form bars 73/85/97); plain bottom = bar 7 (`MultiBar6`, slots 157+: Z pull, X cooldown, C mobility, V B racials); Shift top + home = bar 2 (slots 61+: Q emergency, W heal/defend 1, R heal/defend 2, T CC, G dispel); Shift bottom = bar 6 (`MultiBar5`, Erik's combat items); Ctrl top + home = bar 3 (slots 49+: Q mount/travel, W buff 1, R buff 2, T food/conjure, G Hearthstone); Ctrl bottom = bar 5 (`MultiBarLeft`, Erik's everyday items). Erik's rule: the keyboard layout is fixed; fill it with the most cognitive setup and write files by key. Keep every key's job identical across classes and forms. Extra binds: Ctrl+A interact, Ctrl+B bags, Shift+B character, Ctrl+1–5 pet bar (pet bar not yet moved onto the Ctrl number row). Bar 8 hidden.
- Forms stay on our number row (1 2 3), not the native stance bar (which is hidden via a state driver, re-applied on login): stance-bar order follows learn order and classes without stances would get dead keys.
- Never act in combat (`InCombatLockdown` guard). No gameplay automation.
- Erik wants one canonical copy of files; don't leave duplicate/backup files around.
- Erik prefers short answers without recaps.
- Native first: Erik wants as few addons as possible and Blizzard features where they exist (VuhDo -> native raid frames + click casting, Bagnon -> combined bags). Current addons: Questie, GatherMate2, an all-in-one addon, a rested XP addon, Bagnon.
- Prefer one small file per variant (class, race, ...) over one big table, so each can be reviewed alone.
- Every spell name in a class or click-casting file must exist in `Spells/<Class>.lua` and not be passive (`tools/check.py`, CI). Bear keys mirror the warrior's Defensive Stance (Q Maul, W Lacerate, R Swipe, T Primal Bite); Z is Faerie Fire in every druid form (Erik tested: it works in Cat/Bear and lowers armor). Resurrects are click casts: Shift+Middle out of combat, Ctrl+Middle combat res (druid Rebirth).

## Forever data (learned building gen_spells.py, build 1.60.1.71139)

- Forever's client is Mainline-based (game type "camelot" in the UI source; Gethe/wow-ui-source branch `forever` has the exact UI for each build). Settings and bindings can be looked up there (e.g. class-coloured nameplates are `nameplateShowClassColor` / `nameplateShowFriendlyClassColor`; `ShowClassColorInNameplate` doesn't exist).
- `SkillLineAbility.AcquireMethod` 3 = never learned through the skill line (Tiger's Fury, Season of Discovery runes). Class spec lines are `SkillLine` category 7 with flag 0x400; their rows with ClassMask 0 are talent-granted spells. Hidden spells (`SpellMisc.Attributes_0` & 0x80) never show in the spellbook; passive is & 0x40.
- The client's Classic `Talent`/`TalentTab` tables are stale (still list Faerie Fire (Feral)); Forever's talent trees live in the trait tables (`TraitDefinition` -> `TraitNodeEntry` -> `TraitNodeXTraitNodeEntry` -> `TraitNode` -> `SkillLineXTraitTree`), which `gen_spells.py` reads for `talent = true`. One tree per class, all three specs in it, tied to one of the class's skill lines (e.g. 574 Balance -> tree 1089). Trees without a skill line (1058, 1066, 1081, 1083, 1187-1189) are skipped. Forever-only talents such as Shifting Power (replaced Tiger's Fury) are only there; many trainer spells also sit in a tree (Lacerate, Primal Bite, Feral Charge, Wild Growth: the talent unlocks them, the trainer sells ranks). Most passive talents are hidden spells and left out.
- Forms: `SpellShapeshift` (ShapeshiftMask = forms a spell can be cast in, ShapeshiftExclude = forms it can't) + `SpellShapeshiftForm` (Flags 0x1 = a stance, not a real shapeshift). A real shapeshift (Cat, Bear) also blocks spells with `Attributes_0` 0x10000; a spell that names forms works in no form only with `Attributes_2` 0x80000. `gen_spells.py` turns that into `notIn` for each class's fighting forms; `check.py` fails a Fight bar spell that can't be cast in its bar's form (Faerie Fire is allowed in Cat/Bear/Moonkin, so it confirms Erik's test). Druid caster spells on the shared Shift/Ctrl bars don't work in Cat/Bear; whether Forever drops the form for you is still to verify in game.
- Class mounts: paladin Warhorse/Charger are class-masked in the `Mounts` line; warlock Felsteed/Dreadsteed have no class mask there (mount journal), so they aren't in the warlock's data.
- Renames: Curse of Agony -> Bane of Agony (also Bane of Doom, Bane of Havoc). Gone: Tiger's Fury, Faerie Fire (Feral), Steady Shot, Icy Veins, Remove Curse (mage), Crusader Strike and Avenging Wrath as trainer spells, Cloak of Shadows, Elemental Mastery, Shamanistic Rage, Water Shield, Intervene. Omen of Clarity is passive. Priest racials (Starshards, Feedback, ...) stay race-only via `RaceMasks`; Devouring Plague and Fear Ward are for every priest.

## Status

- v1.1.0 (feature-based restructure, racials) merged via PR #1. v1.2.0 Settings + EditMode on branch `editmode-settings` (PR #2); RaidFrames in PR #4; portable keyboard docs (two layers, no Alt) in PR #5, which includes #4. CI Node 24 fix merged (#3). Untested in game. Lua syntax is now checked in CI (`luac5.1 -p`, via `tools/check.py`).
- Pushing tags from the Claude session was blocked (HTTP 403). Releases are now automated (release-please): Erik only merges the release PR. Versions before automation: tags v1.0.0–v1.1.3.
- **Merge PRs with Squash** so each PR is one commit whose title (checked by `pr-title.yml`) becomes the changelog line. Never put `BEGIN_COMMIT_OVERRIDE` in a PR that will be merged with a merge commit: release-please applies it to every commit of that PR (v1.2.0's changelog listed #17's entries four times; fixed by hand).
- **Commits and PR titles: Conventional Commits** (`feat:`, `fix:`, `docs:`, `refactor:`, `ci:`, `chore:`; scope optional, e.g. `feat(bars):`). They decide the version and the changelog; don't edit CHANGELOG.md by hand.

## Open work / ideas

- **Spell data from Forever's client: done** (`tools/gen_spells.py`, `Spells/`, CI check, all 9 class files, click casting and play guides rebuilt; Rogue and Warlock guides added). Follow-ups: mount keys from the mount journal; new spells not on keys yet because their job needs an in-game look (e.g. Wild Growth, Swiftmend, Frenzied Regeneration, Challenging Roar for druid; Penance, Prayer of Mending; Riptide, Call of the Elements; Ice Lance, Frostfire Bolt, Arcane Blast; Mutilate, Shank, Death Mark; Black Arrow, Sniper Shot; Hammer of the Righteous, Holy Wrath); racial names could be checked the same way (racial skill lines, e.g. 124 Tauren Racial, 2980 Skyborne Racial). A `Spell` table export (descriptions) would help place unknown spells.
- After that: `docs/GEAR.md` (slots, armor, weapons per class); optional TBC Anniversary support (interface 20505, Edit Mode since 2.5.6, needs its own class data folder).
- Fix spell names and slot numbers after first in-game test.
- Verify in game: `C_EditMode` and `C_ClickBindings` exist in Forever; `combinedBags` CVar; preset offset in `SetActiveLayout`; Action Targeting CVar name.
- `Modules/EditMode/Layout.lua` holds Erik's layout, adjusted by decoding the string (format: `5 0 <n>` then 10-token records `system index isDefault point relPoint relTo x y -1 settings`; settings are char pairs, value = byte - 35; action bar settings 0 orientation, 1 rows, 2 icons, 3 size, 4 padding, 5 visible (3 = hidden), 9 always show buttons). Bars stacked by anchors (BOTTOM to TOP). Not yet verified in game.
- Further modules: macros, chat windows. Check whether Bagnon and the rested XP addon can go native too.
- Optional in-game editor for class plans (SavedVariables per class).
