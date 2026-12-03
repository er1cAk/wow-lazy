-- Modules/ActionBars/Races/Tauren.lua: Tauren racial actives (names checked against Forever's client data).
-- Shared by both layouts. burst = damage racial, cast together with your cooldown in one press (v1: X,
-- v2: 2); combat = defensive / escape racial (v1: V, v2: 4); utility = out of combat (v1: B, v2: a click
-- on the click bar).
local _, ns = ...

ns.ActionBars.RACES.TAUREN = {
  combat = "War Stomp", -- stuns nearby enemies (90 sec cooldown)
  -- B: none. Cultivation isn't worth a key, so B stays the game's own key (open all bags).
}
