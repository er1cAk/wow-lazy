-- Lib/Player.lua: the current character's class and race, used to pick per-class / per-race files.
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

-- Numeric race ID (1 Human, 2 Orc, ...), for the race masks in Spells/<Class>.lua.
function ns.Player.RaceID()
  return select(3, UnitRace("player"))
end
