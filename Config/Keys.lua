-- Config/Keys.lua: the keyboard layout. Same for every class. See docs/KEYBINDS.md.
local _, ns = ...

ns.KEYS = {
  -- Main bar slots 1-9, in this order. Classes/*.lua lists spells in the same order.
  main = { "W", "R", "Q", "T", "G", "X", "C", "A", "Z" },

  -- Action Bar 2 slots 1-12.
  bar2 = { "1", "2", "3", "SHIFT-W", "SHIFT-R", "SHIFT-Q", "SHIFT-T", "SHIFT-G",
           "CTRL-W", "CTRL-R", "CTRL-Q", "CTRL-T" },

  -- ESDF movement. WASD keys are reused for abilities.
  movement = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" },

  -- Anything else: key = binding action.
  extra = {
    ["CTRL-G"] = "MULTIACTIONBAR2BUTTON1", -- Action Bar 3 slot 1 (Hearthstone)
    ["ALT-1"] = "TARGETSELF",
    ["ALT-2"] = "TARGETPARTYMEMBER1",
    ["ALT-3"] = "TARGETPARTYMEMBER2",
    ["ALT-4"] = "TARGETPARTYMEMBER3",
    ["ALT-5"] = "TARGETPARTYMEMBER4",
  },
}
