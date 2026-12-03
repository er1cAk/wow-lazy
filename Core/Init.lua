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
-- Layouts: Layouts/<V>/ holds everything one layout version decides (key grid, keybinds, bar slots,
-- Edit Mode string, class plans) as ns.Layouts.<name>. Modules read the one in use, ns.Layout.
--
-- Dependency direction: Modules -> Layouts -> Lib -> Core. Never the other way.
local ADDON, ns = ...

ns.ADDON = ADDON
ns.modules = {}
ns.Layouts = {}
ns.DEFAULT_LAYOUT = "v1" -- plain /lazy on a character that never chose one

-- Makes a layout the one in use; nil if there's no such layout.
function ns.UseLayout(name)
  local layout = ns.Layouts[name]
  if layout then ns.Layout = layout end
  return layout
end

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
