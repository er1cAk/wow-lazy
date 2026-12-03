-- Modules/ActionBars/Races/Troll.lua: Troll racial actives (names checked against Forever's client data).
-- Shared by both layouts. burst = damage racial, cast together with your cooldown in one press (v1: X,
-- v2: 2); combat = defensive / escape racial (v1: V, v2: 4); utility = out of combat (v1: B, v2: a click
-- on the click bar).
local _, ns = ...

ns.ActionBars.RACES.TROLL = {
  burst = "Berserking",     -- attack and casting speed for 15 sec
  combat = "Rapid Regeneration", -- heals 50% of your health over time
}
