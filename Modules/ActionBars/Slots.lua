-- Modules/ActionBars/Slots.lua: first action slot of each bar (Classic numbering) and fixed items.
-- Loaded first in this module; creates the module's data table.
local _, ns = ...

local SLOT = {
  MAIN = 1,   -- main bar, no form
  FORM1 = 73, -- cat form / battle stance / rogue stealth
  FORM2 = 85, -- druid prowl / defensive stance
  FORM3 = 97, -- bear form / berserker stance
  BAR2 = 61,  -- Action Bar 2 (bottom left)
  BAR3 = 49,  -- Action Bar 3 (bottom right)
}

ns.ActionBars = {
  SLOT = SLOT,

  -- Bars LazyBars owns. /lazy bars empties them first, so nothing placed by hand
  -- (or by an older plan) is left behind as a duplicate. Your other bars are not touched.
  -- Set to false to keep whatever is already on them.
  CLEAR_FIRST = true,
  MANAGED = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.BAR2, SLOT.BAR3 },
  BAR_SIZE = 12,

  CLASSES = {}, -- filled by Classes/*.lua, keyed by class token (DRUID, WARRIOR, ...)
  RACES = {},   -- filled by Races/*.lua, keyed by upper-case race token (TAUREN, SCOURGE, ...)
  ITEMS = {     -- slot = itemID
    [SLOT.BAR3] = 6948, -- Hearthstone (Ctrl+G)
  },
}
