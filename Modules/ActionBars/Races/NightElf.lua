-- Modules/ActionBars/Races/NightElf.lua: Night Elf racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your cooldown on 2 (one press); combat = defensive / escape
-- racial, on 4 (the number row works in every form and stance); utility = out of combat, a click on the
-- click bar.
local _, ns = ...

ns.ActionBars.RACES.NIGHTELF = {
  burst = "Elune's Light", -- +10% critical strike chance for 15 sec
  combat = "Shadowmeld",        -- stealth while standing still: drops aggro
}
