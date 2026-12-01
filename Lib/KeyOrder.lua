-- Lib/KeyOrder.lua: the one place that knows where each key's button sits on its bar.
--
-- Class plans list spells by JOB, in a fixed key order (W R Q T G X C A Z), so they read
-- the same on every class. On screen, buttons are laid out the way the keys sit on the
-- keyboard, left to right, so the bar looks like your left hand:
--   Fight  Q W R T · A G · Z X C   (top row, home row, bottom row; E S D F are movement)
--   Shift / Ctrl  Q W R T G
--   Modes  1 2 3 V B
-- Keybinds (which key presses which button) and ActionBars (which spell goes on which
-- button) both read this, so they can never disagree.
local _, ns = ...

ns.KeyOrder = {}

-- Job order used by the plan files.
local PLAN = {
  fight = { "W", "R", "Q", "T", "G", "X", "C", "A", "Z" },
  mod   = { "W", "R", "Q", "T", "G" },
  modes = { "1", "2", "3", "V", "B" },
}

-- Button order on screen: physical keyboard order.
local SCREEN = {
  fight = { "Q", "W", "R", "T", "A", "G", "Z", "X", "C" },
  mod   = { "Q", "W", "R", "T", "G" },
  modes = { "1", "2", "3", "V", "B" },
}

ns.KeyOrder.SCREEN = SCREEN

local position = {}
for kind, keys in pairs(SCREEN) do
  position[kind] = {}
  for i, key in ipairs(keys) do position[kind][key] = i end
end

-- Button number (1-based) on the bar for the plan entry at `planIndex`.
function ns.KeyOrder.Button(kind, planIndex)
  local key = PLAN[kind][planIndex]
  return key and position[kind][key]
end

-- Keys for a bar in screen order, with an optional modifier prefix ("SHIFT-", "CTRL-").
function ns.KeyOrder.Keys(kind, prefix)
  local out = {}
  for i, key in ipairs(SCREEN[kind]) do out[i] = (prefix or "") .. key end
  return out
end
