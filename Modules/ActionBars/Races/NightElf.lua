-- Modules/ActionBars/Races/NightElf.lua: Night Elf racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.NIGHTELF = {
  burst = "Elune's Light", -- +10% critical strike chance for 15 sec
  V = "Shadowmeld",        -- stealth while standing still: drops aggro
}
