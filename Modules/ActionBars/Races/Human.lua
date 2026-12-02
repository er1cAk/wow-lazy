-- Modules/ActionBars/Races/Human.lua: Human racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.HUMAN = {
  V = "Will to Survive", -- breaks crowd control
  B = "Perception",      -- spots stealthed enemies
}
