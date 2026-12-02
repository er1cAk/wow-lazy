-- Modules/ActionBars/Races/Tauren.lua: Tauren racial actives (names checked against Forever's client data).
-- burst = damage racial, cast together with your X cooldown (one press); V = defensive / escape racial;
-- B = utility racial. V and B sit on the plain bottom row, which works in every form and stance.
local _, ns = ...

ns.ActionBars.RACES.TAUREN = {
  V = "War Stomp", -- stuns nearby enemies (90 sec cooldown)
  -- B: none. Cultivation isn't worth a key, so B stays the game's own key (open all bags).
}
