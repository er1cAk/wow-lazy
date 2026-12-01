-- Modules/ActionBars/Races/Troll.lua: Troll racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.TROLL = {
  [S.MODES + 3] = "Berserking", -- V: combat
  [S.MODES + 4] = "Rapid Regeneration", -- B: utility
}
