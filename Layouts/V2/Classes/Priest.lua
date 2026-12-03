-- Layouts/V2/Classes/Priest.lua: priest action bars, layout v2. Edit this.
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

L.CLASSES.PRIEST = {
  -- Fight
  [S.MAIN] = {
    Q = "Mind Blast",  W = { "Mind Flay", "Smite" },  R = "Shadow Word: Pain",  T = { "Devouring Plague", "Holy Fire" },
    A = "Silence",  G = "Shadow Word: Death",
    ["1"] = "Shoot",  ["2"] = { "Power Infusion", "Inner Focus" },  ["3"] = "Fade",  ["5"] = "Power Word: Shield",
  },
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = { "Greater Heal", "Heal", "Lesser Heal" },  W = { "Flash Heal", "Lesser Heal" },  R = "Renew",  T = "Psychic Scream",  G = "Dispel Magic",  A = { "Abolish Disease", "Cure Disease" },
  },
  -- Ctrl: buffs
  [S.CTRL] = {
    W = "Power Word: Fortitude",  R = { "Divine Spirit", "Shadow Protection" },  T = "Inner Fire",
  },
  -- Clicks: Shadowform, set once.
  [S.CLICKS] = { "Shadowform" },
}
