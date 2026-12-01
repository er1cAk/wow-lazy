-- Modules/ActionBars/Classes/Rogue.lua: rogue action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.ROGUE = {
  -- main bar
  [S.MAIN] = {
    "Sinister Strike", "Slice and Dice", "Backstab", "Eviscerate", "Rupture", {"Adrenaline Rush","Blade Flurry","Cold Blood"}, "Sprint", "Stealth", {"Throw","Shoot Bow","Shoot Gun","Shoot Crossbow"} },
  -- Stealth
  [S.FORM1] = {
    "Cheap Shot", "Garrote", "Ambush", "Sap", "Pick Pocket", {"Cold Blood","Adrenaline Rush"}, "Sprint", "Stealth", "Distract" },
  -- interrupts, defensives, CC
  [S.BAR2] = {
    "Kick", "Gouge", "Blind",
    "Evasion", "Vanish", "Feint", "Kidney Shot", "Sap" },
}
