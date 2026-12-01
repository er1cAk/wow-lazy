-- Modules/RaidFrames/ClickCasting/Druid.lua: druid click casting on party/raid frames. Edit this.
-- Same mouse scheme for every class (plain left click = target, plain right click = menu):
--   Shift+Left quick heal  | Shift+Right second heal / HoT | Ctrl+Left big heal | Ctrl+Right dispel
--   Middle second dispel   | Alt+Left buff 1 | Alt+Right buff 2 | Shift+Middle emergency / resurrect
-- spell: name, or a list of fallbacks; highest known rank is used. Unlearned spells are skipped.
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
