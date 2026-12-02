# WoW Forever client tables

The game client's own database tables (DB2), exported as CSV from [wago.tools](https://wago.tools), one folder per build. They are Lazy's **only source** for spells: names, ranks, levels, talents, racials and the forms a spell can be cast in. Forever differs from Classic, so Classic guides, Classic or retail Wowhead and pre-launch lists are not used. What Erik sees in game overrides the tables.

Stored here so every session can read them without internet. Not packaged (`.pkgmeta`).

Build: **1.60.1.71139** (`BUILD` in `tools/gen_spells.py`). File names are wago.tools' own: `<Table>.<build>.csv`.

## Tables

| Table | What it holds | Key columns |
|---|---|---|
| `SpellName` | every spell's name | `ID` = spell ID, `Name_lang` |
| `SpellMisc` | flags and basics | `SpellID`, `DifficultyID` (use 0), `Attributes_0` (0x40 passive, 0x80 hidden, 0x10000 not in a real shapeshift), `Attributes_2` (0x80000 also castable without its form), `SchoolMask` |
| `SpellLevels` | level learned | `SpellID`, `DifficultyID` (use 0), `SpellLevel`, `BaseLevel`, `MaxLevel` (scales up to) |
| `SkillLineAbility` | which skill line teaches a spell, to whom | `Spell`, `SkillLine`, `ClassMask` (Warrior 1, Paladin 2, Hunter 4, Rogue 8, Priest 16, Shaman 64, Mage 128, Warlock 256, Druid 1024), `RaceMasks_0/1`, `AcquireMethod` (2 automatic, 3 never learned), `SupercedesSpell` (previous rank) |
| `SkillLine` | skill lines (class specs, racials, weapons) | `ID`, `DisplayName_lang`, `CategoryID` (7 class, 6 weapon, 9 secondary), `Flags` (0x400 spec line) |
| `SpellShapeshift` | forms a spell needs or can't be used in | `SpellID`, `ShapeshiftMask_0/1`, `ShapeshiftExclude_0/1` (bit = form ID − 1) |
| `SpellShapeshiftForm` | forms and stances | `ID`, `Name_lang`, `Flags` (0x1 stance, not a shapeshift), `BonusActionBar` |
| `TraitDefinition` | talent → spell | `ID`, `SpellID` |
| `TraitNodeEntry` | talent entry → definition | `ID`, `TraitDefinitionID` |
| `TraitNodeXTraitNodeEntry` | node ↔ entry | `TraitNodeID`, `TraitNodeEntryID` |
| `TraitNode` | node → tree | `ID`, `TraitTreeID` |
| `SkillLineXTraitTree` | tree → class skill line | `TraitTreeID`, `SkillLineID` |

Forever's talents are the trait tables (TraitDefinition → TraitNodeEntry → TraitNodeXTraitNodeEntry → TraitNode → SkillLineXTraitTree), one tree per class. The client's Classic `Talent` and `TalentTab` tables are stale (they still list Faerie Fire (Feral)), so they aren't stored.

## Looking things up

```
python3 tools/db.py spell "Barkskin"          # IDs, level, skill line, class, talent, forms, in Lazy's data?
python3 tools/db.py spell "Elune" --like      # names containing the text
python3 tools/db.py spell 22812               # one spell ID
python3 tools/db.py rows SkillLine ID=574     # raw rows, non-zero columns only
python3 tools/db.py tables                    # what's stored
```

`spell` lists only IDs a player can learn (a skill line or talent teaches them); `--all` adds NPC, effect and hidden spells. Plain `grep` works too: `grep -i ',"\?Barkskin"\?$' SpellName.*.csv`.

## Adding a table

The Claude sandbox can't reach wago.tools (the proxy answers 403), so:

1. Erik downloads `https://wago.tools/db2/<Table>/csv?build=1.60.1.71139&useHotfixes` (same build as the rest) and attaches it.
2. Save it here as `<Table>.1.60.1.71139.csv` and add a row to the table above.

Wanted next: `Spell` (descriptions, to place new spells), `SpellCooldowns` and `SpellCategories` (global cooldown, shared cooldowns, e.g. whether a racial fires with X), `ChrRaces` (race masks to race names).

## New build

1. Make `data/forever/<new build>/` with every table above, from the new build.
2. Set `BUILD` in `tools/gen_spells.py`, run `python3 tools/gen_spells.py`, then `python3 tools/check.py` (lists every key whose spell changed).
3. Delete the old build's folder: one copy of the data (git history keeps the old one).
