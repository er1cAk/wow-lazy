-- Core/Commands.lua: /lazy applies every module; /lazy <name> applies one;
-- /lazy export <name> captures the current UI for modules that support it; /lazy help lists them.
-- Loaded last, after all modules have registered.
local _, ns = ...

local Print = ns.Log.Print

local function call(m, fn)
  local ok, err = pcall(m[fn])
  if not ok then Print(m.name .. " failed: " .. tostring(err)) end
  return ok
end

local function help()
  Print("/lazy = set up everything")
  for _, m in ipairs(ns.modules) do
    Print("/lazy " .. m.name .. " = " .. (m.description or ""))
  end
  for _, m in ipairs(ns.modules) do
    if m.export then Print("/lazy export " .. m.name .. " = copy the current " .. m.name .. " to paste into the repo") end
  end
end

SLASH_LAZYBARS1 = "/lazy"
SlashCmdList.LAZYBARS = function(arg)
  arg = strtrim((arg or ""):lower())
  if arg == "help" then return help() end

  local exportName = arg:match("^export%s+(%S+)$")
  if exportName then
    local m = ns.GetModule(exportName)
    if not (m and m.export) then Print("nothing to export for '" .. exportName .. "'.") return help() end
    call(m, "export")
    return
  end

  if InCombatLockdown() then Print("leave combat first.") return end

  if arg == "" then
    for _, m in ipairs(ns.modules) do call(m, "apply") end
    Print("done. Turn on Action Bar 2 and 3 in Options > Action Bars if you can't see them.")
    return
  end

  local m = ns.GetModule(arg)
  if not m then Print("unknown part '" .. arg .. "'.") return help() end
  if call(m, "apply") then Print(m.description .. " done.") end
end
