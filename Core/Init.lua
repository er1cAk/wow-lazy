-- Core/Init.lua: the shared namespace and the module registry. Nothing WoW-specific lives here.
--
-- Module contract:
--   ns.RegisterModule({
--     name        = "bars",                 -- used as /lazy <name>
--     order       = 20,                     -- lower runs first in plain /lazy
--     description = "action bars (this character)",
--     apply       = function(report) ... end, -- sets that part of the UI up; tells `report` how it went
--     export      = function(report) ... end, -- optional: capture the current UI as config
--     onLogin     = function(report) ... end, -- optional: runs on every login / reload (things the game resets)
--   report:Done / Warn / Skip / Fail(text), see Lib/Log.lua. A Lua error counts as Fail.
--   })
--
-- Dependency direction: Modules -> Lib -> Core. Never the other way.
local ADDON, ns = ...

ns.ADDON = ADDON
ns.modules = {}

function ns.RegisterModule(def)
  assert(type(def.name) == "string", "module needs a name")
  assert(type(def.apply) == "function", "module " .. def.name .. " needs apply()")
  def.order = def.order or 100
  ns.modules[#ns.modules + 1] = def
  table.sort(ns.modules, function(a, b) return a.order < b.order end)
end

function ns.GetModule(name)
  for _, m in ipairs(ns.modules) do
    if m.name == name then return m end
  end
end
