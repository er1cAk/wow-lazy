-- Modules/ActionBars/ActionBars.lua: fills action bars from Classes/<Class>.lua and Races/<Race>.lua
-- for the current character.
local _, ns = ...

local AB = ns.ActionBars
local report -- this run's status report (set in apply)
local placed = 0

-- A plan entry is a spell name, a list of fallbacks, or { normal = ..., stealth = ... }:
-- one key that casts `stealth` while stealthed (Prowl / Stealth) and `normal` otherwise.
local function placeStealthPair(book, slot, choices, missing)
  local normal, normalName = ns.Spellbook.FindFirst(book, choices.normal)
  local stealth, stealthName = ns.Spellbook.FindFirst(book, choices.stealth)
  if not normal then missing[#missing + 1] = normalName return end
  if not stealth then ns.ActionSlot.PlaceSpell(slot, normal) return end
  local index = ns.Macro.Ensure(normalName, ns.Macro.StealthBody(stealthName, normalName))
  placed = placed + 1
  if index then ns.ActionSlot.PlaceMacro(slot, index) else
    ns.ActionSlot.PlaceSpell(slot, normal)
    report:Warn("no free character macro slot for " .. normalName .. "/" .. stealthName)
  end
end

local errors = {}

-- Places the first known spell of `choices` on `slot`; records the preferred name if none is known.
-- Protected: one failing slot is reported and skipped, the rest still get filled.
local placeUnsafe
local function place(book, slot, choices, missing)
  local ok, err = pcall(placeUnsafe, book, slot, choices, missing)
  if not ok then errors[#errors + 1] = "slot " .. slot .. ": " .. tostring(err) end
end

placeUnsafe = function(book, slot, choices, missing)
  if type(choices) == "table" and choices.normal then return placeStealthPair(book, slot, choices, missing) end
  local entry, name = ns.Spellbook.FindFirst(book, choices)
  if entry then ns.ActionSlot.PlaceSpell(slot, entry); placed = placed + 1 else missing[#missing + 1] = name end
end

-- Turns on the bars Lazy uses (Action Bar 2, 3 and the right bar), on modern and Classic clients.
local function showBars()
  if Settings and Settings.SetValue then
    for _, key in ipairs({ "PROXY_SHOW_ACTIONBAR_2", "PROXY_SHOW_ACTIONBAR_3", "PROXY_SHOW_ACTIONBAR_4" }) do
      pcall(Settings.SetValue, key, true)
    end
  end
  if SetActionBarToggles and GetActionBarToggles then
    local _, _, _, left, always = GetActionBarToggles()
    SetActionBarToggles(true, true, true, left, always) -- bottom left, bottom right, right
    if MultiActionBar_Update then MultiActionBar_Update() end
  end
end

-- Which kind of bar a plan list belongs to (for the button order in Lib/KeyOrder.lua).
local function kindOf(start)
  local S = AB.SLOT
  if start == S.SHIFT or start == S.CTRL then return "mod" end
  if start == S.MODES then return "modes" end
  return "fight"
end

local function placeClass(book, missing)
  local class = ns.Player.Class()
  local plan = AB.CLASSES[class]
  if not plan then report:Warn("no action bar plan for class " .. tostring(class) .. " yet") return end
  for start, keys in pairs(plan) do
    local kind = kindOf(start)
    for key, choices in pairs(keys) do
      local button = ns.KeyOrder.Button(kind, key)
      if button then
        place(book, start + button - 1, choices, missing)
      else
        missing[#missing + 1] = ("%s: key %s isn't on the %s bar"):format(class, tostring(key), kind)
      end
    end
  end
end

-- Slot on the Modes bar for a racial key (V or B).
local function raceSlot(key)
  local button = ns.KeyOrder.Button("modes", key)
  return button and (AB.SLOT.MODES + button - 1)
end

-- Uses Races/<Race>.lua. If the race token has no file (e.g. Skyborne's real token differs),
-- tries every race's spells: a character only knows its own race's racials.
local function placeRace(book, missing)
  local race = ns.Player.Race()
  local plan = AB.RACES[race]
  if plan then
    for key, choices in pairs(plan) do
      local slot = raceSlot(key)
      if slot then place(book, slot, choices, missing) end
    end
    return
  end
  local taken = {}
  for _, other in pairs(AB.RACES) do
    for key, choices in pairs(other) do
      local slot = raceSlot(key)
      local entry = slot and not taken[slot] and ns.Spellbook.FindFirst(book, choices)
      if entry then ns.ActionSlot.PlaceSpell(slot, entry); taken[slot] = true; placed = placed + 1 end
    end
  end
  report:Warn("no race file for '" .. tostring(race) .. "'; add one in Modules/ActionBars/Races/")
end

-- Hides the game's stance bar (forms are on the Modes bar). A state driver keeps it hidden
-- even when you change form; it has to be set again after every reload, hence onLogin.
local function hideStanceBar()
  if not AB.HIDE_STANCE_BAR or InCombatLockdown() then return end
  for _, name in ipairs({ "StanceBar", "StanceBarFrame" }) do
    local bar = _G[name]
    if bar then RegisterStateDriver(bar, "visibility", "hide") end
  end
end

local function clearManaged()
  if not AB.CLEAR_FIRST then return end
  for _, first in ipairs(AB.MANAGED) do ns.ActionSlot.ClearRange(first, AB.BAR_SIZE) end
end

local function placeItems()
  for slot, itemID in pairs(AB.ITEMS) do
    local ok, err = pcall(ns.ActionSlot.PlaceItem, slot, itemID)
    if not ok then errors[#errors + 1] = "item " .. itemID .. ": " .. tostring(err) end
  end
end

ns.RegisterModule({
  name = "bars",
  order = 20,
  description = "action bars (this character)",
  onLogin = hideStanceBar,
  apply = function(r)
    report, placed, errors = r, 0, {}
    local book = ns.Spellbook.Scan()
    local missing = {}
    showBars()
    hideStanceBar()
    clearManaged()
    placeClass(book, missing)
    placeRace(book, missing)
    placeItems()
    report:Done(placed .. " spells placed")
    if #missing > 0 then report:Warn("not learned yet (run /lazy again later): " .. table.concat(missing, ", ")) end
    if #errors > 0 then report:Fail(#errors .. " slot(s) failed: " .. table.concat(errors, "; ")) end
  end,
})
