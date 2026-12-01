-- Modules/RaidFrames/RaidFrames.lua: native party/raid frames + click casting (replaces VuhDo/HealBot).
-- Click casting uses the modern C_ClickBindings API; if the client lacks it, only the frame options apply.
local _, ns = ...

local Print = ns.Log.Print
local RF = ns.RaidFrames

local function normalizeMods(s)
  local parts = {}
  for p in (s or ""):upper():gmatch("[^%-%s]+") do parts[#parts + 1] = p end
  table.sort(parts)
  return table.concat(parts, "-")
end

-- The modifier bitmask format isn't documented, so learn it from the client:
-- ask for the string of every small mask and keep the ones we need.
local modMask
local function maskFor(mods)
  if not modMask then
    modMask = { [""] = 0 }
    for n = 1, 255 do
      local ok, s = pcall(C_ClickBindings.GetStringFromModifiers, n)
      if ok and s and s ~= "" then
        local key = normalizeMods(s)
        if modMask[key] == nil then modMask[key] = n end
      end
    end
  end
  return modMask[normalizeMods(mods)]
end

local function spellName(id)
  if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
  return (GetSpellInfo(id))
end

local function clickCastingAvailable()
  return C_ClickBindings and C_ClickBindings.GetProfileInfo and C_ClickBindings.SetProfileByInfo
    and C_ClickBindings.GetStringFromModifiers and Enum and Enum.ClickBindingType
end

local function applyClickCasting()
  local _, class = UnitClass("player")
  local plan = RF.clickCasting[class]
  if not plan then return end
  if not clickCastingAvailable() then Print("native click casting isn't available in this client, skipped.") return end

  local book = ns.Spellbook.Scan()
  local wanted, missing = {}, {}
  for _, b in ipairs(plan) do
    local choices = type(b.spell) == "table" and b.spell or { b.spell }
    local entry
    for _, name in ipairs(choices) do
      if book[name] and book[name].spellID then entry = book[name] break end
    end
    local mask = maskFor(b.mods)
    if entry and mask then
      wanted[#wanted + 1] = { type = Enum.ClickBindingType.Spell, actionID = entry.spellID, button = b.button, modifiers = mask }
    else
      missing[#missing + 1] = choices[1] .. (mask and "" or " (unknown modifier " .. tostring(b.mods) .. ")")
    end
  end

  -- Keep the existing profile (plain click = target, right click = menu), replace only our button+modifier combos.
  local taken = {}
  for _, w in ipairs(wanted) do taken[w.button .. ":" .. w.modifiers] = true end
  local profile = {}
  for _, info in ipairs(C_ClickBindings.GetProfileInfo() or {}) do
    if not taken[info.button .. ":" .. info.modifiers] then profile[#profile + 1] = info end
  end
  for _, w in ipairs(wanted) do profile[#profile + 1] = w end
  C_ClickBindings.SetProfileByInfo(profile)

  if #missing > 0 then Print("click casting not set yet: " .. table.concat(missing, ", ")) end
end

ns.RegisterModule({
  name = "raidframes",
  order = 40,
  description = "native party/raid frames and click casting",

  apply = function()
    local unknown = ns.CVar.ApplyAll(RF.cvars)
    if #unknown > 0 then Print("unknown raid frame options skipped: " .. table.concat(unknown, ", ")) end
    applyClickCasting()
  end,

  export = function()
    local parts = { "-- options: " .. ns.CVar.Export(RF.cvars) }
    if clickCastingAvailable() then
      for _, info in ipairs(C_ClickBindings.GetProfileInfo() or {}) do
        if info.type == Enum.ClickBindingType.Spell then
          parts[#parts + 1] = string.format('{ button = "%s", mods = "%s", spell = "%s" },',
            info.button, C_ClickBindings.GetStringFromModifiers(info.modifiers) or "", spellName(info.actionID) or info.actionID)
        end
      end
    end
    ns.Copy.Show("Raid frames: paste into Modules/RaidFrames/", table.concat(parts, " "))
  end,
})
