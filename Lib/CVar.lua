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

-- Every CVar the client knows, as { command, help, category } entries.
-- Modern clients have C_Console.GetAllCommands; some older ones a global ConsoleGetAllCommands.
local function allCommands()
  local list = (C_Console and C_Console.GetAllCommands) or ConsoleGetAllCommands
  if not list then return {} end
  local ok, commands = pcall(list)
  if not ok or type(commands) ~= "table" then return {} end
  local cvarType = (Enum and Enum.ConsoleCommandType and Enum.ConsoleCommandType.Cvar) or 0
  local out = {}
  for _, c in ipairs(commands) do
    if c.command and (c.commandType == nil or c.commandType == cvarType) then out[#out + 1] = c end
  end
  table.sort(out, function(a, b) return a.command < b.command end)
  return out
end

-- Names of every CVar the client knows, sorted. Empty if the client can't list them.
function ns.CVar.All()
  local names = {}
  for i, c in ipairs(allCommands()) do names[i] = c.command end
  return names
end

local function default(name)
  if C_CVar and C_CVar.GetCVarDefault then return C_CVar.GetCVarDefault(name) end
  if GetCVarDefault then return GetCVarDefault(name) end
end

local function skipped(name, skip)
  for _, pattern in ipairs(skip or {}) do
    if name:find(pattern) then return true end
  end
  return false
end

-- Every CVar whose value differs from the game's default, except names matching a `skip` pattern,
-- as Lua lines ready to paste back. Returns nil if the client can't list its CVars.
function ns.CVar.ExportChanged(skip)
  local names = ns.CVar.All()
  if #names == 0 then return nil end
  local lines = {}
  for _, name in ipairs(names) do
    if not skipped(name, skip) then
      local okV, v = pcall(ns.CVar.Get, name)
      local okD, d = pcall(default, name)
      if okV and okD and v ~= nil and d ~= nil and v ~= d then
        lines[#lines + 1] = string.format("%s = %q,", name, v)
      end
    end
  end
  return table.concat(lines, " "), #lines
end

-- Every CVar with its current value, default and help text, keyed by name. Empty if unsupported.
function ns.CVar.Dump()
  local out, count = {}, 0
  for _, c in ipairs(allCommands()) do
    local okV, v = pcall(ns.CVar.Get, c.command)
    local okD, d = pcall(default, c.command)
    out[c.command] = { value = okV and v or nil, default = okD and d or nil, help = c.help, category = c.category }
    count = count + 1
  end
  return out, count
end
