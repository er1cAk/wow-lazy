-- Modules/ActionBars/ActionBars.lua: fills action bars from Classes/<Class>.lua and Races/<Race>.lua
-- for the current character.
local _, ns = ...

local AB = ns.ActionBars
local Macros = AB.Macros
local report -- this run's status report (set in apply)
local placed = 0
local errors = {}
local made = {} -- macro text -> macro index, this run: keys with the same text share one macro

-- Places a macro (or, if there's no free macro slot or the text is too long, its first spell).
local function placeMacro(slot, name, body, fallback, what)
  if #body > 255 then
    ns.ActionSlot.PlaceSpell(slot, fallback)
    report:Warn(what .. ": the macro would be longer than 255 characters; it casts one spell")
  else
    local index = made[body] or ns.Macro.Ensure(name, body)
    if index then
      made[body] = index
      ns.ActionSlot.PlaceMacro(slot, index)
    else
      ns.ActionSlot.PlaceSpell(slot, fallback)
      report:Warn("no free character macro slot for " .. what .. "; it casts one spell")
    end
  end
  placed = placed + 1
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
  if start == S.SHIFT then return "shift" end
  if start == S.CTRL then return "ctrl" end
  if start == S.NUMBERS then return "numbers" end
  if start == S.ITEMS then return "items" end
  return "fight"
end

local function isLayer(kind) return kind == "shift" or kind == "ctrl" end

-- Slot of `key` on the bar starting at `start`, or nil if the key has no button there.
local function slotFor(start, kind, key)
  local button = ns.KeyOrder.Button(kind, key, AB.FRAME[start] or AB.FRAME[AB.SLOT.MAIN])
  return button and (start + button - 1)
end

-- Keys on bars the game doesn't swap for forms (the number row 1-5, and Shift / Ctrl keys a class gives
-- a form's own spell) can still change with the form. Where a key does the same in every form it's
-- placed once; where it differs, one character macro picks by form: [bonusbar:N] is the form's own bar.
local BONUS = { [AB.SLOT.FORM1] = 1, [AB.SLOT.FORM2] = 2, [AB.SLOT.FORM3] = 3 }
local LAYER = { [AB.SLOT.SHIFT] = "Shift ", [AB.SLOT.CTRL] = "Ctrl " }
local FORM_TAG = { [AB.SLOT.FORM1] = " f1", [AB.SLOT.FORM2] = " f2", [AB.SLOT.FORM3] = " f3" }

-- Macro name for a key: "Key W", "Key W f1" (Cat / Battle Stance bar), "Key Shift Q", "Key 1".
local function macroName(start, key)
  return "Key " .. (LAYER[start] or "") .. key .. (FORM_TAG[start] or "")
end

-- `extra` is an optional spell cast after the key's own spells in the same press: the race's burst
-- racial on 2 ({ name, entry }).
local function placeResolved(slot, name, what, list, extra)
  if #list == 0 then
    if extra then ns.ActionSlot.PlaceSpell(slot, extra.entry); placed = placed + 1 end
    return
  end
  if #list == 1 and not list[1].pre and not extra then
    local simple = Macros.Simple(list[1].r)
    if simple then ns.ActionSlot.PlaceSpell(slot, simple); placed = placed + 1 return end
  end
  local body = Macros.Body(list, extra and { "/cast " .. extra.name })
  placeMacro(slot, name, body, list[1].r.lines[1][1].entry, what)
end

-- One plan entry on one slot.
local function placeEntry(book, slot, entry, missing, name, what, extra)
  local r = Macros.Resolve(book, entry, missing)
  placeResolved(slot, name, what, r and { { r = r } } or {}, extra)
end

-- Places one key from its branches: { bonus = 1-3, r = resolved entry } per form, and
-- { r = ... } without bonus for no form. Forms that do what no form does need nothing of their own.
local function placeByForm(slot, name, what, branches, extra)
  local default
  for _, b in ipairs(branches) do if not b.bonus then default = b end end
  local defaultKey = default and Macros.Key(default.r)
  local groups, order, differing = {}, {}, {}
  table.sort(branches, function(a, b) return (a.bonus or 99) < (b.bonus or 99) end)
  for _, b in ipairs(branches) do
    if b.bonus then
      local k = Macros.Key(b.r)
      if not (default and k == defaultKey) then
        differing[#differing + 1] = b.bonus
        if b.r then
          if not groups[k] then groups[k] = { r = b.r, bars = {} }; order[#order + 1] = k end
          table.insert(groups[k].bars, b.bonus)
        end
      end
    end
  end
  local list = {}
  if #order == 1 and not default and #differing == #groups[order[1]].bars then
    list[1] = { r = groups[order[1]].r } -- every form does the same and there's no plan for no form
  else
    for _, k in ipairs(order) do
      list[#list + 1] = { pre = "bonusbar:" .. table.concat(groups[k].bars, "/"), r = groups[k].r }
    end
    if default and default.r then
      local pre = #differing > 0 and ("nobonusbar:" .. table.concat(differing, "/")) or nil
      list[#list + 1] = { pre = pre, r = default.r }
    end
  end
  placeResolved(slot, name, what, list, extra)
end

-- Number row: the key's entry in each Fight plan (no form and every form bar).
local function placeNumberKey(book, plan, key, missing, extra)
  local branches = {}
  for start, keys in pairs(plan) do
    if start == AB.SLOT.MAIN or BONUS[start] then
      branches[#branches + 1] = { bonus = BONUS[start], r = Macros.Resolve(book, keys[key], missing) }
    end
  end
  placeByForm(slotFor(AB.SLOT.NUMBERS, "numbers", key), "Key " .. key, key, branches, extra)
end

-- Shift / Ctrl key with a form's own entry ([S.FORM3] = { Q = "Frenzied Regeneration" } in the Shift
-- plan). Every form the class has keeps the shared entry unless it names its own; a form spell you
-- haven't learned yet falls back to the shared one.
local function placeModKey(book, plan, start, key, missing)
  local shared = plan[start]
  local forms = {}
  for s in pairs(plan) do if BONUS[s] then forms[s] = true end end
  for s in pairs(shared) do if BONUS[s] then forms[s] = true end end
  local branches = {}
  for s in pairs(forms) do
    local own = shared[s] and shared[s][key]
    local r = Macros.Resolve(book, own, missing) or Macros.Resolve(book, shared[key], {})
    branches[#branches + 1] = { bonus = BONUS[s], r = r }
  end
  branches[#branches + 1] = { r = Macros.Resolve(book, shared[key], missing) }
  placeByForm(slotFor(start, kindOf(start), key), macroName(start, key), LAYER[start] .. key, branches)
end

local function placeClass(book, missing, burst)
  local class = ns.Player.Class()
  local plan = AB.CLASSES[class]
  if not plan then report:Warn("no action bar plan for class " .. tostring(class) .. " yet") return end
  local numberKeys, modKeys = {}, {}
  for start, keys in pairs(plan) do
    if type(start) == "number" and start ~= AB.SLOT.CLICKS then
      local kind = kindOf(start)
      -- Shift / Ctrl keys that name a form's own entry ([S.FORM1] = { ... } inside the plan).
      local formKeys = {}
      for form, own in pairs(keys) do
        if type(form) == "number" then
          if isLayer(kind) and BONUS[form] then
            for key in pairs(own) do formKeys[key] = true end
          else
            errors[#errors + 1] = ("%s: a form table only works inside the Shift or Ctrl plan, as S.FORM1-3"):format(class)
          end
        end
      end
      for key in pairs(formKeys) do
        if slotFor(start, kind, key) then modKeys[#modKeys + 1] = { start, key }
        else missing[#missing + 1] = ("%s: key %s isn't on the %s bar"):format(class, tostring(key), kind) end
      end
      for key, entry in pairs(keys) do
        if type(key) == "string" and not formKeys[key] then
          local slot = slotFor(start, kind, key)
          if slot then
            local ok, err = pcall(placeEntry, book, slot, entry, missing, macroName(start, key), (LAYER[start] or "") .. key)
            if not ok then errors[#errors + 1] = "key " .. key .. ": " .. tostring(err) end
          elseif kind == "fight" and ns.KeyOrder.Button("numbers", key) then
            numberKeys[key] = true
          else
            missing[#missing + 1] = ("%s: key %s isn't on the %s bar"):format(class, tostring(key), kind)
          end
        end
      end
    end
  end
  if burst then numberKeys["2"] = true end
  for key in pairs(numberKeys) do
    local ok, err = pcall(placeNumberKey, book, plan, key, missing, key == "2" and burst or nil)
    if not ok then errors[#errors + 1] = "key " .. key .. ": " .. tostring(err) end
  end
  for _, mk in ipairs(modKeys) do
    local ok, err = pcall(placeModKey, book, plan, mk[1], mk[2], missing)
    if not ok then errors[#errors + 1] = "key " .. mk[2] .. ": " .. tostring(err) end
  end
end

-- Slot of a plain number key (4: the racial, 5: a warlock's burst racial).
local function numberSlot(key)
  return slotFor(AB.SLOT.NUMBERS, "numbers", key)
end

-- The race file(s) to use: Races/<Race>.lua, or every race's if the token has no file (e.g. Skyborne's
-- real token differs): a character only knows its own race's racials.
local function racePlans()
  local plan = AB.RACES[ns.Player.Race()]
  if plan then return { plan }, true end
  local all = {}
  for _, other in pairs(AB.RACES) do all[#all + 1] = other end
  return all, false
end

-- The race's burst racial (Blood Fury, Berserking, ...) if this character knows it: { name, entry }.
local function burstRacial(book)
  for _, plan in ipairs((racePlans())) do
    local entry, name = Macros.Choose(book, plan.burst)
    if entry then return { name = name, entry = entry } end
  end
end

-- The combat racial on 4. A class that keeps 2 for something else (BURST = false in its file) gets the
-- burst racial on 5 instead. The utility racial (Perception, Find Treasure...) goes on the click bar.
local function placeRace(book, missing, burstOnFive)
  local plans, found = racePlans()
  local four, five = numberSlot("4"), numberSlot("5")
  local done = false
  for _, plan in ipairs(plans) do
    local r = not done and Macros.Resolve(book, plan.combat, found and missing or nil)
    if r then placeResolved(four, "Key 4", "4", { { r = r } }); done = true end
  end
  if burstOnFive then ns.ActionSlot.PlaceSpell(five, burstOnFive.entry); placed = placed + 1 end
  if not found then report:Warn("no race file for '" .. tostring(ns.Player.Race()) .. "'; add one in Modules/ActionBars/Races/") end
end

-- The click bar: the class's CLICKS list in order, then the race's utility racial. No keys.
local function placeClicks(book, missing)
  local plan = AB.CLASSES[ns.Player.Class()] or {}
  local entries = {}
  for _, entry in ipairs(plan[AB.SLOT.CLICKS] or {}) do entries[#entries + 1] = { entry = entry, missing = missing } end
  local plans, found = racePlans()
  for _, race in ipairs(plans) do
    if race.utility then entries[#entries + 1] = { entry = race.utility, missing = found and missing or nil } end
  end
  local button = 0
  for _, e in ipairs(entries) do
    local r = button < AB.BAR_SIZE and Macros.Resolve(book, e.entry, e.missing)
    if r then
      local slot = AB.SLOT.CLICKS + button
      button = button + 1
      placeResolved(slot, "Click " .. button, "click " .. button, { { r = r } })
    end
  end
end

-- Every slot Lazy fills on this character: each key the class plan names, in every form (form tables
-- on Shift / Ctrl included), the racial keys and the whole click bar. Every other key is yours.
local function ownedSlots()
  local owned = {}
  local function own(slot) if slot then owned[slot] = true end end
  local classPlan = AB.CLASSES[ns.Player.Class()] or {}
  for start, keys in pairs(classPlan) do
    local kind = type(start) == "number" and start ~= AB.SLOT.CLICKS and kindOf(start)
    for key, v in pairs(kind and keys or {}) do
      if type(key) == "string" then
        own(slotFor(start, kind, key) or (kind == "fight" and numberSlot(key)))
      elseif isLayer(kind) and type(v) == "table" then
        for formKey in pairs(v) do own(slotFor(start, kind, formKey)) end
      end
    end
  end
  for _, plan in ipairs((racePlans())) do
    if plan.combat then own(numberSlot("4")) end
    if plan.burst then own(numberSlot(classPlan.BURST == false and "5" or "2")) end -- where the burst racial goes
  end
  for button = 0, AB.BAR_SIZE - 1 do own(AB.SLOT.CLICKS + button) end
  return owned
end

-- The first empty button in the given rooms (AB.ITEM_ROOMS entries), or nil.
local function freeButton(rooms)
  for _, room in ipairs(rooms) do
    if room.kind then
      local keys = ns.KeyOrder.Keys(room.kind, "", AB.FRAME[room.start])
      local order = {}
      for button, key in pairs(keys) do order[#order + 1] = { button = button, key = key } end
      table.sort(order, function(a, b) return a.key < b.key end)
      for _, o in ipairs(order) do
        local slot = room.start + o.button - 1
        if ns.ActionSlot.IsEmpty(slot) then return slot, "Shift+" .. o.key end
      end
    else
      for slot = room.start, room.start + room.size - 1 do
        if ns.ActionSlot.IsEmpty(slot) then return slot, "click-only room" end
      end
    end
  end
end

-- Your items never get lost: an item on a slot Lazy is about to empty (a potion on 4 from an older
-- layout) moves to a free item key or click-only room first. Returns "Potion -> Shift+5" lines.
local function rescueItems(slots, rooms)
  local lines, order = {}, {}
  for slot in pairs(slots) do order[#order + 1] = slot end
  table.sort(order) -- 4 before 5: they keep their order on the new keys
  for _, slot in ipairs(order) do
    local item = ns.ActionSlot.ItemID(slot)
    if item then
      local to, where = freeButton(rooms)
      if to then
        ns.ActionSlot.Move(slot, to)
        lines[#lines + 1] = ns.ActionSlot.ItemName(item) .. " -> " .. where
      end
    end
  end
  return lines
end

-- Spots on the grid bars with no key (E S D F, the 6th column, buttons past the row's end).
local function spotsWithoutKey()
  local spots = {}
  for _, start in ipairs(AB.GRID_BARS) do
    local keyed = ns.KeyOrder.Keys(kindOf(start), "", AB.FRAME[start] or AB.FRAME[AB.SLOT.MAIN])
    for button = 1, AB.BAR_SIZE do
      if not keyed[button] then spots[start + button - 1] = true end
    end
  end
  return spots
end

-- Empties what Lazy is about to fill and the spots without a key; leaves the rest of your keys alone.
local function clearOwned(owned)
  if not AB.CLEAR_FIRST then return end
  for slot in pairs(owned) do ns.ActionSlot.Clear(slot) end
  for slot in pairs(spotsWithoutKey()) do ns.ActionSlot.Clear(slot) end
end

-- A spell Lazy just put on one of its keys that also sits on a key Lazy doesn't fill (an old racial
-- left on 4 by an older Lazy) is a duplicate: taken off. Returns the names, for the report.
local function removeDuplicates(owned)
  local onKeys, removed = {}, {}
  for slot in pairs(owned) do
    local name = ns.ActionSlot.SpellName(slot)
    if name then onKeys[name] = true end
  end
  local bars = {}
  for _, start in ipairs(AB.GRID_BARS) do bars[#bars + 1] = start end
  for _, start in ipairs(AB.ITEM_BARS) do bars[#bars + 1] = start end
  for _, start in ipairs(bars) do
    for slot = start, start + AB.BAR_SIZE - 1 do
      local name = not owned[slot] and ns.ActionSlot.SpellName(slot)
      if name and onKeys[name] then
        ns.ActionSlot.Clear(slot)
        removed[#removed + 1] = name
      end
    end
  end
  table.sort(removed)
  return removed
end

-- Takes off what an older Lazy put on a key it no longer fills (AB.RETIRED: the Hearthstone on Ctrl G
-- moves to a click-only room), if it's still there. Once per character (LazyCharDB.retired), so
-- whatever you put on those keys later stays. Returns the names, for the report.
local function removeRetired(owned)
  local removed = {}
  LazyCharDB = LazyCharDB or {}
  if (LazyCharDB.retired or 0) >= AB.RETIRED_VERSION then return removed end
  for _, r in ipairs(AB.RETIRED) do
    local spells = {}
    for _, name in ipairs(r.spells or {}) do spells[name] = true end
    for _, key in ipairs(r.keys) do
      local slot = slotFor(r.bar, r.kind, key)
      if slot and not owned[slot] then
        local item, spell = ns.ActionSlot.ItemID(slot), ns.ActionSlot.SpellName(slot)
        local name = (item and r.items and r.items[item]) or (spell and spells[spell] and spell)
        if name and item then
          local to, where = freeButton({ AB.ITEM_ROOMS[2], AB.ITEM_ROOMS[3] }) -- items: a click-only room
          if to then ns.ActionSlot.Move(slot, to) else ns.ActionSlot.Clear(slot) end
          removed[#removed + 1] = name .. (to and (" -> " .. where) or "")
        elseif name then
          ns.ActionSlot.Clear(slot)
          removed[#removed + 1] = name
        end
      end
    end
  end
  LazyCharDB.retired = AB.RETIRED_VERSION
  table.sort(removed)
  return removed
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
  apply = function(r)
    report, placed, errors, made = r, 0, {}, {}
    local book = ns.Spellbook.Scan()
    local missing = {}
    showBars()
    local owned = ownedSlots()
    local emptied = {}
    if AB.CLEAR_FIRST then
      for slot in pairs(owned) do emptied[slot] = true end
      for slot in pairs(spotsWithoutKey()) do emptied[slot] = true end
    end
    local rescued = rescueItems(emptied, AB.ITEM_ROOMS)
    clearOwned(owned)
    local burst = burstRacial(book)
    local burstOnX = (AB.CLASSES[ns.Player.Class()] or {}).BURST ~= false
    placeClass(book, missing, burstOnX and burst or nil)
    placeRace(book, missing, not burstOnX and burst or nil)
    placeClicks(book, missing)
    local removed = removeDuplicates(owned)
    for _, name in ipairs(removeRetired(owned)) do removed[#removed + 1] = name end
    report:Done(placed .. " spells placed" .. (#removed > 0 and "; taken off keys Lazy no longer fills:" or ""), removed)
    if #rescued > 0 then report:Warn("your items moved off keys Lazy fills now:", rescued) end
    local lines = notLearned(missing)
    if #lines > 0 then report:Warn(#lines .. " not learned yet (run /lazy again when you learn them)", lines) end
    if #errors > 0 then report:Fail(#errors .. " slot(s) failed: " .. table.concat(errors, "; ")) end
  end,
})
