-- Modules/ActionBars/Races/Gnome.lua: Gnome racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.GNOME = {
  burst = "Eureka!",   -- cheaper spells and abilities, +10% damage and healing for 8 sec
  V = "Escape Artist", -- breaks roots and snares
}
