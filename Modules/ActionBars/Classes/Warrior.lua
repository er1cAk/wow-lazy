-- Modules/ActionBars/Classes/Warrior.lua: warrior action bars. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   Q opener   W builder   R second attack   T finisher
--           A interrupt / stealth   G execute / taunt
--           Z pull     X cooldown  C mobility
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G dispel
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure   G Hearthstone (automatic)
--   Modes   1 2 3 forms / stances / auras / aspects / totems / pets   (V B racials: see Races/)
-- A spell is a name, { "First choice", "Fallback" }, or { normal = "Claw", stealth = "Ravage" }
-- (a different spell while stealthed). Leave a key out to keep its button empty.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.WARRIOR = {
  -- Fight, Battle Stance
  [S.FORM1] = {
    Q = "Overpower",  W = "Heroic Strike",  R = "Rend",  T = { "Mortal Strike", "Bloodthirst", "Shield Slam" },
    A = "Shield Bash",  G = "Execute",
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = "Bloodrage",  C = "Charge",
  },
  -- Defensive C stays empty: Charge is Battle Stance only, Intercept Berserker only, and Forever has no Intervene.
  -- Fight, Defensive Stance (tank)
  [S.FORM2] = {
    Q = "Heroic Strike",  W = "Sunder Armor",  R = "Revenge",  T = { "Shield Slam", "Bloodthirst", "Mortal Strike" },
    A = "Shield Bash",  G = "Taunt",
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = "Bloodrage",
  },
  -- Fight, Berserker Stance
  [S.FORM3] = {
    Q = "Cleave",  W = "Heroic Strike",  R = "Whirlwind",  T = { "Bloodthirst", "Mortal Strike" },
    A = "Pummel",  G = "Execute",
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = { "Recklessness", "Bloodrage" },  C = "Intercept",
  },
  -- Shift: defend, control
  [S.SHIFT] = {
    Q = { "Last Stand", "Victory Rush" },  W = "Shield Block",  R = "Shield Wall",  T = { "Intimidating Shout", "Hamstring" },  G = "Berserker Rage",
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
