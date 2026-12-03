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

-- Action slots a key binding presses: "ACTIONBUTTON7" -> 7 and the same button on the form and stance
-- bars (79, 91, 103, 115), "MULTIACTIONBAR6BUTTON1" -> 157. Empty for anything that isn't a bar button.
local MULTIBAR_PAGE = { 6, 5, 3, 4, 13, 14, 15 } -- MULTIACTIONBAR1..7 (bottom left, bottom right, right, left, 6, 7, 8)
function ns.ActionSlot.ForBinding(action)
  local n = tonumber(action:match("^ACTIONBUTTON(%d+)$") or "")
  if n then return { n, 72 + n, 84 + n, 96 + n, 108 + n } end
  local bar, button = action:match("^MULTIACTIONBAR(%d+)BUTTON(%d+)$")
  local page = bar and MULTIBAR_PAGE[tonumber(bar)]
  if page then return { (page - 1) * 12 + tonumber(button) } end
  return {}
end

-- Whether any of the slots a binding presses holds something.
function ns.ActionSlot.BindingHasAction(action)
  for _, slot in ipairs(ns.ActionSlot.ForBinding(action)) do
    if HasAction(slot) then return true end
  end
  return false
end

-- Name of the spell on a slot, or nil if it holds no spell (empty, an item, a macro).
function ns.ActionSlot.SpellName(slot)
  local kind, id = GetActionInfo(slot)
  if kind ~= "spell" or not id then return nil end
  if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
  return GetSpellInfo and (GetSpellInfo(id)) or nil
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

-- Item ID on a slot, or nil when it holds something else (or nothing).
function ns.ActionSlot.ItemID(slot)
  local kind, id = GetActionInfo(slot)
  return kind == "item" and id or nil
end

-- An item's name, or "item <id>" while the game hasn't loaded it.
function ns.ActionSlot.ItemName(itemID)
  local name = (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(itemID))
    or (GetItemInfo and (GetItemInfo(itemID)))
  return name or ("item " .. tostring(itemID))
end

function ns.ActionSlot.IsEmpty(slot)
  return not HasAction(slot)
end

-- Moves what's on one slot to another, empty one.
function ns.ActionSlot.Move(from, to)
  ClearCursor()
  PickupAction(from)
  PlaceAction(to)
  ClearCursor()
end
