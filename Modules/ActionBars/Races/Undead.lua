-- Modules/ActionBars/Races/Undead.lua: Undead racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.SCOURGE = {
  V = "Will of the Forsaken", -- breaks fear, charm and sleep
  B = "Cannibalize",          -- eat a corpse to heal
}
