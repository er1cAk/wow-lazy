-- Modules/ActionBars/Classes/Priest.lua: priest action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.PRIEST = {
  -- main bar
  [S.MAIN] = {
    {"Mind Flay","Smite"}, "Shadow Word: Pain", "Mind Blast", "Holy Fire", "Shadow Word: Death", "Inner Focus", "Fade", "Silence", "Shoot" },
  -- forms, heals, buffs
  [S.BAR2] = {
    "Shadowform", "Inner Fire", "Power Word: Shield",
    "Renew", {"Flash Heal","Lesser Heal"}, {"Greater Heal","Heal","Lesser Heal"}, "Psychic Scream", {"Dispel Magic","Cure Disease"},
    "Power Word: Fortitude", {"Divine Spirit","Shadow Protection"} },
}
