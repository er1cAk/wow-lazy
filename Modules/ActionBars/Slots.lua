-- Modules/ActionBars/Slots.lua: which action slots each bar uses (Classic numbering) and fixed items.
-- Loaded first in this module; creates the module's data table.
--
-- Strict keyboard layout (Lib/KeyOrder.lua has the picture): one small keyboard per layer, side by side
-- (Shift | plain | Ctrl), every key at its own spot.
--   MODES   plain number row    1 2 3 (forms / stances / auras ...), 4 5 your potions
--   MAIN    plain top + home    Q W R T, A G; the game swaps it for forms and stances (FORM1-3)
--   BOTTOM  plain bottom row    Z X C (fight), V B (racials)
--   SHIFT / CTRL                Q W R T, G for each layer
--   ITEMS_SHIFT / ITEMS_CTRL    Shift / Ctrl Z X C V: YOUR items, never filled or cleared by Lazy
--   bar 8 (slots 169-180)       click-only room for YOUR items, no keys, never touched by Lazy
local _, ns = ...

local SLOT = {
  MAIN = 1,    -- main bar, plain top + home rows, no form (caster / no stance)
  FORM1 = 73,  -- the main bar in cat form / battle stance / rogue stealth
  FORM2 = 85,  -- ... defensive stance (and druid prowl, only if the client swaps for it)
  FORM3 = 97,  -- ... bear form / berserker stance
  SHIFT = 61,  -- Action Bar 2: Shift top + home rows
  CTRL = 49,   -- Action Bar 3: Ctrl top + home rows
  MODES = 25,  -- Action Bar 4: plain number row
  BOTTOM = 157, -- Action Bar 7: plain bottom row
  ITEMS_CTRL = 37,   -- Action Bar 5: Ctrl bottom row, everyday items: YOURS
  ITEMS_SHIFT = 145, -- Action Bar 6: Shift bottom row, combat items: YOURS
}

-- The game's frame for each bar (Lib/KeyOrder.lua reads its fill direction).
local FRAME = {
  [SLOT.MAIN] = "MainActionBar", [SLOT.SHIFT] = "MultiBarBottomLeft", [SLOT.CTRL] = "MultiBarBottomRight",
  [SLOT.MODES] = "MultiBarRight", [SLOT.BOTTOM] = "MultiBar6",
  [SLOT.ITEMS_CTRL] = "MultiBarLeft", [SLOT.ITEMS_SHIFT] = "MultiBar5",
}

ns.ActionBars = {
  SLOT = SLOT,
  FRAME = FRAME,

  -- Bars Lazy owns. /lazy bars empties them first, so nothing placed by hand (or by an older plan) is
  -- left behind as a duplicate. On the number row only Lazy's keys are emptied: 4 and 5 are yours.
  -- Set CLEAR_FIRST to false to keep whatever is already on them.
  CLEAR_FIRST = true,
  MANAGED = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.SHIFT, SLOT.CTRL, SLOT.BOTTOM },
  MANAGED_KEYS = { [SLOT.MODES] = { "1", "2", "3" } },
  BAR_SIZE = 12,

  -- Forms and stances live on the number row (keys 1 2 3), so the game's own stance bar is a duplicate.
  HIDE_STANCE_BAR = true,

  CLASSES = {}, -- filled by Classes/*.lua, keyed by class token (DRUID, WARRIOR, ...)
  RACES = {},   -- filled by Races/*.lua, keyed by upper-case race token (TAUREN, SCOURGE, ...)
  SPELLS = {},  -- filled by Spells/*.lua (generated from the game's data): every spell each class can learn
  ITEMS = {     -- items Lazy places: bar, key, itemID
    { bar = SLOT.CTRL, kind = "mod", key = "G", item = 6948 }, -- Hearthstone (Ctrl+G)
  },
}
