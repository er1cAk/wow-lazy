-- Modules/ActionBars/Classes/Hunter.lua: hunter action bars. Edit this.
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

ns.ActionBars.CLASSES.HUNTER = {
  -- Fight
  [S.MAIN] = {
    Q = "Hunter's Mark",  W = "Arcane Shot",  R = "Serpent Sting",  T = { "Aimed Shot", "Multi-Shot" },
    A = { "Scatter Shot", "Intimidation" },  G = "Raptor Strike",
    Z = "Concussive Shot",  X = "Rapid Fire",  C = "Disengage",
  },
  -- Shift: pet heal, defend, control
  [S.SHIFT] = {
    Q = "Deterrence",  W = "Mend Pet",  R = "Feign Death",  T = "Freezing Trap",  G = "Tranquilizing Shot",
  },
  -- Ctrl: buffs, pet
  [S.CTRL] = {
    Q = "Aspect of the Cheetah",  W = "Trueshot Aura",  R = "Call Pet",  T = "Revive Pet",
  },
  -- Modes: aspects
  [S.MODES] = {
    ["1"] = "Aspect of the Hawk",  ["2"] = "Aspect of the Monkey",  -- Cheetah dazes you if hit: Ctrl Q, travel only
  },
}
