-- Modules/ActionBars/Classes/Priest.lua: priest action bars. Edit this.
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

ns.ActionBars.CLASSES.PRIEST = {
  -- Fight
  [S.MAIN] = {
    Q = "Mind Blast",  W = { "Mind Flay", "Smite" },  R = "Shadow Word: Pain",  T = { "Devouring Plague", "Holy Fire" },
    A = "Silence",  G = "Shadow Word: Death",
    Z = "Shoot",  X = { "Power Infusion", "Inner Focus" },  C = "Fade",
  },
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = { "Greater Heal", "Heal", "Lesser Heal" },  W = { "Flash Heal", "Lesser Heal" },  R = "Renew",  T = "Psychic Scream",  G = "Dispel Magic",
  },
  -- Ctrl: buffs
  [S.CTRL] = {
    W = "Power Word: Fortitude",  R = { "Divine Spirit", "Shadow Protection" },  T = "Inner Fire",
  },
  -- Modes
  [S.MODES] = {
    ["1"] = "[noform] Shadowform",  ["2"] = "Power Word: Shield",  ["3"] = { "Abolish Disease", "Cure Disease" },
  },
}
