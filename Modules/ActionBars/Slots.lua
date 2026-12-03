-- Modules/ActionBars/Slots.lua: which action slots each bar uses (Classic numbering) and fixed items.
-- Loaded first in this module; creates the module's data table.
--
-- Strict keyboard layout (Lib/KeyOrder.lua has the picture): one small keyboard per layer, side by side
-- (Shift | plain | Ctrl), every key at its own spot.
--   MODES   plain number row    1 2 3 (auras / aspects / totems / pets; a form only from caster form), 4 5 your potions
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

  -- /lazy bars empties only what it fills: the keys this character's plan names (in every form) and the
  -- racial keys, so nothing from an older plan stays behind. Every other key is yours: what
  -- you put there stays. On the grid bars below, spots without a key (E S D F, the 6th column) are kept
  -- empty, so the bars stay a picture of the keyboard. Set CLEAR_FIRST to false to empty nothing.
  CLEAR_FIRST = true,
  GRID_BARS = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.SHIFT, SLOT.CTRL, SLOT.BOTTOM, SLOT.MODES },
  -- Your item bars. A spell Lazy put on one of its keys that's also here (or on another key it doesn't
  -- fill) is a duplicate from an older setup and gets taken off.
  ITEM_BARS = { SLOT.ITEMS_SHIFT, SLOT.ITEMS_CTRL },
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
    { bar = SLOT.CTRL, kind = "mod", keys = { "G" }, items = { [6948] = "Hearthstone" } },
    { bar = SLOT.MODES, kind = "numbers", keys = { "1", "2", "3" }, spells = {
      "Battle Stance", "Defensive Stance", "Berserker Stance", "Cat Form", "Bear Form", "Dire Bear Form",
      "Moonkin Form", "Travel Form", "Aquatic Form", "Shadowform", "Stealth", "Aspect of the Cheetah",
    } },
  },
}
