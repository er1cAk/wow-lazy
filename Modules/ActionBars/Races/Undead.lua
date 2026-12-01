-- Modules/ActionBars/Races/Undead.lua: Undead racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.SCOURGE = {
  [S.MODES + 3] = "Will of the Forsaken", -- V: combat
  [S.MODES + 4] = "Cannibalize", -- B: utility
}
