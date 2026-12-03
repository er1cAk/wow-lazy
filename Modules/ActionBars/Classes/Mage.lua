-- Modules/ActionBars/Classes/Mage.lua: mage action bars. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   Q opener   W builder   R second attack   T finisher
--           A interrupt / stealth   G execute / taunt
--           Z pull     X cooldown  C mobility
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G dispel
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure
--   Modes   1 2 3 auras / aspects / totems / pets   (V B racials: see Races/)
-- The keyboard is for fighting. Switching form or stance on purpose is a click on the game's stance bar;
-- a form key here only takes you back into a form from caster form ([noform]), never out of one.
-- A spell is a name, { "First choice", "Fallback" }, or { normal = "Claw", stealth = "Ravage" }
-- (a different spell while stealthed). Leave a key out to keep its button empty.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.MAGE = {
  -- Fight
  [S.MAIN] = {
    Q = "Fire Blast",  W = "Frostbolt",  R = "Fireball",  T = { "Pyroblast", "Arcane Missiles" },
    A = "Counterspell",  G = "Cone of Cold",
    Z = "Shoot",  X = { "Arcane Power", "Combustion", "Presence of Mind" },  C = "Blink",
  },
  -- Shift: defend, control
  [S.SHIFT] = {
    Q = { "Ice Block", "Evocation" },  W = { "Ice Barrier", "Mana Shield" },  R = "Frost Nova",  T = "Polymorph",  G = "Remove Lesser Curse",
  },
  -- Ctrl: buffs, conjure
  [S.CTRL] = {
    W = "Arcane Intellect",  R = { "Amplify Magic", "Dampen Magic" },  T = "Conjure Water",
  },
  -- Modes: armor, conjure
  [S.MODES] = {
    ["1"] = { "Ice Armor", "Frost Armor" },  ["2"] = "Mage Armor",  ["3"] = "Conjure Food",
  },
}
