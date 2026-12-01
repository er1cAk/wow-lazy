-- Modules/ActionBars.lua: fills action bars from Classes/<class>.lua for the current character.
local _, ns = ...

local function place(book, slot, choices, missing)
  if type(choices) == "string" then choices = { choices } end
  for _, name in ipairs(choices) do
    local entry = book[name]
    if entry then
      ClearCursor()
      ns.Spellbook.Pickup(entry)
      PlaceAction(slot)
      ClearCursor()
      return
    end
  end
  missing[#missing + 1] = choices[1]
end

local function placeItem(slot, itemID)
  ClearCursor()
  PickupItem(itemID)
  if CursorHasItem() then PlaceAction(slot) end
  ClearCursor()
end

ns.RegisterModule({
  name = "bars",
  order = 20,
  description = "action bars (this character)",
  run = function()
    local _, class = UnitClass("player")
    local plan = ns.CLASSES[class]
    if not plan then ns.Print("no plan for class " .. tostring(class) .. " yet.") return end

    local book = ns.Spellbook.Scan()
    local missing = {}
    for start, list in pairs(plan) do
      for i, choices in ipairs(list) do place(book, start + i - 1, choices, missing) end
    end
    for slot, itemID in pairs(ns.ITEMS) do placeItem(slot, itemID) end

    if #missing > 0 then
      ns.Print("not learned yet (run /lazy again later): " .. table.concat(missing, ", "))
    end
  end,
})
