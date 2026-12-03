-- Modules/ActionBars/Classes/Shaman.lua: shaman action bars. Edit this.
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

ns.ActionBars.CLASSES.SHAMAN = {
  -- Fight
  [S.MAIN] = {
    Q = "Stormstrike",  W = "Lightning Bolt",  R = "Flame Shock",  T = "Chain Lightning",
    A = "Earth Shock",  G = "Frost Shock",
    Z = "Purge",  X = { "Nature's Swiftness", "Mana Tide Totem" },  C = "Ghost Wolf",
  },
  -- Shift: heal, control
  [S.SHIFT] = {
    Q = "Healing Wave",  W = { "Lesser Healing Wave", "Healing Wave" },  R = "Chain Heal",  T = "Earthbind Totem",  G = { "Cure Poison", "Cure Disease" },
  },
  -- Ctrl: shields, weapon, utility
  [S.CTRL] = {
    W = { "Water Shield", "Lightning Shield" },  R = { "Windfury Weapon", "Flametongue Weapon", "Rockbiter Weapon" },  T = "Water Walking",
  },
  -- Modes: totems
  [S.MODES] = {
    ["1"] = "Searing Totem",  ["2"] = { "Strength of Earth Totem", "Stoneskin Totem" },  ["3"] = { "Mana Spring Totem", "Healing Stream Totem" },
  },
}
