-- Modules/ActionBars/Races/Skyborne.lua: Skyborne (both factions) racial actives (names checked against Forever's client data).
-- Shared by both layouts. burst = damage racial, cast together with your cooldown in one press (v1: X,
-- v2: 2); combat = defensive / escape racial (v1: V, v2: 4); utility = out of combat (v1: B, v2: a click
-- on the click bar).
local _, ns = ...

ns.ActionBars.RACES.SKYBORNE = {
  combat = "Walk on Air",                  -- slow fall
  utility = { "Read Leyline", "Skysight" }, -- mana and health regen / run speed
}
