-- Modules/ActionBars/ActionBars.lua: fills action bars from Classes/<Class>.lua for the current character.
local _, ns = ...

local AB = ns.ActionBars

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
  apply = function()
    local _, class = UnitClass("player")
    local plan = AB.CLASSES[class]
    if not plan then ns.Log.Print("no plan for class " .. tostring(class) .. " yet.") return end

    local book = ns.Spellbook.Scan()
    local missing = {}
    for start, list in pairs(plan) do
      for i, choices in ipairs(list) do place(book, start + i - 1, choices, missing) end
    end

    -- Racials: one candidate list per slot, the character only knows its own race's spell.
    for slot, choices in pairs(AB.RACIALS or {}) do
      local found = false
      for _, name in ipairs(choices) do
        if book[name] then place(book, slot, name, missing); found = true; break end
      end
      if not found then missing[#missing + 1] = "racial (slot " .. slot .. ")" end
    end

    for slot, itemID in pairs(AB.ITEMS) do placeItem(slot, itemID) end

    if #missing > 0 then
      ns.Log.Print("not learned yet (run /lazy again later): " .. table.concat(missing, ", "))
    end
  end,
})
