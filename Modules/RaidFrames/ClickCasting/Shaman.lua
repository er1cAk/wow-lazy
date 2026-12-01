-- Modules/RaidFrames/ClickCasting/Shaman.lua: shaman click casting on party/raid frames. Edit this.
-- Same mouse scheme for every class (plain left click = target, plain right click = menu):
--   Shift+Left quick heal  | Shift+Right second heal / HoT | Ctrl+Left big heal | Ctrl+Right dispel
--   Middle second dispel   | Alt+Left buff 1 | Alt+Right buff 2 | Shift+Middle emergency / resurrect
-- spell: name, or a list of fallbacks; highest known rank is used. Unlearned spells are skipped.
-- To capture what you set up in the game: /lazy export raidframes
local _, ns = ...

ns.RaidFrames.clickCasting.SHAMAN = {
  { button = "LeftButton",   mods = "SHIFT", spell = { "Lesser Healing Wave", "Healing Wave" } },
  { button = "RightButton",  mods = "SHIFT", spell = "Chain Heal" },
  { button = "LeftButton",   mods = "CTRL",  spell = "Healing Wave" },
  { button = "RightButton",  mods = "CTRL",  spell = "Cure Poison" },
  { button = "MiddleButton", mods = "",      spell = "Cure Disease" },
  { button = "LeftButton",   mods = "ALT",   spell = "Water Breathing" },
  { button = "RightButton",  mods = "ALT",   spell = "Water Walking" },
  { button = "MiddleButton", mods = "SHIFT", spell = "Ancestral Spirit" },
}
