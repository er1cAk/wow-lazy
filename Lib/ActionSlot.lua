-- Lib/ActionSlot.lua: put a spell or an item onto an action bar slot.
local _, ns = ...

ns.ActionSlot = {}

-- entry: a Spellbook entry (from Spellbook.Scan / FindFirst).
function ns.ActionSlot.PlaceSpell(slot, entry)
  ClearCursor()
  ns.Spellbook.Pickup(entry)
  PlaceAction(slot)
  ClearCursor()
end

-- Returns true if the item was in your bags and got placed.
function ns.ActionSlot.PlaceItem(slot, itemID)
  ClearCursor()
  PickupItem(itemID)
  local placed = CursorHasItem()
  if placed then PlaceAction(slot) end
  ClearCursor()
  return placed
end
