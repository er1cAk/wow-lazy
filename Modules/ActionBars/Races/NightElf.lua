-- Modules/ActionBars/Races/NightElf.lua: Night Elf racial actives.
-- V = combat racial, B = utility racial (Action Bar 3, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.NIGHTELF = {
  [S.BAR3 + 1] = "Elune's Light", -- V: combat
  [S.BAR3 + 2] = "Shadowmeld", -- B: utility
}
