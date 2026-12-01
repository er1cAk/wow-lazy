-- Modules/Settings/Settings.lua: applies CVars.lua. CVars are saved by the game (mostly per account).
local _, ns = ...

local Print = ns.Log.Print

local function getCVar(name)
  if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
  return GetCVar(name)
end

local function setCVar(name, value)
  if C_CVar and C_CVar.SetCVar then return C_CVar.SetCVar(name, value) end
  return SetCVar(name, value)
end

local function sortedNames()
  local names = {}
  for name in pairs(ns.Settings.cvars) do names[#names + 1] = name end
  table.sort(names)
  return names
end

ns.RegisterModule({
  name = "settings",
  order = 5,
  description = "game options (CVars)",

  apply = function()
    local unknown = {}
    for _, name in ipairs(sortedNames()) do
      if getCVar(name) == nil then
        unknown[#unknown + 1] = name
      else
        setCVar(name, ns.Settings.cvars[name])
      end
    end
    if #unknown > 0 then Print("unknown settings skipped: " .. table.concat(unknown, ", ")) end
  end,

  export = function()
    local lines = {}
    for _, name in ipairs(sortedNames()) do
      local v = getCVar(name)
      if v ~= nil then lines[#lines + 1] = string.format('%s = "%s",', name, v) end
    end
    ns.Copy.Show("Current settings: paste into Modules/Settings/CVars.lua", table.concat(lines, " "))
  end,
})
