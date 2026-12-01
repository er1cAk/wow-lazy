-- Lib/CVar.lua: read and write game options (CVars) on both the modern and Classic APIs.
local _, ns = ...

ns.CVar = {}

function ns.CVar.Get(name)
  if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
  return GetCVar(name)
end

function ns.CVar.Set(name, value)
  if C_CVar and C_CVar.SetCVar then return C_CVar.SetCVar(name, value) end
  return SetCVar(name, value)
end

-- Sets every known CVar in `values` (name = value). Returns the names the client doesn't know.
function ns.CVar.ApplyAll(values)
  local names = {}
  for name in pairs(values) do names[#names + 1] = name end
  table.sort(names)
  local unknown = {}
  for _, name in ipairs(names) do
    if ns.CVar.Get(name) == nil then
      unknown[#unknown + 1] = name
    else
      ns.CVar.Set(name, values[name])
    end
  end
  return unknown
end

-- Current values of the CVars named in `values`, as Lua lines ready to paste back.
function ns.CVar.Export(values)
  local names = {}
  for name in pairs(values) do names[#names + 1] = name end
  table.sort(names)
  local lines = {}
  for _, name in ipairs(names) do
    local v = ns.CVar.Get(name)
    if v ~= nil then lines[#lines + 1] = string.format('%s = "%s",', name, v) end
  end
  return table.concat(lines, " ")
end
