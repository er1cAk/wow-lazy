-- Modules/ActionBars/Races/Skyborne.lua: Skyborne (both factions) racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.SKYBORNE = {
  V = "Walk on Air",                  -- slow fall
  B = { "Read Leyline", "Skysight" }, -- mana and health regen / run speed
}
