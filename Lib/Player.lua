-- Lib/Player.lua: the current character's class and race tokens, used to pick per-class / per-race files.
local _, ns = ...

ns.Player = {}

-- "DRUID", "WARRIOR", ...
function ns.Player.Class()
  local _, token = UnitClass("player")
  return token
end

-- Upper-case race token: "TAUREN", "SCOURGE" (Undead), "NIGHTELF", ...
function ns.Player.Race()
  local _, token = UnitRace("player")
  return token and token:upper()
end
