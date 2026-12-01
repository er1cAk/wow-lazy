-- Modules/ActionBars/Slots.lua: which action slots each bar uses (Classic numbering) and fixed items.
-- Loaded first in this module; creates the module's data table.
--
-- Four bars, one per keyboard layer, stacked on screen in the same order:
--   MODES  (top)     1 2 3 V B          forms / stances / auras / aspects / totems / pets, racials
--   CTRL             Ctrl + Q W R T G   travel, buffs, food, Hearthstone
--   SHIFT            Shift + Q W R T G  heal, defend, control
--   FIGHT  (bottom)  Q W R T A G Z X C  the rotation; swaps with form or stance (FORM1-3)
--   Item bars, either side of Fight: left 4 5 + Shift Z X C V, right Ctrl Z X C V. Yours, never touched.
-- Buttons sit in keyboard order (Lib/KeyOrder.lua); class files name the key directly.
local _, ns = ...

local SLOT = {
  MAIN = 1,    -- fight bar, no form (caster / no stance)
  FORM1 = 73,  -- fight bar in cat form / battle stance / rogue stealth
  FORM2 = 85,  -- fight bar while prowling / defensive stance (only if the client swaps for it)
  FORM3 = 97,  -- fight bar in bear form / berserker stance
  SHIFT = 61,  -- Action Bar 2 (bottom left)
  CTRL = 49,   -- Action Bar 3 (bottom right)
  MODES = 25,  -- Action Bar 4 (right bar), turned horizontal by the Edit Mode layout
  ITEMS_RIGHT = 37,  -- Action Bar 5, everyday items: YOURS. Keys bound, /lazy never fills or clears it.
  ITEMS_LEFT = 145,  -- Action Bar 6, combat items: YOURS, same.
}

ns.ActionBars = {
  SLOT = SLOT,

  -- Bars Lazy owns. /lazy bars empties them first, so nothing placed by hand
  -- (or by an older plan) is left behind as a duplicate. Your other bars are not touched.
  -- Set to false to keep whatever is already on them.
  CLEAR_FIRST = true,
  MANAGED = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.SHIFT, SLOT.CTRL, SLOT.MODES },
  BAR_SIZE = 12,

  -- Forms and stances live on the Modes bar (keys 1 2 3), so the game's own stance bar is a duplicate.
  HIDE_STANCE_BAR = true,

  CLASSES = {}, -- filled by Classes/*.lua, keyed by class token (DRUID, WARRIOR, ...)
  RACES = {},   -- filled by Races/*.lua, keyed by upper-case race token (TAUREN, SCOURGE, ...)
  LEVELS = {},  -- filled by Levels/*.lua: spell name = level learned (or "talent"), for the not-learned list
  ITEMS = {     -- slot = itemID
    [SLOT.CTRL + 4] = 6948, -- Hearthstone (Ctrl+G, 5th button)
  },
}
