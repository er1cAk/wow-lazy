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

    -- Racials: look up Races/<Race>.lua by race token. If the token isn't known
    -- (e.g. Skyborne's real token differs), try every race's spells; only your own are known.
    local _, raceFile = UnitRace("player")
    local racePlan = AB.RACES[(raceFile or ""):upper()]
    if racePlan then
      for slot, choices in pairs(racePlan) do place(book, slot, choices, missing) end
    else
      local placed = {}
      for _, plan2 in pairs(AB.RACES) do
        for slot, choices in pairs(plan2) do
          if not placed[slot] then
            local probe = {}
            place(book, slot, choices, probe)
            if #probe == 0 then placed[slot] = true end
          end
        end
      end
      ns.Log.Print("no race file for '" .. tostring(raceFile) .. "'; add Races/" .. tostring(raceFile) .. ".lua")
    end

    for slot, itemID in pairs(AB.ITEMS) do placeItem(slot, itemID) end

    if #missing > 0 then
      ns.Log.Print("not learned yet (run /lazy again later): " .. table.concat(missing, ", "))
    end
  end,
})
