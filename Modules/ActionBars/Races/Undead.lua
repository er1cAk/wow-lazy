-- Modules/ActionBars/Races/Undead.lua: Undead racial actives (names checked against Forever's client data).
-- Shared by both layouts. burst = damage racial, cast together with your cooldown in one press (v1: X,
-- v2: 2); combat = defensive / escape racial (v1: V, v2: 4); utility = out of combat (v1: B, v2: a click
-- on the click bar).
local _, ns = ...

ns.ActionBars.RACES.SCOURGE = {
  combat = "Will of the Forsaken", -- breaks fear, charm and sleep
  utility = "Cannibalize",          -- eat a corpse to heal
}
