-- Modules/ActionBars/Classes/Warlock.lua: warlock action bars. Edit this.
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

ns.ActionBars.CLASSES.WARLOCK = {
  BURST = false, -- X is Life Tap, pressed all the time: the race's burst racial goes on B instead
  -- Fight
  [S.MAIN] = {
    Q = "Immolate",  W = "Shadow Bolt",  R = "Corruption",  T = "Bane of Agony",
    A = "Drain Life",  G = "Drain Soul",
    Z = "Shoot",  X = "Life Tap",  C = "Howl of Terror",
  },
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = "Death Coil",  W = "Health Funnel",  R = "Shadow Ward",  T = "Fear",  G = "Banish",
  },
  -- Ctrl: buffs, healthstone (Q empty: Felsteed and Dreadsteed are mount-journal mounts in Forever, not spells)
  [S.CTRL] = {
    W = { "Demon Armor", "Demon Skin" },  R = "Unending Breath",  T = "Create Healthstone",
  },
  -- Modes: demons
  [S.MODES] = {
    ["1"] = "Summon Imp",  ["2"] = "Summon Voidwalker",  ["3"] = { "Summon Felhunter", "Summon Succubus", "Summon Incubus" },
  },
}
