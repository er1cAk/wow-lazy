-- Layouts/V2/Classes/Paladin.lua: paladin action bars, layout v2. Edit this.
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

L.CLASSES.PALADIN = {
  -- Fight
  [S.MAIN] = {
    Q = { "Seal of Command", "Seal of the Crusader" },  W = { "Holy Strike", "Judgement" },  R = "Seal of Righteousness",  T = { "Holy Shock", "Consecration" },
    A = "Hammer of Justice",  G = "Hammer of Wrath",
    ["1"] = { "Exorcism", "Judgement" },  ["2"] = "Consecration",  ["3"] = { "Divine Shield", "Divine Protection" },
  },
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = "Lay on Hands",  W = "Flash of Light",  R = "Holy Light",  T = { "Repentance", "Turn Undead" },  G = { "Cleanse", "Purify" },
  },
  -- Ctrl: blessings, mount
  [S.CTRL] = {
    Q = { "Summon Charger", "Summon Warhorse" },  W = { "Blessing of Kings", "Blessing of Might" },  R = "Blessing of Wisdom",  T = "Blessing of Protection",
  },
  -- Clicks: auras, set once.
  [S.CLICKS] = { "Devotion Aura", "Retribution Aura", "Concentration Aura" },
}
