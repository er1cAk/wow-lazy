-- Layouts/V2/Classes/Shaman.lua: shaman action bars, layout v2. Edit this.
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

L.CLASSES.SHAMAN = {
  -- Fight
  [S.MAIN] = {
    Q = "Stormstrike",  W = "Lightning Bolt",  R = "Flame Shock",  T = "Chain Lightning",
    A = "Earth Shock",  G = "Frost Shock",
    ["1"] = "Purge",  ["2"] = { "Nature's Swiftness", "Mana Tide Totem" },  ["3"] = "Ghost Wolf",  ["5"] = "Searing Totem",
  },
  -- Shift: heal, control
  [S.SHIFT] = {
    Q = "Healing Wave",  W = { "Lesser Healing Wave", "Healing Wave" },  R = "Chain Heal",  T = "Earthbind Totem",  G = "Cure Poison",  A = "Cure Disease",
  },
  -- Ctrl: shields, weapon, utility
  [S.CTRL] = {
    W = { "Water Shield", "Lightning Shield" },  R = { "Windfury Weapon", "Flametongue Weapon", "Rockbiter Weapon" },  T = "Water Walking",
  },
  -- Clicks: the totems you drop before a pull (Searing Totem, for the fight, is on 5).
  [S.CLICKS] = { { "Strength of Earth Totem", "Stoneskin Totem" }, { "Mana Spring Totem", "Healing Stream Totem" } },
}
