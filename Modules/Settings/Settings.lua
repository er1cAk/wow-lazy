-- Modules/Settings/Settings.lua: applies CVars.lua. CVars are saved by the game (mostly per account).
local _, ns = ...

ns.RegisterModule({
  name = "settings",
  order = 5,
  description = "game options (CVars)",

  apply = function()
    local unknown = ns.CVar.ApplyAll(ns.Settings.cvars)
    if #unknown > 0 then ns.Log.Print("unknown settings skipped: " .. table.concat(unknown, ", ")) end
  end,

  export = function()
    ns.Copy.Show("Current settings: paste into Modules/Settings/CVars.lua", ns.CVar.Export(ns.Settings.cvars))
  end,
})
