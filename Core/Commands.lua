-- Core/Commands.lua: /lazy applies every module; /lazy <name> applies one;
-- /lazy export <name> captures the current UI for modules that support it; /lazy help lists them.
-- Each module reports its own status (Lib/Log.lua); /lazy log copies the full last report.
-- Loaded last, after all modules have registered.
local _, ns = ...

local Print = ns.Log.Print

-- Runs m[fn](report); a Lua error becomes a failure in the report.
local function run(m, fn, ...)
  local report = ns.Log.NewReport(m.name)
  local ok, err = pcall(m[fn], report, ...)
  if not ok then report:Fail(tostring(err)) end
  return report
end

local function help()
  Print("/lazy = set up everything")
  Print("/lazy log = copy the full report of the last run")
  for _, m in ipairs(ns.modules) do
    Print("/lazy " .. m.name .. " = " .. (m.description or ""))
  end
  for _, m in ipairs(ns.modules) do
    if m.export then Print("/lazy export " .. m.name .. " = copy the current " .. m.name .. " to paste into the repo") end
  end
end

SLASH_LAZY1 = "/lazy"
SlashCmdList.LAZY = function(arg)
  arg = strtrim((arg or ""):lower())
  if arg == "help" then return help() end
  if arg == "log" then return ns.Log.ShowLast() end

  local exportName, exportArg = arg:match("^export%s+(%S+)%s*(.*)$")
  if exportName then
    local m = ns.GetModule(exportName)
    if not (m and m.export) then Print("nothing to export for '" .. exportName .. "'.") return help() end
    ns.Log.Status(run(m, "export", exportArg))
    return
  end

  if InCombatLockdown() then Print("leave combat first.") return end

  if arg == "" then
    local reports = {}
    for _, m in ipairs(ns.modules) do reports[#reports + 1] = run(m, "apply") end
    ns.Log.Summary(reports)
    return
  end

  local m = ns.GetModule(arg)
  if not m then Print("unknown part '" .. arg .. "'.") return help() end
  ns.Log.Summary({ run(m, "apply") })
end

-- Run each module's onLogin (things the game forgets on reload, e.g. a hidden frame).
local loginFrame = CreateFrame("Frame")
loginFrame:RegisterEvent("PLAYER_LOGIN")
loginFrame:SetScript("OnEvent", function()
  -- The addon folder was renamed from "Lazy" to "wow-lazy" (v1.3.0). An old copy left in AddOns
  -- would load too and run every setup twice.
  local isLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
  for _, old in ipairs({ "Lazy", "LazyBars" }) do
    if old ~= ns.ADDON and isLoaded and isLoaded(old) then
      Print("|cffff4444an old copy (" .. old .. ") is still installed.|r Delete Interface/AddOns/" .. old .. " and /reload.")
    end
  end

  for _, m in ipairs(ns.modules) do
    if m.onLogin then
      local report = run(m, "onLogin")
      if report.status == "fail" or report.status == "warn" then ns.Log.Status(report) end
    end
  end
end)
