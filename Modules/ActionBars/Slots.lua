-- Modules/ActionBars/Slots.lua: which action slots each bar uses (Classic numbering).
-- Loaded first in this module; creates the module's data table.
--
-- Strict keyboard layout (Lib/KeyOrder.lua has the picture): one small keyboard per layer, side by side
-- (Shift | plain | Ctrl), three rows each (number, top, home), every key at its own spot. The keyboard
-- is for fighting; the bottom row (Z X C V B) is the game's.
--   NUMBERS  plain number row    1 pull, 2 cooldown, 3 mobility, 4 racial, 5 one more fight spell
--   MAIN     plain top + home    Q W R T, A G; the game swaps it for forms and stances (FORM1-3)
--   SHIFT / CTRL                 Q W R T, A G / Q W R T, G for each layer
--   ITEMS    Shift number row    Shift 1-5: YOUR fight items, never filled or cleared by Lazy
--   CLICKS   no keys             what you set once between fights (auras, aspects, armors, pets):
--                                Lazy fills it, you click it. Forms and stances: the game's stance bar
--   bar 5 (slots 37-48) and bar 8 (slots 169-180): click-only rooms for YOUR things, never touched
local _, ns = ...

local SLOT = {
  MAIN = 1,      -- main bar, plain top + home rows, no form (caster / no stance)
  FORM1 = 73,    -- the main bar in cat form / battle stance / rogue stealth
  FORM2 = 85,    -- ... defensive stance (and druid prowl, only if the client swaps for it)
  FORM3 = 97,    -- ... bear form / berserker stance
  SHIFT = 61,    -- Action Bar 2: Shift top + home rows
  CTRL = 49,     -- Action Bar 3: Ctrl top + home rows
  NUMBERS = 25,  -- Action Bar 4: plain number row
  ITEMS = 145,   -- Action Bar 6: Shift number row, your fight items: YOURS
  CLICKS = 157,  -- Action Bar 7: Lazy's click bar, no keys
}

-- The game's frame for each bar (Lib/KeyOrder.lua reads its fill direction).
local FRAME = {
  [SLOT.MAIN] = "MainActionBar", [SLOT.SHIFT] = "MultiBarBottomLeft", [SLOT.CTRL] = "MultiBarBottomRight",
  [SLOT.NUMBERS] = "MultiBarRight", [SLOT.ITEMS] = "MultiBar5", [SLOT.CLICKS] = "MultiBar6",
}

ns.ActionBars = {
  SLOT = SLOT,
  FRAME = FRAME,

  -- /lazy bars empties only what it fills: the keys this character's plan names (in every form), the
  -- racial keys and the click bar, so nothing from an older plan stays behind. Every other key is
  -- yours: what you put there stays. On the grid bars below, spots without a key (E S D F, the 6th
  -- column) are kept empty, so the bars stay a picture of the keyboard. An item on a key Lazy now fills
  -- (your potion on 4 from an older layout) moves to a free item key first. Set CLEAR_FIRST to false to
  -- empty nothing.
  CLEAR_FIRST = true,
  GRID_BARS = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.SHIFT, SLOT.CTRL, SLOT.NUMBERS },
  -- Your item bar. A spell Lazy put on one of its keys that's also here (or on another key it doesn't
  -- fill) is a duplicate from an older setup and gets taken off.
  ITEM_BARS = { SLOT.ITEMS },
  -- Where an item on a key Lazy now fills goes, first free button first: your Shift 1-5, then the
  -- click-only rooms (bar 8, bar 5).
  ITEM_ROOMS = { { start = SLOT.ITEMS, kind = "items" }, { start = 169, size = 12 }, { start = 37, size = 12 } },
  BAR_SIZE = 12,

  CLASSES = {}, -- filled by Classes/*.lua, keyed by class token (DRUID, WARRIOR, ...)
  RACES = {},   -- filled by Races/*.lua, keyed by upper-case race token (TAUREN, SCOURGE, ...)
  SPELLS = {},  -- filled by Spells/*.lua (generated from the game's data): every spell each class can learn

  -- What older versions of Lazy put on keys it no longer fills. Taken off once per character if it's
  -- still there and the key isn't Lazy's any more; anything else you put on those keys stays. Add an
  -- entry and raise RETIRED_VERSION when a key stops being Lazy's.
  -- The keyboard is for fighting (Erik): switching form or stance on purpose and the Hearthstone are
  -- clicks (the game's stance bar, your click-only room).
  RETIRED_VERSION = 1,
  RETIRED = {
    { bar = SLOT.CTRL, kind = "ctrl", keys = { "G" }, items = { [6948] = "Hearthstone" } },
  },
}
