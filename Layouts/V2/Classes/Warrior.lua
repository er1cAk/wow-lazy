-- Layouts/V2/Classes/Warrior.lua: warrior action bars, layout v2. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   1 pull   2 cooldown   3 mobility   (4 racial: see Races/)   5 one more fight spell
--           Q opener   W builder   R second attack   T finisher   A interrupt / stealth   G execute / taunt
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G cleanse   A second cleanse
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure
--   Clicks  [S.CLICKS] = { ... }: what you set once between fights (auras, aspects, armors, pets), in
--           order on a bar without keys.
-- The keyboard is for fighting: forms and stances are clicks on the game's stance bar. The bottom row
-- (Z X C V B) is the game's own (sit, character, bags...).
-- A key holds a spell, { "First choice", "Fallback" }, or a smart entry (see Modules/ActionBars/Macros.lua):
--   { lines = { "Execute", "Victory Rush" } }    one press tries each line in turn
--   { clauses = { "[stance:3] Pummel", "Berserker Stance" } }   one /cast with conditions
-- Stances: [stance:1] Battle, [stance:2] Defensive, [stance:3] Berserker. No stance keys: click the stance
-- bar to switch on purpose. In a fight a key whose spell needs another stance switches you there first;
-- press it again to cast. Leave a key out to keep it empty.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local L = ns.Layouts.v2
local S = L.SLOT

-- A interrupts in every stance: Shield Bash with a shield in Battle or Defensive, Pummel in Berserker;
-- without a shield it switches you to Berserker first (press A again: Pummel).
-- G: Execute, or Victory Rush when Execute can't be used (target above 20%, after a kill).
-- 3: Charge (Battle) / Intercept (Berserker) with Bloodrage in the same press once you're in combat;
-- in Defensive it switches you to Battle first (press 3 again: Charge).
-- Shift W / R (Shield Block, Shield Wall, with a shield) switch you to Defensive first; Shift G (Berserker
-- Rage, breaks fear) to Berserker.
L.CLASSES.WARRIOR = {
  -- Fight, Battle Stance
  [S.FORM1] = {
    Q = "Overpower",  W = "Heroic Strike",  R = "Rend",  T = { "Mortal Strike", "Bloodthirst", "Shield Slam" },
    A = { clauses = { "[equipped:Shields,nostance:3] Shield Bash", "[stance:3] Pummel", "Berserker Stance" } },
    G = { lines = { "Execute", "Victory Rush" } },
    ["1"] = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  ["2"] = { "Sweeping Strikes", "Death Wish", "Bloodrage" },
    ["3"] = { lines = { "Charge", "[combat] Bloodrage" } },
  },
  -- Fight, Defensive Stance (tank)
  [S.FORM2] = {
    Q = "Heroic Strike",  W = "Sunder Armor",  R = "Revenge",  T = { "Shield Slam", "Bloodthirst", "Mortal Strike" },
    A = { clauses = { "[equipped:Shields,nostance:3] Shield Bash", "[stance:3] Pummel", "Berserker Stance" } },
    G = "Taunt",
    ["1"] = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  ["2"] = "Bloodrage",  ["3"] = "Battle Stance",
  },
  -- Fight, Berserker Stance
  [S.FORM3] = {
    Q = "Cleave",  W = "Heroic Strike",  R = "Whirlwind",  T = { "Bloodthirst", "Mortal Strike" },
    A = { clauses = { "[equipped:Shields,nostance:3] Shield Bash", "[stance:3] Pummel", "Berserker Stance" } },
    G = { lines = { "Execute", "Victory Rush" } },
    ["1"] = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  ["2"] = { "Recklessness", "Death Wish", "Bloodrage" },
    ["3"] = { lines = { "[combat] Bloodrage", "Intercept" } },
  },
  -- Shift T in Defensive: Challenging Shout (taunt all), like the Bear's Challenging Roar.
  -- Shift: defend, control
  [S.SHIFT] = {
    Q = { "Last Stand", "Victory Rush" },
    W = { clauses = { "[equipped:Shields,stance:2] Shield Block", "[equipped:Shields] Defensive Stance" } },
    R = { clauses = { "[equipped:Shields,stance:2] Shield Wall", "[equipped:Shields] Defensive Stance" } },
    T = { "Intimidating Shout", "Hamstring" },
    G = { clauses = { "[stance:3] Berserker Rage", "Berserker Stance" } },
    [S.FORM2] = { T = "Challenging Shout" },  -- Defensive
  },
  -- Ctrl: shouts, utility
  [S.CTRL] = {
    W = "Battle Shout",  R = "Demoralizing Shout",  T = "Thunder Clap",
  },
}
