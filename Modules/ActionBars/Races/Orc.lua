-- Modules/ActionBars/Races/Orc.lua: Orc racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your cooldown on 2 (one press); combat = defensive / escape
-- racial, on 4 (the number row works in every form and stance); utility = out of combat, a click on the
-- click bar.
local _, ns = ...

ns.ActionBars.RACES.ORC = {
  burst = "Blood Fury", -- +10% attack and spell power for 15 sec
  combat = "Shatter Curse",  -- removes Curses and Banes, less magic damage taken
}
