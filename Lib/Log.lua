-- Lib/Log.lua: chat output with the addon prefix.
local _, ns = ...

ns.Log = {}

function ns.Log.Print(msg)
  print("|cff66ccff" .. ns.ADDON .. ":|r " .. msg)
end
