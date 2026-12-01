-- Modules/RaidFrames/ClickCasting/Priest.lua: priest click casting on party/raid frames. Edit this.
-- Same mouse scheme for every class (plain left click = target, plain right click = menu):
--   Shift+Left quick heal  | Shift+Right second heal / HoT | Ctrl+Left big heal | Ctrl+Right dispel
--   Middle second dispel   | Shift+Ctrl+Left buff 1 | Shift+Ctrl+Right buff 2 | Shift+Middle emergency / resurrect
-- No Alt: a 4-row board like the Voyager has no key for it.
-- spell: name, or a list of fallbacks; highest known rank is used. Unlearned spells are skipped.
-- To capture what you set up in the game: /lazy export raidframes
local _, ns = ...

ns.RaidFrames.clickCasting.PRIEST = {
  { button = "LeftButton",   mods = "SHIFT", spell = { "Flash Heal", "Lesser Heal" } },
  { button = "RightButton",  mods = "SHIFT", spell = "Renew" },
  { button = "LeftButton",   mods = "CTRL",  spell = { "Greater Heal", "Heal", "Lesser Heal" } },
  { button = "RightButton",  mods = "CTRL",  spell = "Dispel Magic" },
  { button = "MiddleButton", mods = "",      spell = { "Abolish Disease", "Cure Disease" } },
  { button = "LeftButton",   mods = "SHIFT-CTRL", spell = "Power Word: Fortitude" },
  { button = "RightButton",  mods = "SHIFT-CTRL", spell = "Power Word: Shield" },
  { button = "MiddleButton", mods = "SHIFT", spell = "Resurrection" },
}
