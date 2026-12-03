-- Modules/ActionBars/Init.lua: the module's shared data table. Loaded first in this module.
-- What a layout decides (bar slots, grids, class plans) lives in Layouts/<V>/; what every layout
-- shares lives here: racials (Races/*.lua), every spell each class can learn (Spells/*.lua, generated)
-- and the macro engine (Macros.lua).
local _, ns = ...

ns.ActionBars = {
  RACES = {},  -- filled by Races/*.lua, keyed by upper-case race token (TAUREN, SCOURGE, ...)
  SPELLS = {}, -- filled by Spells/*.lua (generated from the game's data): every spell each class can learn
}
