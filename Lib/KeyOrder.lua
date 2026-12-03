-- Lib/KeyOrder.lua: the one place that knows where each key's button sits on screen.
--
-- Strict layout: the bars are a picture of the left half of the keyboard, one picture per layer,
-- side by side, Shift | plain | Ctrl, three rows each: number, top and home row. Every key sits in its own
-- column and row; movement keys (E S D F) and keys without a button are empty spots (hidden). Columns
-- are the keyboard's columns, so on a Moonlander or Voyager (straight columns) every button is exactly
-- above the one below it, like the keys. The bottom row (Z X C V B, also with Shift or Ctrl) is the
-- game's own: sit, character, bags, nameplates. Lazy doesn't bind it.
--
--         Shift                plain                Ctrl
--   [1] [2] [3] [4] [5]   [1] [2] [3] [4] [5]    pet bar (hunter, warlock)   number row
--   [Q] [W]  .  [R] [T]   [Q] [W]  .  [R] [T]   [Q] [W]  .  [R] [T]         top row
--   [A]  .   .   .  [G]   [A]  .   .   .  [G]    .   .   .   .  [G]         home row
--
-- Each bar is 6 buttons wide (the 6th column stays empty and is the gap between layers):
--   numbers  plain number row        1 row  (bar 4)
--   fight    plain top + home rows   2 rows (main bar: the only one the game swaps for forms)
--   shift    Shift top + home rows   2 rows (bar 2)
--   ctrl     Ctrl top + home rows    2 rows (bar 3)
--   items    Shift number row        1 row  (bar 6): your fight items, Lazy never fills them
-- Class and race files name keys directly (Q = "Shred"); Keybinds and ActionBars both read this, so the
-- key you press and the button that holds the spell always match.
local _, ns = ...

ns.KeyOrder = {}

local COLS = 6

-- Rows from top to bottom, one character per column ("." = no button there).
local GRIDS = {
  numbers = { frame = "MultiBarRight",       rows = { "12345" } },
  fight   = { frame = "MainActionBar",       rows = { "QW.RT", "A...G" } },
  shift   = { frame = "MultiBarBottomLeft",  rows = { "QW.RT", "A...G" } },
  ctrl    = { frame = "MultiBarBottomRight", rows = { "QW.RT", "....G" } },  -- Ctrl+A is the interact key
  items   = { frame = "MultiBar5",           rows = { "12345" } },
}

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
function ns.KeyOrder.Keys(kind, prefix, frame)
  local grid, out = GRIDS[kind], {}
  for row, keys in ipairs(grid.rows) do
    for col = 1, #keys do
      local key = keys:sub(col, col)
      if key ~= "." then out[gridButton(frame or grid.frame, #grid.rows, row, col)] = (prefix or "") .. key end
    end
  end
  return out
end

-- Button number (1-based) of `key` on a bar of this kind, or nil if the key isn't on it.
function ns.KeyOrder.Button(kind, key, frame)
  for button, k in pairs(ns.KeyOrder.Keys(kind, nil, frame)) do
    if k == key then return button end
  end
end
