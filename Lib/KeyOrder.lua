-- Lib/KeyOrder.lua: the one place that knows where each key's button sits on screen.
--
-- Strict layout: the bars are a picture of the left half of the keyboard, one picture per layer,
-- side by side. Every key sits in its own column and row; movement keys (E S D F) and keys without a
-- button are empty spots (hidden). Columns are the keyboard's columns, so on a Moonlander or Voyager
-- (straight columns) every button is exactly above the one below it, like the keys.
--
-- Each layout (Layouts/<V>/Layout.lua) has its own grids: { frame = "MainActionBar", rows = { "QW.RT",
-- "A...G" } }, rows from top to bottom, one character per column ("." = no button there), 6 columns
-- per bar (the 6th stays empty: the gap between layers). This file only turns a grid into buttons.
-- Class and race files name keys directly (Q = "Shred"); Keybinds and ActionBars both read the same
-- grid, so the key you press and the button that holds the spell always match.
local _, ns = ...

ns.KeyOrder = {}

local COLS = 6

-- Button number of the button shown at visual row `row` (1 = top) and column `col` (1 = left).
-- Bars fill from the bottom up on some frames (addButtonsToTop) and can fill right to left, so read
-- that from the frame instead of guessing; unknown frame: assume bottom-up, left to right.
local function gridButton(frameName, numRows, row, col)
  local bar = frameName and _G[frameName]
  local up = not (bar and bar.addButtonsToTop == false)
  local right = not (bar and bar.addButtonsToRight == false)
  local fillRow = up and (numRows - row + 1) or row
  local fillCol = right and col or (COLS - col + 1)
  return (fillRow - 1) * COLS + fillCol
end

-- { [button] = prefix .. key } for every key of a grid. `frame` overrides the grid's own frame.
function ns.KeyOrder.Keys(grid, prefix, frame)
  local out = {}
  for row, keys in ipairs(grid.rows) do
    for col = 1, #keys do
      local key = keys:sub(col, col)
      if key ~= "." then out[gridButton(frame or grid.frame, #grid.rows, row, col)] = (prefix or "") .. key end
    end
  end
  return out
end

-- Button number (1-based) of `key` on a bar with this grid, or nil if the key isn't on it.
function ns.KeyOrder.Button(grid, key, frame)
  for button, k in pairs(ns.KeyOrder.Keys(grid, nil, frame)) do
    if k == key then return button end
  end
end
