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

-- Empties a slot (whatever is on it goes back to nowhere, not to your spellbook or bags).
function ns.ActionSlot.Clear(slot)
  if HasAction(slot) then
    ClearCursor()
    PickupAction(slot)
    ClearCursor()
  end
end

-- Empties `count` slots starting at `first`.
function ns.ActionSlot.ClearRange(first, count)
  for slot = first, first + count - 1 do ns.ActionSlot.Clear(slot) end
end

-- Puts a macro (by index) on a slot.
function ns.ActionSlot.PlaceMacro(slot, macroIndex)
  ClearCursor()
  PickupMacro(macroIndex)
  PlaceAction(slot)
  ClearCursor()
end

-- The modern client moved PickupItem into C_Item; Classic still has the global.
local pickupItem = (C_Item and C_Item.PickupItem) or PickupItem

-- Returns true if the item was in your bags and got placed.
function ns.ActionSlot.PlaceItem(slot, itemID)
  ClearCursor()
  if not pickupItem then return false end
  pickupItem(itemID)
  local placed = CursorHasItem()
  if placed then PlaceAction(slot) end
  ClearCursor()
  return placed
end
