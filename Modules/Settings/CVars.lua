-- Modules/Settings/CVars.lua: game options set the same on every computer. Edit this.
-- CVar = value. Names the client doesn't know are skipped and listed in chat.
-- /lazy export settings shows the current values of these CVars, to copy back here.
local _, ns = ...

ns.Settings = {
  cvars = {
    autoLootDefault = "1",              -- auto loot
    deselectOnClick = "0",              -- sticky targeting: clicking the ground keeps your target
    showTargetOfTarget = "1",           -- target-of-target frame
    nameplateShowEnemies = "1",         -- enemy nameplates
    cameraDistanceMaxZoomFactor = "2.6", -- max camera zoom out
    autoQuestWatch = "1",               -- track new quests automatically
    scriptErrors = "1",                 -- show Lua errors (useful while LazyBars is untested)
    combinedBags = "1",                 -- one combined bag window (native Bagnon replacement, if Forever has it)

    -- Action Targeting (Options > Combat). The CVar name in Forever is unconfirmed;
    -- check with /dump C_CVar.GetCVar("SoftTargetEnemy") before enabling.
    -- SoftTargetEnemy = "1",
  },
}
