-- Core/Commands.lua: /lazy runs every module; /lazy <name> runs one; /lazy help lists them.
local _, ns = ...

local function run(m)
  local ok, err = pcall(m.run)
  if not ok then ns.Print(m.name .. " failed: " .. tostring(err)) end
  return ok
end

local function help()
  ns.Print("/lazy = set up everything")
  for _, m in ipairs(ns.modules) do
    ns.Print("/lazy " .. m.name .. " = " .. (m.description or ""))
  end
end

SLASH_LAZYBARS1 = "/lazy"
SlashCmdList.LAZYBARS = function(arg)
  arg = strtrim((arg or ""):lower())
  if arg == "help" then return help() end
  if InCombatLockdown() then ns.Print("leave combat first.") return end

  if arg == "" then
    for _, m in ipairs(ns.modules) do run(m) end
    ns.Print("done. Turn on Action Bar 2 and 3 in Options > Action Bars if you can't see them.")
    return
  end

  local m = ns.GetModule(arg)
  if not m then ns.Print("unknown part '" .. arg .. "'.") return help() end
  if run(m) then ns.Print(m.description .. " done.") end
end
