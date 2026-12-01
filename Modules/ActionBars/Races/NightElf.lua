-- Modules/ActionBars/Races/NightElf.lua: Night Elf racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.NIGHTELF = {
  [S.MODES + 3] = "Elune's Light", -- V: combat
  [S.MODES + 4] = "Shadowmeld", -- B: utility
}
