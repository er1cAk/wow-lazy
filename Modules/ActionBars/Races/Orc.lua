-- Modules/ActionBars/Races/Orc.lua: Orc racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.ORC = {
  [S.MODES + 3] = "Blood Fury", -- V: combat
  [S.MODES + 4] = "Shatter Curse", -- B: utility
}
