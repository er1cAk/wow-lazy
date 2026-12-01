-- Modules/RaidFrames/ClickCasting/Druid.lua: druid click casting on party/raid frames. Edit this.
-- Same mouse scheme for every class (plain left click = target, plain right click = menu):
--   Shift+Left quick heal  | Shift+Right second heal / HoT | Ctrl+Left big heal | Ctrl+Right dispel
--   Middle second dispel   | Shift+Ctrl+Left buff 1 | Shift+Ctrl+Right buff 2 | Shift+Middle emergency / resurrect
--   Druid only: Ctrl+Middle combat resurrect (Rebirth); Shift+Middle is the out-of-combat Revive.
-- No Alt: a 4-row board like the Voyager has no key for it.
-- spell: name, or a list of fallbacks; highest known rank is used. Unlearned spells are skipped.
-- To capture what you set up in the game: /lazy export raidframes
local _, ns = ...

ns.RaidFrames.clickCasting.DRUID = {
  { button = "LeftButton",   mods = "SHIFT", spell = "Rejuvenation" },
  { button = "RightButton",  mods = "SHIFT", spell = "Regrowth" },
  { button = "LeftButton",   mods = "CTRL",  spell = "Healing Touch" },
  { button = "RightButton",  mods = "CTRL",  spell = "Remove Curse" },
  { button = "MiddleButton", mods = "",      spell = { "Abolish Poison", "Cure Poison" } },
  { button = "LeftButton",   mods = "SHIFT-CTRL", spell = "Mark of the Wild" },
  { button = "RightButton",  mods = "SHIFT-CTRL", spell = "Thorns" },
  { button = "MiddleButton", mods = "SHIFT", spell = "Revive" },
  { button = "MiddleButton", mods = "CTRL",  spell = "Rebirth" },
}
