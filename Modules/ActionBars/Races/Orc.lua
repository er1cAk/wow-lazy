-- Modules/ActionBars/Races/Orc.lua: Orc racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.ORC = {
  burst = "Blood Fury", -- +10% attack and spell power for 15 sec
  V = "Shatter Curse",  -- removes Curses and Banes, less magic damage taken
}
