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

  -- /lazy export settings: every setting you changed from the game default (the baseline for CVars.lua).
  --   Falls back to the settings already in CVars.lua if the client can't list its CVars.
  -- /lazy export settings all: every setting the client has, with value, default and help text,
  --   saved to SavedVariables (too big for a copy box). Written to disk on /reload or logout.
  export = function(report, arg)
    if arg == "all" then
      local dump, count = ns.CVar.Dump()
      if count == 0 then report:Fail("this client can't list its settings; send WTF/Config.wtf instead") return end
      LazyDB = LazyDB or {}
      LazyDB.cvars = dump
      report:Done(count .. " settings saved. Type /reload, then send WTF/Account/<ACCOUNT>/SavedVariables/Lazy.lua")
      return
    end
    local text, count = ns.CVar.ExportChanged(ns.Settings.skip)
    if text then
      ns.Copy.Show(count .. " settings differ from the game default: paste into Modules/Settings/CVars.lua", text)
      report:Done(count .. " changed settings copied")
    else
      ns.Copy.Show("Current settings: paste into Modules/Settings/CVars.lua", ns.CVar.Export(ns.Settings.cvars))
      report:Warn("this client can't list its settings, so only Lazy's own settings were copied")
    end
  end,
})
