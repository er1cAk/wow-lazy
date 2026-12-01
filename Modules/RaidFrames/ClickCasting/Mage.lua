-- Modules/RaidFrames/ClickCasting/Mage.lua: mage click casting on party/raid frames. Edit this.
-- Same mouse scheme for every class (plain left click = target, plain right click = menu):
--   Shift+Left quick heal  | Shift+Right second heal / HoT | Ctrl+Left big heal | Ctrl+Right dispel
--   Middle second dispel   | Shift+Ctrl+Left buff 1 | Shift+Ctrl+Right buff 2 | Shift+Middle emergency / resurrect
-- No Alt: a 4-row board like the Voyager has no key for it.
-- spell: name, or a list of fallbacks; highest known rank is used. Unlearned spells are skipped.
-- To capture what you set up in the game: /lazy export raidframes
local _, ns = ...

ns.RaidFrames.clickCasting.MAGE = {
  { button = "RightButton",  mods = "CTRL",  spell = { "Remove Curse", "Remove Lesser Curse" } },
  { button = "LeftButton",   mods = "SHIFT-CTRL", spell = "Arcane Intellect" },
  { button = "RightButton",  mods = "SHIFT-CTRL", spell = { "Amplify Magic", "Dampen Magic" } },
}
