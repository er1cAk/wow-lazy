-- Modules/RaidFrames/ClickCasting/Druid.lua: click-cast on party/raid frames. Edit this.
-- Plain left click still selects the target and plain right click opens the menu.
-- button: LeftButton, RightButton, MiddleButton, Button4, Button5
-- mods:   "", "SHIFT", "CTRL", "ALT", or combinations like "SHIFT-CTRL"
-- spell:  name, or a list of fallbacks; highest known rank is used.
-- To capture what you set up in the game: /lazy export raidframes
local _, ns = ...

ns.RaidFrames.clickCasting.DRUID = {
  { button = "LeftButton",   mods = "SHIFT", spell = "Rejuvenation" },
  { button = "RightButton",  mods = "SHIFT", spell = "Regrowth" },
  { button = "LeftButton",   mods = "CTRL",  spell = "Healing Touch" },
  { button = "RightButton",  mods = "CTRL",  spell = "Remove Curse" },
  { button = "MiddleButton", mods = "",      spell = { "Abolish Poison", "Cure Poison" } },
  { button = "LeftButton",   mods = "ALT",   spell = "Mark of the Wild" },
  { button = "RightButton",  mods = "ALT",   spell = "Thorns" },
  { button = "MiddleButton", mods = "SHIFT", spell = "Rebirth" },
}
