-- Modules/ActionBars/Races/Skyborne.lua: Skyborne (both factions) racial actives.
-- V = combat racial, B = utility racial (Action Bar 3, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.SKYBORNE = {
  [S.BAR3 + 1] = "Walk on Air", -- V: combat
  [S.BAR3 + 2] = {"Read Leyline", "Skysight"}, -- B: utility
}
