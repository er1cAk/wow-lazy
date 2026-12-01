-- Modules/ActionBars/Races/Orc.lua: Orc racial actives.
-- V = combat racial, B = utility racial (Action Bar 3, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.ORC = {
  [S.BAR3 + 1] = "Blood Fury", -- V: combat
  [S.BAR3 + 2] = "Shatter Curse", -- B: utility
}
