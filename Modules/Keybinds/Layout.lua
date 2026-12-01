-- Modules/Keybinds/Layout.lua: the keyboard layout. Same for every class. Edit this.
-- Portable: only keys every keyboard has (1-5, Q-T, A-G, Z-B, Shift, Ctrl). No Alt.
-- Don't add keys a Voyager or a normal keyboard lacks. See docs/KEYBOARD.md and docs/KEYBINDS.md.
--
-- One bar per keyboard layer. Every class uses the same key for the same job:
--   W builder   R second attack   Q opener   T finisher   G execute / taunt
--   X cooldown  C mobility        A interrupt / stealth    Z pull
-- Shift + the same keys = heal, defend, control. Ctrl + the same keys = buffs, utility.
local _, ns = ...

ns.Keybinds = {
  -- Each bar: the binding prefix for its buttons and the keys for buttons 1, 2, 3...
  bars = {
    { name = "fight", binding = "ACTIONBUTTON",          keys = { "W", "R", "Q", "T", "G", "X", "C", "A", "Z" } },
    { name = "shift", binding = "MULTIACTIONBAR1BUTTON", keys = { "SHIFT-W", "SHIFT-R", "SHIFT-Q", "SHIFT-T", "SHIFT-G" } },
    { name = "ctrl",  binding = "MULTIACTIONBAR2BUTTON", keys = { "CTRL-W", "CTRL-R", "CTRL-Q", "CTRL-T", "CTRL-G" } },
    { name = "modes", binding = "MULTIACTIONBAR3BUTTON", keys = { "1", "2", "3", "V", "B" } },
  },

  -- ESDF movement. WASD keys are reused for abilities.
  movement = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" },

  -- Anything else: key = binding action.
  -- Party targeting is on Shift+1-5 so it works without an Alt key (Voyager has only 2 thumb keys).
  extra = {
    ["SHIFT-1"] = "TARGETSELF",
    ["SHIFT-2"] = "TARGETPARTYMEMBER1",
    ["SHIFT-3"] = "TARGETPARTYMEMBER2",
    ["SHIFT-4"] = "TARGETPARTYMEMBER3",
    ["SHIFT-5"] = "TARGETPARTYMEMBER4",
  },

}
