-- Modules/Settings/CVars.lua: game options set the same on every computer. Edit this.
-- CVar = value. Names the client doesn't know are skipped and listed in /lazy's status line.
-- Why each one is here: docs/SETTINGS.md.
--   /lazy export settings       copies every setting you changed from the game default (minus `skip`)
--   /lazy export settings all   saves every setting the client has to SavedVariables (see docs/SETTINGS.md)
local _, ns = ...

ns.Settings = {
  cvars = {
    -- Combat: faster, fewer mistakes
    ActionButtonUseKeyDown = "1",       -- spells fire when the key goes down, not up
    SpellQueueWindow = "150",           -- queue the next spell a bit early (about your ping + 100 ms)
    autoSelfCast = "1",                 -- heals land on you when no friend is targeted
    enableMouseoverCast = "1",          -- spells go to the unit under the mouse (no key held), else your target
    interactOnLeftClick = "0",          -- no accidental NPC / corpse clicks in a fight
    lockActionBars = "1",               -- no dragging spells off the bars by accident
    deselectOnClick = "0",              -- sticky targeting: clicking the ground keeps your target

    -- Interact key (Ctrl+A): one key loots, talks to NPCs, picks up quest objects
    SoftTargetInteract = "3",

    -- What you see
    showTargetOfTarget = "1",           -- target-of-target frame
    nameplateShowEnemies = "1",         -- enemy nameplates (Classic caps their range at 20 yards)
    nameplateShowClassColor = "1",      -- enemy players' nameplates in class colour (Forever's name for it)
    statusText = "1",                   -- numbers on health / mana bars
    statusTextDisplay = "BOTH",         -- ... as value and percent
    threatWarning = "3",                -- warn before you pull aggro in a group
    threatShowNumeric = "1",            -- threat as a number
    colorChatNamesByClass = "1",        -- names in chat in class colour
    chatBubbles = "1",                  -- speech bubbles over heads
    profanityFilter = "0",              -- show chat as written
    showTutorials = "0",                -- no tutorial popups on new characters

    -- Questing and loot
    autoLootDefault = "1",              -- auto loot
    lootUnderMouse = "1",               -- loot window opens at the cursor
    autoQuestWatch = "1",               -- track new quests automatically
    instantQuestText = "1",             -- quest text appears at once instead of fading in
    combinedBags = "1",                 -- one combined bag window (native Bagnon replacement, if Forever has it)

    -- Camera
    cameraDistanceMaxZoomFactor = "2.6", -- max camera zoom out
    cameraSmoothStyle = "0",            -- camera doesn't swing back behind you on its own

    -- Sound
    Sound_EnableSoundWhenGameIsInBG = "1", -- hear whispers and ready checks while in another window

    -- Developer
    scriptErrors = "1",                 -- show Lua errors (useful while Lazy is untested)
  },

  -- Left out of /lazy export settings: per-computer (graphics, sound device, window) and
  -- per-login (account, realm, last character) values. Lua patterns on the CVar name.
  skip = {
    "^account", "^lastCharacter", "^lastAddon", "^realm", "^portal", "^agentUID", "^launcher",
    "^gx", "^graphics", "^raidGraphics", "^Sound_Output", "^Sound_Input", "^Sound_Voice",
    "^renderScale", "^windowResizeLock", "^MaxFPS", "^maxFPS", "^targetFPS", "^textLocale", "^audioLocale",
  },
}
