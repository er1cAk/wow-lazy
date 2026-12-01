-- Modules/RaidFrames/ClickCasting/Mage.lua: mage click casting on party/raid frames. Edit this.
-- Same mouse scheme for every class (plain left click = target, plain right click = menu):
--   Shift+Left quick heal  | Shift+Right second heal / HoT | Ctrl+Left big heal | Ctrl+Right dispel
--   Middle second dispel   | Alt+Left buff 1 | Alt+Right buff 2 | Shift+Middle emergency / resurrect
-- spell: name, or a list of fallbacks; highest known rank is used. Unlearned spells are skipped.
-- To capture what you set up in the game: /lazy export raidframes
local _, ns = ...

ns.RaidFrames.clickCasting.MAGE = {
  { button = "RightButton",  mods = "CTRL",  spell = { "Remove Curse", "Remove Lesser Curse" } },
  { button = "LeftButton",   mods = "ALT",   spell = "Arcane Intellect" },
  { button = "RightButton",  mods = "ALT",   spell = { "Amplify Magic", "Dampen Magic" } },
}
