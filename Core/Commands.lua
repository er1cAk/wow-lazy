-- Core/Commands.lua: /lazy applies every module; /lazy <name> applies one; /lazy help lists them.
-- Loaded last, after all modules have registered.
local _, ns = ...

local Print = ns.Log.Print

local function apply(m)
  local ok, err = pcall(m.apply)
  if not ok then Print(m.name .. " failed: " .. tostring(err)) end
  return ok
end

local function help()
  Print("/lazy = set up everything")
  for _, m in ipairs(ns.modules) do
    Print("/lazy " .. m.name .. " = " .. (m.description or ""))
  end
end

SLASH_LAZYBARS1 = "/lazy"
SlashCmdList.LAZYBARS = function(arg)
  arg = strtrim((arg or ""):lower())
  if arg == "help" then return help() end
  if InCombatLockdown() then Print("leave combat first.") return end

  if arg == "" then
    for _, m in ipairs(ns.modules) do apply(m) end
    Print("done. Turn on Action Bar 2 and 3 in Options > Action Bars if you can't see them.")
    return
  end

  local m = ns.GetModule(arg)
  if not m then Print("unknown part '" .. arg .. "'.") return help() end
  if apply(m) then Print(m.description .. " done.") end
end
