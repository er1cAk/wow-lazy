-- Modules/ActionBars/Races/Undead.lua: Undead racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your cooldown on 2 (one press); combat = defensive / escape
-- racial, on 4 (the number row works in every form and stance); utility = out of combat, a click on the
-- click bar.
local _, ns = ...

ns.ActionBars.RACES.SCOURGE = {
  combat = "Will of the Forsaken", -- breaks fear, charm and sleep
  utility = "Cannibalize",          -- eat a corpse to heal
}
