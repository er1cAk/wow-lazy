-- Modules/ActionBars/Races/Gnome.lua: Gnome racial actives.
-- V = combat racial, B = utility racial (Modes bar, works in every form and stance).
-- Names from pre-launch guides; fix here if they differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACES.GNOME = {
  [S.MODES + 3] = "Eureka!", -- V: combat
  [S.MODES + 4] = "Escape Artist", -- B: utility
}
