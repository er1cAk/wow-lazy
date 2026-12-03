-- Layouts/V1/Classes/Rogue.lua: rogue action bars, layout v1 (frozen as released in 1.6; new work goes into v2).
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
local L = ns.Layouts.v1
local S = L.SLOT

L.CLASSES.ROGUE = {
  -- Fight
  [S.MAIN] = {
    Q = "Backstab",  W = "Sinister Strike",  R = "Slice and Dice",  T = "Eviscerate",
    A = "Kick",  G = "Rupture",
    Z = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  X = { "Adrenaline Rush", "Blade Flurry", "Cold Blood" },  C = "Sprint",
  },
  -- Fight, stealthed (openers)
  [S.FORM1] = {
    Q = "Ambush",  W = "Cheap Shot",  R = "Garrote",  T = "Sap",
    A = "Stealth",  G = "Pick Pocket",
    Z = "Distract",  X = { "Cold Blood", "Adrenaline Rush" },  C = "Sprint",
  },
  -- Shift: defend, control (G empty: no Cloak of Shadows in Forever, rogues have no dispel)
  [S.SHIFT] = {
    Q = "Vanish",  W = "Evasion",  R = "Feint",  T = { "Kidney Shot", "Gouge" },
  },
  -- Modes: stealth and stuns
  [S.MODES] = {
    ["1"] = "Stealth",  ["2"] = "Blind",  ["3"] = "Gouge",
  },
}
