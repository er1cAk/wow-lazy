-- Layouts/V2/Classes/Warlock.lua: warlock action bars, layout v2. Edit this.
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

L.CLASSES.WARLOCK = {
  BURST = false, -- 2 is Life Tap, pressed all the time: the race's burst racial goes on 5 instead
  -- Fight
  [S.MAIN] = {
    Q = "Immolate",  W = "Shadow Bolt",  R = "Corruption",  T = "Bane of Agony",
    A = "Drain Life",  G = "Drain Soul",
    ["1"] = "Shoot",  ["2"] = "Life Tap",  ["3"] = "Howl of Terror",
  },
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = "Death Coil",  W = "Health Funnel",  R = "Shadow Ward",  T = "Fear",  G = "Banish",
  },
  -- Ctrl: buffs, healthstone (Q empty: Felsteed and Dreadsteed are mount-journal mounts in Forever, not spells)
  [S.CTRL] = {
    W = { "Demon Armor", "Demon Skin" },  R = "Unending Breath",  T = "Create Healthstone",
  },
  -- Clicks: demons, summoned between fights.
  [S.CLICKS] = { "Summon Imp", "Summon Voidwalker", { "Summon Felhunter", "Summon Succubus", "Summon Incubus" } },
}
