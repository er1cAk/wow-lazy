-- Modules/ActionBars/Races/Tauren.lua: Tauren racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.TAUREN = {
  [S.MODES + 3] = "War Stomp", -- V: combat
  [S.MODES + 4] = "Cultivation", -- B: utility
}
