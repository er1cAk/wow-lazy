-- Modules/Keybinds/Layout.lua: the keyboard layout. Same for every class. Edit this.
-- Portable: only keys every keyboard has (1-5, Q-T, A-G, Z-B, Shift, Ctrl). No Alt.
-- Don't add keys a Voyager or a normal keyboard lacks. See docs/KEYBOARD.md.
local _, ns = ...

ns.Keybinds = {
  -- Main bar slots 1-9, in this order. ActionBars class plans list spells in the same order.
  main = { "W", "R", "Q", "T", "G", "X", "C", "A", "Z" },

  -- Action Bar 2 slots 1-12.
  bar2 = { "1", "2", "3", "SHIFT-W", "SHIFT-R", "SHIFT-Q", "SHIFT-T", "SHIFT-G",
           "CTRL-W", "CTRL-R", "CTRL-Q", "CTRL-T" },

  -- ESDF movement. WASD keys are reused for abilities.
  movement = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" },

  -- Anything else: key = binding action.
  -- Party targeting is on Shift+1-5 so it works without an Alt key (Voyager has only 2 thumb keys).
  extra = {
    ["CTRL-G"] = "MULTIACTIONBAR2BUTTON1", -- Action Bar 3 slot 1 (Hearthstone, see ActionBars/Slots.lua)
    ["V"] = "MULTIACTIONBAR2BUTTON2",      -- Action Bar 3 slot 2 (combat racial, see ActionBars/Races/)
    ["B"] = "MULTIACTIONBAR2BUTTON3",      -- Action Bar 3 slot 3 (utility racial)
    ["SHIFT-1"] = "TARGETSELF",
    ["SHIFT-2"] = "TARGETPARTYMEMBER1",
    ["SHIFT-3"] = "TARGETPARTYMEMBER2",
    ["SHIFT-4"] = "TARGETPARTYMEMBER3",
    ["SHIFT-5"] = "TARGETPARTYMEMBER4",
  },
}
