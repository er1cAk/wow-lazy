-- Modules/ActionBars/Races/Dwarf.lua: Dwarf racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your cooldown on 2 (one press); combat = defensive / escape
-- racial, on 4 (the number row works in every form and stance); utility = out of combat, a click on the
-- click bar.
local _, ns = ...

ns.ActionBars.RACES.DWARF = {
  combat = "Stoneform",     -- 10% less damage taken
  utility = "Find Treasure", -- treasure tracking
}
