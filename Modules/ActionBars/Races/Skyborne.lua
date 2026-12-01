-- Modules/ActionBars/Races/Skyborne.lua: Skyborne (both factions) racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.SKYBORNE = {
  [S.MODES + 3] = "Walk on Air", -- V: combat
  [S.MODES + 4] = {"Read Leyline", "Skysight"}, -- B: utility
}
