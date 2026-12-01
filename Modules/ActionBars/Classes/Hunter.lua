-- Modules/ActionBars/Classes/Hunter.lua: hunter action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.HUNTER = {
  -- main bar
  [S.MAIN] = {
    {"Steady Shot","Arcane Shot"}, "Serpent Sting", "Hunter's Mark", "Multi-Shot", "Raptor Strike", "Rapid Fire", "Disengage", "Mongoose Bite", "Concussive Shot" },
  -- pet, aspects, traps
  [S.BAR2] = {
    "Call Pet", "Mend Pet", "Revive Pet",
    "Aspect of the Hawk", "Aspect of the Monkey", "Feign Death", "Wing Clip", "Freezing Trap",
    "Aspect of the Cheetah", "Trueshot Aura" },
}
