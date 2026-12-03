-- Modules/ActionBars/ActionBars.lua: fills action bars for the current character from the layout in use
-- (ns.Layout: Layouts/<V>/Layout.lua and its Classes/<Class>.lua) and Races/<Race>.lua.
local _, ns = ...

local AB = ns.ActionBars
local Macros = AB.Macros
local L -- the layout in use (set in apply)
local BONUS, FORM_TAG = {}, {} -- form bar -> [bonusbar:N] / macro name tag, from the layout's slots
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

-- Which grid a plan list's bar uses (for the button positions in Lib/KeyOrder.lua).
local function kindOf(start)
  return L.kinds[start] or "fight"
end

-- The Shift / Ctrl bars ("Shift " / "Ctrl " for macro names), nil for any other.
local function layerOf(start) return L.layers[start] end

-- Slot of `key` on the bar starting at `start`, or nil if the key has no button there.
local function slotFor(start, kind, key)
  local button = ns.KeyOrder.Button(L.grids[kind], key, L.FRAME[start] or L.FRAME[L.SLOT.MAIN])
  return button and (start + button - 1)
end

-- Slot of a { start, kind, key } spot (the racial keys).
local function spotSlot(spot)
  return type(spot) == "table" and slotFor(spot.start, spot.kind, spot.key) or nil
end

-- Keys on bars the game doesn't swap for forms (the layout's overflow bar: v1's bottom row, v2's number
-- row; and Shift / Ctrl keys a class gives a form's own spell) can still change with the form. Where a
-- key does the same in every form it's placed once; where it differs, one character macro picks by
-- form: [bonusbar:N] is the form's own bar.

-- Macro name for a key: "Key W", "Key W f1" (Cat / Battle Stance bar), "Key Shift Q", "Key 1".
local function macroName(start, key)
  return "Key " .. (layerOf(start) or "") .. key .. (FORM_TAG[start] or "")
end

-- `extra` is an optional spell cast after the key's own spells in the same press: the race's burst
-- racial with the cooldown ({ name, entry }).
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

