-- Core/Init.lua: shared namespace, chat output and the module registry.
-- A module is one part of the UI setup (keybinds, action bars, later Edit Mode...).
-- /lazy runs every module in order; /lazy <name> runs one.
local ADDON, ns = ...

ns.ADDON = ADDON
ns.CLASSES = {}
ns.modules = {}

function ns.Print(msg)
  print("|cff66ccff" .. ADDON .. ":|r " .. msg)
end

-- def = { name = "binds", order = 10, description = "...", run = function() ... end }
function ns.RegisterModule(def)
  assert(def.name and def.run, "module needs name and run")
  def.order = def.order or 100
  ns.modules[#ns.modules + 1] = def
  table.sort(ns.modules, function(a, b) return a.order < b.order end)
end

function ns.GetModule(name)
  for _, m in ipairs(ns.modules) do
    if m.name == name then return m end
  end
end
