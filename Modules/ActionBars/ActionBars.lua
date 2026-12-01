-- Modules/ActionBars/ActionBars.lua: fills action bars from Classes/<Class>.lua and Races/<Race>.lua
-- for the current character.
local _, ns = ...

local AB = ns.ActionBars

-- Places the first known spell of `choices` on `slot`; records the preferred name if none is known.
local function place(book, slot, choices, missing)
  local entry, name = ns.Spellbook.FindFirst(book, choices)
  if entry then ns.ActionSlot.PlaceSpell(slot, entry) else missing[#missing + 1] = name end
end

local function placeClass(book, missing)
  local class = ns.Player.Class()
  local plan = AB.CLASSES[class]
  if not plan then ns.Log.Print("no action bar plan for class " .. tostring(class) .. " yet.") return end
  for start, list in pairs(plan) do
    for i, choices in ipairs(list) do place(book, start + i - 1, choices, missing) end
  end
end

-- Uses Races/<Race>.lua. If the race token has no file (e.g. Skyborne's real token differs),
-- tries every race's spells: a character only knows its own race's racials.
local function placeRace(book, missing)
  local race = ns.Player.Race()
  local plan = AB.RACES[race]
  if plan then
    for slot, choices in pairs(plan) do place(book, slot, choices, missing) end
    return
  end
  local placed = {}
  for _, other in pairs(AB.RACES) do
    for slot, choices in pairs(other) do
      local entry = not placed[slot] and ns.Spellbook.FindFirst(book, choices)
      if entry then ns.ActionSlot.PlaceSpell(slot, entry); placed[slot] = true end
    end
  end
  ns.Log.Print("no race file for '" .. tostring(race) .. "'; add one in Modules/ActionBars/Races/.")
end

local function clearManaged()
  if not AB.CLEAR_FIRST then return end
  for _, first in ipairs(AB.MANAGED) do ns.ActionSlot.ClearRange(first, AB.BAR_SIZE) end
end

local function placeItems()
  for slot, itemID in pairs(AB.ITEMS) do ns.ActionSlot.PlaceItem(slot, itemID) end
end

ns.RegisterModule({
  name = "bars",
  order = 20,
  description = "action bars (this character)",
  apply = function()
    local book = ns.Spellbook.Scan()
    local missing = {}
    clearManaged()
    placeClass(book, missing)
    placeRace(book, missing)
    placeItems()
    if #missing > 0 then
      ns.Log.Print("not learned yet (run /lazy again later): " .. table.concat(missing, ", "))
    end
  end,
})
