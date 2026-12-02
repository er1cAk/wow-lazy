-- Modules/ActionBars/Macros.lua: turns a plan entry into the spell to place, or the text of a macro.
-- Loads after Slots.lua and before ActionBars.lua. No placing here, only reading the spellbook.
--
-- A plan entry is one of:
--   "Shred"                              a spell
--   { "Mutilate", "Sinister Strike" }    the first one you know
--   { "Seal of Fury", needs = "Templar's Bulwark" }   only if you also know `needs` (a spec's talent)
--   { normal = "Claw", stealth = "Ravage" }           a different spell while stealthed
--   { clauses = { "[stance:3] Pummel", "Berserker Stance" } }   one /cast line with conditions
--   { lines = { "Execute", "Victory Rush" } }         several /cast lines: the first usable spell
--                                                    fires (both fire if the first is off the GCD)
--   any table above with dropForm = true              leaves Cat / Bear / Moonkin first (/cancelform)
-- A clause is "[conditions] Spell" or { cond = "[combat]", spell = <a choice> }; a line is a choice,
-- a clause, or { clauses = { ... } }. Clauses with a spell you don't know are left out, so a key only
-- holds what you can cast now; run /lazy again after training.
local _, ns = ...

local M = {}
ns.ActionBars.Macros = M

-- First known spell of a choice. A choice is a name, a list of names, or { "Name", needs = "Other" }.
-- Returns the spellbook entry and the name, or nil and the name to list as "not learned yet" (a spell
-- whose `needs` you don't know isn't listed: it belongs to another spec).
function M.Choose(book, choices, missing)
  if choices == nil then return nil end
  if type(choices) ~= "table" or choices.needs then choices = { choices } end
  local preferred
  for _, c in ipairs(choices) do
    local name, needs = c, nil
    if type(c) == "table" then name, needs = c[1], c.needs end
    if not needs or ns.Spellbook.FindFirst(book, needs) then
      preferred = preferred or name
      local entry = ns.Spellbook.FindFirst(book, name)
      if entry then return entry, name end
    end
  end
  if preferred and missing then missing[#missing + 1] = preferred end
  return nil, preferred
end

-- "[stance:3][combat] Pummel" -> "[stance:3][combat]", "Pummel"
local function split(s)
  local cond = ""
  while true do
    local c, rest = s:match("^%s*(%b[])(.*)$")
    if not c then break end
    cond, s = cond .. c, rest
  end
  return cond, (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function clause(book, item, missing)
  local cond, choices = "", item
  if type(item) == "string" then cond, choices = split(item)
  elseif type(item) == "table" and item.spell then cond, choices = item.cond or "", item.spell end
  local entry, name = M.Choose(book, choices, missing)
  if entry then return { cond = cond, name = name, entry = entry } end
end

local function line(book, item, missing)
  local out = {}
  for _, c in ipairs(type(item) == "table" and item.clauses or { item }) do
    local r = clause(book, c, missing)
    if r then out[#out + 1] = r end
  end
  return #out > 0 and out or nil
end

-- A plan entry, resolved against your spellbook: { lines = { { clause, ... }, ... }, dropForm = bool },
-- or nil when you know none of its spells.
function M.Resolve(book, entry, missing)
  if entry == nil then return nil end
  if type(entry) == "table" and entry.normal then
    local e, n = M.Choose(book, entry.normal, missing)
    if not e then return nil end
    local se, sn = M.Choose(book, entry.stealth, nil)
    local only = { cond = "", name = n, entry = e }
    return { lines = { se and { { cond = "[stealth]", name = sn, entry = se }, only } or { only } } }
  end
  local r = { lines = {}, dropForm = type(entry) == "table" and entry.dropForm or nil }
  for _, item in ipairs(type(entry) == "table" and entry.lines or { entry }) do
    local l = line(book, item, missing)
    if l then r.lines[#r.lines + 1] = l end
  end
  return #r.lines > 0 and r or nil
end

-- The spellbook entry if a resolved entry is one plain spell (no macro needed), else nil.
function M.Simple(r)
  if r and #r.lines == 1 and #r.lines[1] == 1 and r.lines[1][1].cond == "" and not r.dropForm then
    return r.lines[1][1].entry
  end
end

-- Same text for the same spells and conditions: used to tell forms apart.
function M.Key(r)
  if not r then return "" end
  local parts = { r.dropForm and "drop" or "" }
  for _, l in ipairs(r.lines) do
    for _, c in ipairs(l) do parts[#parts + 1] = c.cond .. c.name end
    parts[#parts + 1] = "|"
  end
  return table.concat(parts, ";")
end

-- "[combat]" with prefix "bonusbar:1" -> "[bonusbar:1,combat]"; "" -> "[bonusbar:1]".
local function withPrefix(cond, pre)
  if not pre then return cond end
  if cond == "" then return "[" .. pre .. "]" end
  return (cond:gsub("%[%s*", "[" .. pre .. ","):gsub(",%]", "]"))
end

-- The spell a branch is about, for the icon: its first spell without a condition (Intercept, not the
-- "[combat] Bloodrage" before it), else its first spell.
local function main(r)
  for _, l in ipairs(r.lines) do
    for _, c in ipairs(l) do if c.cond == "" then return c.name end end
  end
  return r.lines[1][1].name
end

-- Macro text for branches { pre = "bonusbar:1/2" or nil, r = resolved entry }, plus extra lines
-- (e.g. "/cast Blood Fury"). Branch conditions don't overlap, so their clauses share each /cast line.
-- Macros are capped at 255 characters, so conditions are only written where they're needed.
function M.Body(branches, extra)
  -- Does branch b cast something on line i whatever happens (a clause without a condition)?
  local function sure(b, i)
    for _, c in ipairs(b.r.lines[i] or {}) do if c.cond == "" then return true end end
    return false
  end
  -- The branch for "every other form" (nobonusbar:...) can go without its condition on a line where
  -- every other branch is sure to cast first.
  local function preFor(b, i)
    if b.pre and b.pre:find("^nobonusbar") then
      for _, o in ipairs(branches) do
        if o ~= b and not sure(o, i) then return b.pre end
      end
      return nil
    end
    return b.pre
  end
  local cancel, plainCancel, castLines, count = {}, false, {}, 0
  for _, b in ipairs(branches) do
    count = math.max(count, #b.r.lines)
    if b.r.dropForm then
      if b.pre then cancel[#cancel + 1] = "[" .. b.pre .. "]" else plainCancel = true end
    end
  end
  for i = 1, count do
    local parts = {}
    for _, b in ipairs(branches) do
      local pre = preFor(b, i)
      for _, c in ipairs(b.r.lines[i] or {}) do
        local cond = withPrefix(c.cond, pre)
        parts[#parts + 1] = (cond ~= "" and cond .. " " or "") .. c.name
      end
    end
    if #parts > 0 then castLines[#castLines + 1] = "/cast " .. table.concat(parts, "; ") end
  end
  for _, l in ipairs(extra or {}) do castLines[#castLines + 1] = l end
  -- The icon follows the first /cast line. Where that line can come up empty (a form with nothing on
  -- this key, a "[combat]" clause), name each branch's main spell, so you see a greyed-out spell
  -- instead of a question mark.
  local tip = ""
  local firstSure = false
  for _, b in ipairs(branches) do firstSure = firstSure or (preFor(b, 1) == nil and sure(b, 1)) end
  if not firstSure then
    local parts, covered = {}, false
    for _, b in ipairs(branches) do
      parts[#parts + 1] = (b.pre and "[" .. b.pre .. "] " or "") .. main(b.r)
      covered = covered or not b.pre or b.pre:find("^nobonusbar") ~= nil
    end
    if not covered then parts[#parts + 1] = main(branches[1].r) end
    tip = " " .. table.concat(parts, "; ")
  end
  local body = { "#showtooltip" .. tip }
  if plainCancel then body[#body + 1] = "/cancelform"
  elseif #cancel > 0 then body[#body + 1] = "/cancelform " .. table.concat(cancel) end
  for _, l in ipairs(castLines) do body[#body + 1] = l end
  return table.concat(body, "\n")
end
