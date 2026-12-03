-- Modules/ActionBars/Races/NightElf.lua: Night Elf racial actives (names checked against Forever's client data).
-- Shared by both layouts. burst = damage racial, cast together with your cooldown in one press (v1: X,
-- v2: 2); combat = defensive / escape racial (v1: V, v2: 4); utility = out of combat (v1: B, v2: a click
-- on the click bar).
local _, ns = ...

ns.ActionBars.RACES.NIGHTELF = {
  burst = "Elune's Light", -- +10% critical strike chance for 15 sec
  combat = "Shadowmeld",        -- stealth while standing still: drops aggro
}
