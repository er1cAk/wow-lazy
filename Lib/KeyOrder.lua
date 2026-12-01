-- Lib/KeyOrder.lua: the one place that knows where each key's button sits on its bar.
--
-- Buttons are laid out the way the keys sit on the keyboard, left to right, so each bar
-- looks like your left hand:
--   Fight         Q W R T · A G · Z X C   (top row, home row, bottom row; E S D F are movement)
--   Shift / Ctrl  Q W R T G
--   Modes         1 2 3 V B
-- Class and race files name keys directly (Q = "Shred"); Keybinds and ActionBars both
-- read this order, so the key you press and the button that holds the spell always match.
local _, ns = ...

ns.KeyOrder = {}

local SCREEN = {
  fight = { "Q", "W", "R", "T", "A", "G", "Z", "X", "C" },
  mod   = { "Q", "W", "R", "T", "G" },
  modes = { "1", "2", "3", "V", "B" },
}

local position = {}
for kind, keys in pairs(SCREEN) do
  position[kind] = {}
  for i, key in ipairs(keys) do position[kind][key] = i end
end

-- Button number (1-based) of `key` on a bar of this kind, or nil if the key isn't on it.
function ns.KeyOrder.Button(kind, key)
  return position[kind] and position[kind][key]
end

-- Keys for a bar in screen order, with an optional modifier prefix ("SHIFT-", "CTRL-").
function ns.KeyOrder.Keys(kind, prefix)
  local out = {}
  for i, key in ipairs(SCREEN[kind]) do out[i] = (prefix or "") .. key end
  return out
end