-- A Fight key on the overflow bar: the key's entry in each Fight plan (no form and every form bar).
local function placeOverflowKey(book, plan, key, missing, extra)
  local branches = {}
  for start, keys in pairs(plan) do
    if start == L.SLOT.MAIN or BONUS[start] then
      branches[#branches + 1] = { bonus = BONUS[start], r = Macros.Resolve(book, keys[key], missing) }
    end
  end
  placeByForm(slotFor(L.overflow.start, L.overflow.kind, key), "Key " .. key, key, branches, extra)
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
  placeByForm(slotFor(start, kindOf(start), key), macroName(start, key), layerOf(start) .. key, branches)
end

local function placeClass(book, missing, burst)
  local class = ns.Player.Class()
  local plan = L.CLASSES[class]
  if not plan then report:Warn("no action bar plan for class " .. tostring(class) .. " yet") return end
  local overflowKeys, modKeys = {}, {}
  for start, keys in pairs(plan) do
    if type(start) == "number" and not (L.clicks and start == L.clicks.start) then
      local kind = kindOf(start)
      -- Shift / Ctrl keys that name a form's own entry ([S.FORM1] = { ... } inside the plan).
      local formKeys = {}
      for form, own in pairs(keys) do
        if type(form) == "number" then
          if layerOf(start) and BONUS[form] then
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
            local ok, err = pcall(placeEntry, book, slot, entry, missing, macroName(start, key), (layerOf(start) or "") .. key)
            if not ok then errors[#errors + 1] = "key " .. key .. ": " .. tostring(err) end
          elseif kind == "fight" and ns.KeyOrder.Button(L.grids[L.overflow.kind], key) then
            overflowKeys[key] = true
          else
            missing[#missing + 1] = ("%s: key %s isn't on the %s bar"):format(class, tostring(key), kind)
          end
        end
      end
    end
  end
  if burst then overflowKeys[L.race.burstWith] = true end
  for key in pairs(overflowKeys) do
    local ok, err = pcall(placeOverflowKey, book, plan, key, missing, key == L.race.burstWith and burst or nil)
    if not ok then errors[#errors + 1] = "key " .. key .. ": " .. tostring(err) end
  end
  for _, mk in ipairs(modKeys) do
    local ok, err = pcall(placeModKey, book, plan, mk[1], mk[2], missing)
    if not ok then errors[#errors + 1] = "key " .. mk[2] .. ": " .. tostring(err) end
  end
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

-- The combat and utility racials on the layout's racial keys (v1: V and B; v2: 4, the utility one is a
-- click, see placeClicks). A class that keeps the cooldown key for something else (BURST = false in its
-- file) gets the burst racial on its own key (v1: B, v2: 5), if that's still free.
local function placeRace(book, missing, burstAlone)
  local plans, found = racePlans()
  local taken = {}
  for _, field in ipairs({ "combat", "utility" }) do
    local spot = L.race[field]
    local slot = spotSlot(spot)
    for _, plan in ipairs(plans) do
      local r = slot and not taken[slot] and Macros.Resolve(book, plan[field], found and missing or nil)
      if r then placeResolved(slot, "Key " .. spot.key, spot.key, { { r = r } }); taken[slot] = true end
    end
  end
  local alone = spotSlot(L.race.burstAlone)
  if burstAlone and alone and not taken[alone] then ns.ActionSlot.PlaceSpell(alone, burstAlone.entry); placed = placed + 1 end
  if not found then report:Warn("no race file for '" .. tostring(ns.Player.Race()) .. "'; add one in Modules/ActionBars/Races/") end
end

-- The click bar: the class's CLICKS list in order, then the race's utility racial. No keys.
local function placeClicks(book, missing)
  local plan = L.CLASSES[ns.Player.Class()] or {}
  local entries = {}
  for _, entry in ipairs(plan[L.clicks.start] or {}) do entries[#entries + 1] = { entry = entry, missing = missing } end
  local plans, found = racePlans()
  for _, race in ipairs(plans) do
    if race.utility and L.race.utility == "clicks" then
      entries[#entries + 1] = { entry = race.utility, missing = found and missing or nil }
    end
  end
  local button = 0
  for _, e in ipairs(entries) do
    local r = button < L.BAR_SIZE and Macros.Resolve(book, e.entry, e.missing)
    if r then
      local slot = L.clicks.start + button
      button = button + 1
      placeResolved(slot, "Click " .. button, "click " .. button, { { r = r } })
    end
  end
end

-- Every slot Lazy fills on this character: each key the class plan names, in every form (form tables
-- on Shift / Ctrl included), the racial keys, the layout's fixed items and its whole click bar. Every
-- other key is yours.
local function ownedSlots()
  local owned = {}
  local function own(slot) if slot then owned[slot] = true end end
  local classPlan = L.CLASSES[ns.Player.Class()] or {}
  for start, keys in pairs(classPlan) do
    local kind = type(start) == "number" and not (L.clicks and start == L.clicks.start) and kindOf(start)
    for key, v in pairs(kind and keys or {}) do
      if type(key) == "string" then
        own(slotFor(start, kind, key) or (kind == "fight" and slotFor(L.overflow.start, L.overflow.kind, key)))
      elseif layerOf(start) and type(v) == "table" then
        for formKey in pairs(v) do own(slotFor(start, kind, formKey)) end
      end
    end
  end
  for _, plan in ipairs((racePlans())) do
    if plan.combat then own(spotSlot(L.race.combat)) end
    if plan.utility then own(spotSlot(L.race.utility)) end
    if plan.burst then -- where the burst racial goes
      own(classPlan.BURST == false and spotSlot(L.race.burstAlone)
        or slotFor(L.overflow.start, L.overflow.kind, L.race.burstWith))
    end
  end
  for _, it in ipairs(L.items or {}) do own(slotFor(it.bar, it.kind, it.key)) end
  if L.clicks then for button = 0, L.BAR_SIZE - 1 do own(L.clicks.start + button) end end
  return owned
end

-- The first empty button in the given rooms (the layout's itemRooms entries), or nil.
local function freeButton(rooms)
  for _, room in ipairs(rooms) do
    if room.kind then
      local keys = ns.KeyOrder.Keys(L.grids[room.kind], "", L.FRAME[room.start])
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
  for _, start in ipairs(L.GRID_BARS) do
    local keyed = ns.KeyOrder.Keys(L.grids[kindOf(start)], "", L.FRAME[start] or L.FRAME[L.SLOT.MAIN])
    for button = 1, L.BAR_SIZE do
      if not keyed[button] then spots[start + button - 1] = true end
    end
  end
  return spots
end

-- Empties what Lazy is about to fill and the spots without a key; leaves the rest of your keys alone.
local function clearOwned(owned)
  if not L.CLEAR_FIRST then return end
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
  for _, start in ipairs(L.GRID_BARS) do bars[#bars + 1] = start end
  for _, start in ipairs(L.ITEM_BARS) do bars[#bars + 1] = start end
  for _, start in ipairs(bars) do
    for slot = start, start + L.BAR_SIZE - 1 do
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

-- When you switch to this layout from another (or from 1.x), takes off what the other one put on keys
-- this one doesn't fill (the layout's `retired`: v1's Hearthstone on Ctrl G moves to a click-only room),
-- if it's still there. Only on a switch, so whatever you put on those keys later stays.
-- Returns the names, for the report.
local function removeRetired(owned)
  local removed = {}
  if not L.retired or (LazyCharDB and LazyCharDB.applied or "v1") == L.name then return removed end
  for _, r in ipairs(L.retired) do
    local spells = {}
    for _, name in ipairs(r.spells or {}) do spells[name] = true end
    for _, key in ipairs(r.keys) do
      local slot = slotFor(r.bar, r.kind, key)
      if slot and not owned[slot] then
        local item, spell = ns.ActionSlot.ItemID(slot), ns.ActionSlot.SpellName(slot)
        local name = (item and r.items and r.items[item]) or (spell and spells[spell] and spell)
        if name and item then
          local to, where = freeButton({ L.itemRooms[2], L.itemRooms[3] }) -- items: a click-only room
          if to then ns.ActionSlot.Move(slot, to) else ns.ActionSlot.Clear(slot) end
          removed[#removed + 1] = name .. (to and (" -> " .. where) or "")
        elseif name then
          ns.ActionSlot.Clear(slot)
          removed[#removed + 1] = name
        end
      end
    end
  end
  table.sort(removed)
  return removed
end

-- The layout's fixed items (v1: the Hearthstone on Ctrl G).
local function placeItems()
  for _, it in ipairs(L.items or {}) do
    local slot = slotFor(it.bar, it.kind, it.key)
    local ok, err = pcall(ns.ActionSlot.PlaceItem, slot, it.item)
    if not ok then errors[#errors + 1] = "item " .. it.item .. ": " .. tostring(err) end
  end
end

-- v1 hides the game's stance bar (its forms are on 1 2 3); a state driver keeps it hidden even when you
-- change form and has to be set again after every reload, hence onLogin. v2 shows it: forms are clicks.
local function stanceBar()
  if InCombatLockdown() then return end
  for _, name in ipairs({ "StanceBar", "StanceBarFrame" }) do
    local bar = _G[name]
    if bar and L.stanceBar == "hide" then
      RegisterStateDriver(bar, "visibility", "hide")
    elseif bar then
      UnregisterStateDriver(bar, "visibility")
      if bar.Update then bar:Update() end -- the game decides again whether it shows
    end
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

-- Sets up the layout's form bar tags from its slots (the form bars are the same in every layout today).
local function useLayout()
  L = ns.Layout
  local S = L.SLOT
  BONUS = { [S.FORM1] = 1, [S.FORM2] = 2, [S.FORM3] = 3 }
  FORM_TAG = { [S.FORM1] = " f1", [S.FORM2] = " f2", [S.FORM3] = " f3" }
end

ns.RegisterModule({
  name = "bars",
  order = 20,
  description = "action bars (this character)",
  onLogin = function()
    useLayout()
    if L.stanceBar == "hide" then stanceBar() end
  end,
  apply = function(r)
    useLayout()
    report, placed, errors, made = r, 0, {}, {}
    local book = ns.Spellbook.Scan()
    local missing = {}
    showBars()
    stanceBar()
    local owned = ownedSlots()
    local rescued = {}
    if L.itemRooms and L.CLEAR_FIRST then
      local emptied = {}
      for slot in pairs(owned) do emptied[slot] = true end
      for slot in pairs(spotsWithoutKey()) do emptied[slot] = true end
      rescued = rescueItems(emptied, L.itemRooms)
    end
    clearOwned(owned)
    local burst = burstRacial(book)
    local burstWith = (L.CLASSES[ns.Player.Class()] or {}).BURST ~= false
    placeClass(book, missing, burstWith and burst or nil)
    placeRace(book, missing, not burstWith and burst or nil)
    if L.clicks then placeClicks(book, missing) end
    placeItems()
    local removed = removeDuplicates(owned)
    local retired = removeRetired(owned)
    for _, name in ipairs(retired) do removed[#removed + 1] = name end
    LazyCharDB = LazyCharDB or {}
    LazyCharDB.applied = L.name
    report:Done(placed .. " spells placed" .. (#removed == 0 and "" or #retired > 0
      and "; taken off keys Lazy no longer fills:" or "; duplicates taken off other keys:"), removed)
    if #rescued > 0 then report:Warn("your items moved off keys Lazy fills now:", rescued) end
    local lines = notLearned(missing)
    if #lines > 0 then report:Warn(#lines .. " not learned yet (run /lazy again when you learn them)", lines) end
    if #errors > 0 then report:Fail(#errors .. " slot(s) failed: " .. table.concat(errors, "; ")) end
  end,
})
