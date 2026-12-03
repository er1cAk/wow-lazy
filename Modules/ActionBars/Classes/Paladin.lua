-- Modules/ActionBars/Classes/Paladin.lua: paladin action bars. Edit this.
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

ns.ActionBars.CLASSES.PALADIN = {
  -- Fight
  [S.MAIN] = {
    Q = { "Seal of Command", "Seal of the Crusader" },  W = { "Holy Strike", "Judgement" },  R = "Seal of Righteousness",  T = { "Holy Shock", "Consecration" },
    A = "Hammer of Justice",  G = "Hammer of Wrath",
    Z = { "Exorcism", "Judgement" },  X = "Consecration",  C = { "Divine Shield", "Divine Protection" },
  },
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = "Lay on Hands",  W = "Flash of Light",  R = "Holy Light",  T = { "Repentance", "Turn Undead" },  G = { "Cleanse", "Purify" },
  },
  -- Ctrl: blessings, mount
  [S.CTRL] = {
    Q = { "Summon Charger", "Summon Warhorse" },  W = { "Blessing of Kings", "Blessing of Might" },  R = "Blessing of Wisdom",  T = "Blessing of Protection",
  },
  -- Modes: auras
  [S.MODES] = {
    ["1"] = "Devotion Aura",  ["2"] = "Retribution Aura",  ["3"] = "Concentration Aura",
  },
}
