-- Lib/KeyOrder.lua: the one place that knows where each key's button sits on its bar.
--
-- Buttons are laid out the way the keys sit on the keyboard, left to right, so each bar
-- looks like your left hand:
--   Fight         Q W R T · A G · Z X C   (top row, home row, bottom row; E S D F are movement)
--   Shift / Ctrl  Q W R T G
--   Modes         1 2 3 V B
--   Items left    3 x 4 grid, top row 4 5, bottom row Shift Z X C V   (yours: combat items)
--   Items right   3 x 4 grid, bottom row Ctrl Z X C V                  (yours: everyday items)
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

-- Item bars: 3 rows of 4, rows mirror the keyboard (number row on top, Z X C V row at the bottom).
-- Buttons without a key are click-only. `frame` is the game's bar, used to read its fill direction.
local ITEM_ROWS, ITEM_COLS = 3, 4
local ITEM_BARS = {
  left  = { frame = "MultiBar5",    rows = { { "4", "5" }, {}, { "SHIFT-Z", "SHIFT-X", "SHIFT-C", "SHIFT-V" } } },
  right = { frame = "MultiBarLeft", rows = { {},         {}, { "CTRL-Z", "CTRL-X", "CTRL-C", "CTRL-V" } } },
}

-- Button number of the button shown at visual row `row` (1 = top) and column `col` (1 = left).
-- The game fills multi-row bars from the bottom up on some bars (addButtonsToTop) and can fill
-- right to left (addButtonsToRight = false), so read that from the bar instead of guessing.
local function gridButton(frameName, row, col)
  local bar = _G[frameName]
  local up = not (bar and bar.addButtonsToTop == false)      -- unknown: assume bottom-up, like the bottom bars
  local right = not (bar and bar.addButtonsToRight == false)
  local fillRow = up and (ITEM_ROWS - row + 1) or row
  local fillCol = right and col or (ITEM_COLS - col + 1)
  return (fillRow - 1) * ITEM_COLS + fillCol
end

-- Keys of an item bar ("left" or "right") as { [button] = key }; buttons without a key are absent.
function ns.KeyOrder.ItemKeys(side)
  local def, out = ITEM_BARS[side], {}
  for row, keys in ipairs(def.rows) do
    for col, key in ipairs(keys) do out[gridButton(def.frame, row, col)] = key end
  end
  return out
end
