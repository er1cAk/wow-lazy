-- Modules/ActionBars/Races/Dwarf.lua: Dwarf racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.DWARF = {
  [S.MODES + 3] = "Stoneform", -- V: combat
  [S.MODES + 4] = "Find Treasure", -- B: utility
}
