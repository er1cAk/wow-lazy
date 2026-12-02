-- Modules/ActionBars/Races/Troll.lua: Troll racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.TROLL = {
  burst = "Berserking",     -- attack and casting speed for 15 sec
  V = "Rapid Regeneration", -- heals 50% of your health over time
}
