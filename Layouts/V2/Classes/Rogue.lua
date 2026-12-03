-- Layouts/V2/Classes/Rogue.lua: rogue action bars, layout v2. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   1 pull   2 cooldown   3 mobility   (4 racial: see Races/)   5 one more fight spell
--           Q opener   W builder   R second attack   T finisher   A interrupt / stealth   G execute / taunt
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G cleanse   A second cleanse
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure
--   Clicks  [S.CLICKS] = { ... }: what you set once between fights (auras, aspects, armors, pets), in
--           order on a bar without keys.
-- The keyboard is for fighting: forms and stances are clicks on the game's stance bar. The bottom row
-- (Z X C V B) is the game's own (sit, character, bags...).
-- A spell is a name, { "First choice", "Fallback" }, or { normal = "Claw", stealth = "Ravage" }
-- (a different spell while stealthed). Leave a key out to keep its button empty.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local L = ns.Layouts.v2
local S = L.SLOT

L.CLASSES.ROGUE = {
  -- Fight
  [S.MAIN] = {
    Q = "Backstab",  W = "Sinister Strike",  R = "Slice and Dice",  T = "Eviscerate",
    A = "Kick",  G = "Rupture",
    ["1"] = { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" },  ["2"] = { "Adrenaline Rush", "Blade Flurry", "Cold Blood" },  ["3"] = "Sprint",  ["5"] = "Gouge",
  },
  -- Fight, stealthed (openers)
  [S.FORM1] = {
    Q = "Ambush",  W = "Cheap Shot",  R = "Garrote",  T = "Sap",
    A = "Stealth",  G = "Pick Pocket",
    ["1"] = "Distract",  ["2"] = { "Cold Blood", "Adrenaline Rush" },  ["3"] = "Sprint",  ["5"] = "Gouge",
  },
  -- Shift: defend, control (G empty: no Cloak of Shadows in Forever, rogues have no dispel)
  [S.SHIFT] = {
    Q = "Vanish",  W = "Evasion",  R = "Feint",  T = "Kidney Shot",  A = "Blind",
  },
}
