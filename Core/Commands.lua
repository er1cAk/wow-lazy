-- Core/Commands.lua: /lazy applies every module; /lazy <name> applies one;
-- /lazy export <name> captures the current UI for modules that support it; /lazy help lists them.
-- /lazy v1 and /lazy v2 switch this character to that layout (Layouts/<V>/) and set everything up;
-- plain /lazy keeps the layout the character last used (v1 if it never chose one).
-- Each module reports its own status (Lib/Log.lua); /lazy log copies the full last report.
-- Every setup run ends by asking for a reload (Lib/Reload.lua: the game's frames run clean again).
-- Loaded last, after all modules have registered.
local _, ns = ...

local Print = ns.Log.Print

-- The layout this character uses: the one it last chose, else the default.
local function savedLayout()
  local name = LazyCharDB and LazyCharDB.layout
  return ns.Layouts[name or ""] and name or ns.DEFAULT_LAYOUT
end

local function layoutNames()
  local names = {}
  for name in pairs(ns.Layouts) do names[#names + 1] = name end
  table.sort(names)
  return names
end

-- Runs m[fn](report); a Lua error becomes a failure in the report.
local function run(m, fn, ...)
  local report = ns.Log.NewReport(m.name)
  local ok, err = pcall(m[fn], report, ...)
  if not ok then report:Fail(tostring(err)) end
  return report
end

local function help()
  Print("layout in use: " .. ns.Layout.name .. " (" .. ns.Layout.title .. ")")
  for _, name in ipairs(layoutNames()) do
    Print("/lazy " .. name .. " = switch to " .. name .. ": " .. ns.Layouts[name].title)
  end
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
  ns.UseLayout(savedLayout())
  local first, rest = arg:match("^(%S+)%s*(.*)$")
  local switched = first and ns.Layouts[first]
  if switched then -- /lazy v2 [part]: switch this character to that layout
    if InCombatLockdown() then Print("leave combat first.") return end
    LazyCharDB = LazyCharDB or {}
    LazyCharDB.layout = first
    ns.UseLayout(first)
    Print("layout " .. first .. ": " .. ns.Layout.title)
    arg = rest
  end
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
    if not switched then
      local others = {}
      for _, name in ipairs(layoutNames()) do if name ~= ns.Layout.name then others[#others + 1] = "/lazy " .. name end end
      Print("layout " .. ns.Layout.name .. " (switch: " .. table.concat(others, ", ") .. ")")
    end
    local reports = {}
    for _, m in ipairs(ns.modules) do reports[#reports + 1] = run(m, "apply") end
    ns.Log.Summary(reports)
    ns.Reload.Ask()
    return
  end

  local m = ns.GetModule(arg)
  if not m then Print("unknown part '" .. arg .. "'.") return help() end
  ns.Log.Summary({ run(m, "apply") })
  ns.Reload.Ask()
end

-- Run each module's onLogin (things the game forgets on reload, e.g. a hidden frame).
local loginFrame = CreateFrame("Frame")
loginFrame:RegisterEvent("PLAYER_LOGIN")
loginFrame:SetScript("OnEvent", function()
  ns.UseLayout(savedLayout())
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
