-- Layouts/V1/Classes/Warrior.lua: warrior action bars, layout v1 (frozen as released in 1.6; new work goes into v2).
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   Q opener   W builder   R second attack   T finisher
--           A interrupt / stealth   G execute / taunt
--           Z pull     X cooldown  C mobility
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G dispel
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure   G Hearthstone (automatic)
--   Modes   1 2 3 forms / stances / auras / aspects / totems / pets   (V B racials: see Races/)
-- A key holds a spell, { "First choice", "Fallback" }, or a smart entry (see Modules/ActionBars/Macros.lua):
--   { lines = { "Execute", "Victory Rush" } }    one press tries each line in turn
--   { clauses = { "[stance:3] Pummel", "Berserker Stance" } }   one /cast with conditions
-- Stances: [stance:1] Battle, [stance:2] Defensive, [stance:3] Berserker. Stance dance: a key whose spell
-- needs another stance switches you there first; press it again to cast. Leave a key out to keep it empty.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local L = ns.Layouts.v1
local S = L.SLOT

-- A interrupts in every stance: Shield Bash with a shield in Battle or Defensive, Pummel in Berserker;
-- without a shield it switches you to Berserker first (press A again: Pummel).
-- G: Execute, or Victory Rush when Execute can't be used (target above 20%, after a kill).
-- C: Charge (Battle) / Intercept (Berserker) with Bloodrage in the same press once you're in combat;
-- in Defensive it switches you to Battle first (press C again: Charge).
L.CLASSES.WARRIOR = {
  -- Fight, Battle Stance
  [S.FORM1] = {
    Q = "Overpower",  W = "Heroic Strike",  R = "Rend",  T = { "Mortal Strike", "Bloodthirst", "Shield Slam" },
    A = { clauses = { "[equipped:Shields,nostance:3] Shield Bash", "[stance:3] Pummel", "Berserker Stance" } },
    G = { lines = { "Execute", "Victory Rush" } },
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = { "Sweeping Strikes", "Death Wish", "Bloodrage" },
    C = { lines = { "Charge", "[combat] Bloodrage" } },
  },
  -- Fight, Defensive Stance (tank)
  [S.FORM2] = {
    Q = "Heroic Strike",  W = "Sunder Armor",  R = "Revenge",  T = { "Shield Slam", "Bloodthirst", "Mortal Strike" },
    A = { clauses = { "[equipped:Shields,nostance:3] Shield Bash", "[stance:3] Pummel", "Berserker Stance" } },
    G = "Taunt",
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = "Bloodrage",  C = "Battle Stance",
  },
  -- Fight, Berserker Stance
  [S.FORM3] = {
    Q = "Cleave",  W = "Heroic Strike",  R = "Whirlwind",  T = { "Bloodthirst", "Mortal Strike" },
    A = { clauses = { "[equipped:Shields,nostance:3] Shield Bash", "[stance:3] Pummel", "Berserker Stance" } },
    G = { lines = { "Execute", "Victory Rush" } },
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = { "Recklessness", "Death Wish", "Bloodrage" },
    C = { lines = { "[combat] Bloodrage", "Intercept" } },
  },
  -- Shift T in Defensive: Challenging Shout (taunt all), like the Bear's Challenging Roar.
  -- Shift: defend, control
  [S.SHIFT] = {
    Q = { "Last Stand", "Victory Rush" },  W = "Shield Block",  R = "Shield Wall",  T = { "Intimidating Shout", "Hamstring" },  G = "Berserker Rage",
    [S.FORM2] = { T = "Challenging Shout" },  -- Defensive
  },
  -- Ctrl: shouts, utility
  [S.CTRL] = {
    W = "Battle Shout",  R = "Demoralizing Shout",  T = "Thunder Clap",
  },
  -- Modes: stances
  [S.MODES] = {
    ["1"] = "Battle Stance",  ["2"] = "Defensive Stance",  ["3"] = "Berserker Stance",
  },
}
