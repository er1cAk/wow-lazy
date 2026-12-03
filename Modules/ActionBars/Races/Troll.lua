-- Modules/ActionBars/Races/Troll.lua: Troll racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your cooldown on 2 (one press); combat = defensive / escape
-- racial, on 4 (the number row works in every form and stance); utility = out of combat, a click on the
-- click bar.
local _, ns = ...

ns.ActionBars.RACES.TROLL = {
  burst = "Berserking",     -- attack and casting speed for 15 sec
  combat = "Rapid Regeneration", -- heals 50% of your health over time
}
