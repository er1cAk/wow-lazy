-- Modules/Settings/Settings.lua: applies CVars.lua. CVars are saved by the game (mostly per account).
local _, ns = ...

ns.RegisterModule({
  name = "settings",
  order = 5,
  description = "game options (CVars)",

  apply = function(report)
    local total = 0
    for _ in pairs(ns.Settings.cvars) do total = total + 1 end
    local unknown = ns.CVar.ApplyAll(ns.Settings.cvars)
    report:Done((total - #unknown) .. " set")
    if #unknown > 0 then report:Warn("unknown in this client, skipped: " .. table.concat(unknown, ", ")) end
  end,

  -- Every setting you changed from the game default (the baseline for CVars.lua).
  -- Falls back to the settings already in CVars.lua if the client can't list its CVars.
  export = function()
    local text, count = ns.CVar.ExportChanged(ns.Settings.skip)
    if text then
      ns.Copy.Show(count .. " settings differ from the game default: paste into Modules/Settings/CVars.lua", text)
    else
      ns.Copy.Show("Current settings: paste into Modules/Settings/CVars.lua", ns.CVar.Export(ns.Settings.cvars))
    end
  end,
})
