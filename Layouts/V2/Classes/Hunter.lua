-- Layouts/V2/Classes/Hunter.lua: hunter action bars, layout v2. Edit this.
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

L.CLASSES.HUNTER = {
  -- Fight
  [S.MAIN] = {
    Q = "Hunter's Mark",  W = "Arcane Shot",  R = "Serpent Sting",  T = { "Aimed Shot", "Multi-Shot" },
    A = { "Scatter Shot", "Intimidation" },  G = "Raptor Strike",
    ["1"] = "Concussive Shot",  ["2"] = "Rapid Fire",  ["3"] = "Disengage",
  },
  -- Shift: pet heal, defend, control
  [S.SHIFT] = {
    Q = "Deterrence",  W = "Mend Pet",  R = "Feign Death",  T = "Freezing Trap",  G = "Tranquilizing Shot",
  },
  -- Ctrl: buffs, pet
  [S.CTRL] = {
    Q = "Aspect of the Cheetah",  W = "Trueshot Aura",  R = "Call Pet",  T = "Revive Pet",
  },
  -- Clicks: aspects you set once (Cheetah dazes you if hit: Ctrl Q, travel only).
  [S.CLICKS] = { "Aspect of the Hawk", "Aspect of the Monkey" },
}
