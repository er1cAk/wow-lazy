-- Layouts/V2/Classes/Mage.lua: mage action bars, layout v2. Edit this.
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

L.CLASSES.MAGE = {
  -- Fight
  [S.MAIN] = {
    Q = "Fire Blast",  W = "Frostbolt",  R = "Fireball",  T = { "Pyroblast", "Arcane Missiles" },
    A = "Counterspell",  G = "Cone of Cold",
    ["1"] = "Shoot",  ["2"] = { "Arcane Power", "Combustion", "Presence of Mind" },  ["3"] = "Blink",
  },
  -- Shift: defend, control
  [S.SHIFT] = {
    Q = { "Ice Block", "Evocation" },  W = { "Ice Barrier", "Mana Shield" },  R = "Frost Nova",  T = "Polymorph",  G = "Remove Lesser Curse",
  },
  -- Ctrl: buffs, conjure
  [S.CTRL] = {
    W = "Arcane Intellect",  R = { "Amplify Magic", "Dampen Magic" },  T = "Conjure Water",
  },
  -- Clicks: armors and food you make between fights.
  [S.CLICKS] = { { "Ice Armor", "Frost Armor" }, "Mage Armor", "Conjure Food" },
}
