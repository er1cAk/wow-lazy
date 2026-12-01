-- Modules/ActionBars/Racials.lua: racial actives. In Forever every race has two active racials.
-- Placed on Action Bar 3 so they work in every form and stance:
--   V = combat racial, B = utility racial.
-- Each list holds one name per race; the character only knows its own, so the first known wins.
-- Names come from pre-launch guides (allthings.how); fix any that differ in game.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.RACIALS = {
  -- V: combat racial
  [S.BAR3 + 1] = {
    "War Stomp",           -- Tauren
    "Blood Fury",          -- Orc
    "Berserking",          -- Troll
    "Will of the Forsaken",-- Undead
    "Will to Survive",     -- Human
    "Stoneform",           -- Dwarf
    "Elune's Light",       -- Night Elf
    "Eureka!",             -- Gnome
    "Walk on Air",         -- Skyborne (both)
  },
  -- B: utility racial
  [S.BAR3 + 2] = {
    "Cultivation",         -- Tauren
    "Shatter Curse",       -- Orc
    "Rapid Regeneration",  -- Troll
    "Cannibalize",         -- Undead
    "Perception",          -- Human
    "Find Treasure",       -- Dwarf
    "Shadowmeld",          -- Night Elf
    "Escape Artist",       -- Gnome
    "Read Leyline",        -- High Order Skyborne (Alliance)
    "Skysight",            -- Windshaper Skyborne (Horde)
  },
}
