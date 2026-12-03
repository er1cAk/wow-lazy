-- Modules/ActionBars/Races/Tauren.lua: Tauren racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your cooldown on 2 (one press); combat = defensive / escape
-- racial, on 4 (the number row works in every form and stance); utility = out of combat, a click on the
-- click bar.
local _, ns = ...

ns.ActionBars.RACES.TAUREN = {
  combat = "War Stomp", -- stuns nearby enemies (90 sec cooldown)
  -- B: none. Cultivation isn't worth a key, so B stays the game's own key (open all bags).
}
