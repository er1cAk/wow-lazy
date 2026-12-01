-- Modules/ActionBars/Races/Undead.lua: Undead racial actives.
-- V = combat racial, B = utility racial (Action Bar 3, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.SCOURGE = {
  [S.BAR3 + 1] = "Will of the Forsaken", -- V: combat
  [S.BAR3 + 2] = "Cannibalize", -- B: utility
}
