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

-- Turns on Action Bars 2 to 8; the Edit Mode layout decides which of them show. Only one way, never
-- both: the game's settings send the whole bar mask at once, and a second, direct call right after
-- would read the old mask (the server hasn't answered yet) and switch bars off again.
local function showBars()
  if Settings and Settings.SetValue then
    local ok = true
    for bar = 2, 8 do
      ok = pcall(Settings.SetValue, "PROXY_SHOW_ACTIONBAR_" .. bar, true) and ok
    end
    if ok then return end
  end
  if SetActionBarToggles and GetActionBarToggles then
    -- Modern clients: one value per bar 2-8. Classic: bars 2-5, then "always show buttons".
    local toggles = { GetActionBarToggles() }
    local bars = select("#", GetActionBarToggles()) >= 7 and 7 or 4
    for i = 1, bars do toggles[i] = true end -- Classic: "always show" stays as it is
    SetActionBarToggles(unpack(toggles))
    if MultiActionBar_Update then MultiActionBar_Update() end
  end
end

-- Which kind of bar a plan list belongs to (for the button positions in Lib/KeyOrder.lua).
local function kindOf(start)
  local S = AB.SLOT
  if start == S.SHIFT or start == S.CTRL then return "mod" end
  if start == S.MODES then return "numbers" end
  return "fight"
end

-- Slot of `key` on the bar starting at `start`, or nil if the key has no button there.
local function slotFor(start, kind, key)
  local button = ns.KeyOrder.Button(kind, key, AB.FRAME[start] or AB.FRAME[AB.SLOT.MAIN])
  return button and (start + button - 1)
end

-- The bottom-row Fight keys (Z X C) sit on their own bar, which the game doesn't swap for forms the way
-- it swaps the main bar. Where a key's spell is the same in every form it's placed as a spell; where it
-- differs, one character macro ("Lazy Key X") picks it by form: [bonusbar:N] is the form's own bar.
local BONUS = { [AB.SLOT.FORM1] = 1, [AB.SLOT.FORM2] = 2, [AB.SLOT.FORM3] = 3 }

local function placeBottomKey(book, plan, key, missing)
  local slot = slotFor(AB.SLOT.BOTTOM, "bottom", key)
  local branches = {} -- forms first, the no-form plan (the macro's default) last
  for start, keys in pairs(plan) do
    if start == AB.SLOT.MAIN or BONUS[start] then
      local b, choices = { bonus = BONUS[start] }, keys[key]
      if type(choices) == "table" and choices.normal then
        local entry, name = ns.Spellbook.FindFirst(book, choices.normal)
        local stealthEntry, stealthName = ns.Spellbook.FindFirst(book, choices.stealth)
        if entry then b.entry, b.name, b.stealth = entry, name, stealthEntry and stealthName or nil
        else missing[#missing + 1] = name end
      elseif choices then
        local entry, name = ns.Spellbook.FindFirst(book, choices)
        if entry then b.entry, b.name = entry, name else missing[#missing + 1] = name end
      end
      branches[#branches + 1] = b
    end
  end
  table.sort(branches, function(a, b) return (a.bonus or 99) < (b.bonus or 99) end)

  local default = branches[#branches].bonus == nil and branches[#branches] or nil
  local first, same = nil, true
  for _, b in ipairs(branches) do
    first = first or b.entry
    if not b.name or b.stealth or b.name ~= branches[1].name then same = false end
  end
  if not first then return end
  if same then ns.ActionSlot.PlaceSpell(slot, first); placed = placed + 1 return end

  -- Forms that cast the same spell share one clause ([bonusbar:1/2] Bloodrage); a form that casts what
  -- the no-form default casts needs no clause; a form with nothing gets an empty clause, so the default
  -- doesn't fire there.
  local clauses, groups, order = {}, {}, {}
  for _, b in ipairs(branches) do
    if b.bonus then
      local same = default and b.name == default.name and b.stealth == default.stealth
      if b.name and not same or (not b.name and default) then
        local id = (b.name or "") .. "|" .. (b.stealth or "")
        if not groups[id] then groups[id] = { b = b, bars = {} }; order[#order + 1] = id end
        table.insert(groups[id].bars, b.bonus)
      end
    end
  end
  for _, id in ipairs(order) do
    local g = groups[id]
    local cond = "bonusbar:" .. table.concat(g.bars, "/")
    if g.b.stealth then clauses[#clauses + 1] = "[" .. cond .. ",stealth] " .. g.b.stealth end
    clauses[#clauses + 1] = "[" .. cond .. "] " .. (g.b.name or "")
  end
  if default then
    if default.stealth then clauses[#clauses + 1] = "[stealth] " .. default.stealth end
    if default.name then clauses[#clauses + 1] = default.name end
  end
  local index = ns.Macro.Ensure("Key " .. key, "#showtooltip\n/cast " .. table.concat(clauses, "; "))
  placed = placed + 1
  if index then ns.ActionSlot.PlaceMacro(slot, index) else
    ns.ActionSlot.PlaceSpell(slot, (default and default.entry) or first)
    report:Warn("no free character macro slot for the " .. key .. " key; it casts one spell in every form")
  end
end

local function placeClass(book, missing)
  local class = ns.Player.Class()
  local plan = AB.CLASSES[class]
  if not plan then report:Warn("no action bar plan for class " .. tostring(class) .. " yet") return end
  local bottomKeys = {}
  for start, keys in pairs(plan) do
    local kind = kindOf(start)
    for key, choices in pairs(keys) do
      local slot = slotFor(start, kind, key)
      if slot then
        place(book, slot, choices, missing)
      elseif kind == "fight" and ns.KeyOrder.Button("bottom", key) then
        bottomKeys[key] = true
      else
        missing[#missing + 1] = ("%s: key %s isn't on the %s bar"):format(class, tostring(key), kind)
      end
    end
  end
  for key in pairs(bottomKeys) do
    local ok, err = pcall(placeBottomKey, book, plan, key, missing)
    if not ok then errors[#errors + 1] = "key " .. key .. ": " .. tostring(err) end
  end
end

-- Slot of a racial key (V or B) on the plain bottom row.
local function raceSlot(key)
  return slotFor(AB.SLOT.BOTTOM, "bottom", key)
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

-- Hides the game's stance bar (forms are on the number row, 1 2 3). A state driver keeps it hidden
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
  for start, keys in pairs(AB.MANAGED_KEYS) do
    for _, key in ipairs(keys) do
      local slot = slotFor(start, kindOf(start), key)
      if slot then ns.ActionSlot.Clear(slot) end
    end
  end
end

local function placeItems()
  for _, it in ipairs(AB.ITEMS) do
    local slot = slotFor(it.bar, it.kind, it.key)
    local ok, err = pcall(ns.ActionSlot.PlaceItem, slot, it.item)
    if not ok then errors[#errors + 1] = "item " .. it.item .. ": " .. tostring(err) end
  end
end

-- Whether this character's race can ever learn a spell (some are race-only, e.g. priest racials).
local function raceCanLearn(info)
  local id = ns.Player.RaceID()
  if not (info and info.races and id and bit) then return true end
  local mask = id <= 32 and info.races[1] or info.races[2]
  return bit.band(mask, bit.lshift(1, (id - 1) % 32)) ~= 0
end

-- "Shred - level 20" lines for the spells you don't have yet: each once, soonest first, then talents,
-- then the rest. Spells your race can never learn are left out. Data: Spells/<Class>.lua.
local function notLearned(missing)
  local spells = AB.SPELLS[ns.Player.Class()] or {}
  local seen, list = {}, {}
  for _, name in ipairs(missing) do
    local info = spells[name]
    if not seen[name] and raceCanLearn(info) then
      seen[name] = true
      list[#list + 1] = { name = name, level = info and info.level, talent = info and info.talent }
    end
  end
  local function rank(e) return e.level or (e.talent and 1000 or 2000) end
  table.sort(list, function(a, b)
    if rank(a) ~= rank(b) then return rank(a) < rank(b) end
    return a.name < b.name
  end)
  local lines = {}
  for i, e in ipairs(list) do
    local when = e.level and ("level " .. e.level .. (e.talent and ", talent" or "")) or (e.talent and "talent")
    lines[i] = when and (e.name .. " - " .. when) or e.name
  end
  return lines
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
    local lines = notLearned(missing)
    if #lines > 0 then report:Warn(#lines .. " not learned yet (run /lazy again when you learn them)", lines) end
    if #errors > 0 then report:Fail(#errors .. " slot(s) failed: " .. table.concat(errors, "; ")) end
  end,
})
