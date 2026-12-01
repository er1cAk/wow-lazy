-- Lib/Macro.lua: create or update per-character macros owned by LazyBars.
-- Used where one key should do two things, e.g. a different spell while stealthed.
local _, ns = ...

ns.Macro = {}

local PREFIX = "LB " -- LazyBars macros start with this, so they're easy to spot and never clash with yours.
local ICON = "INV_Misc_QuestionMark" -- with #showtooltip the game shows the spell's own icon

-- Creates the macro, or rewrites it if it exists. Returns its index, or nil if there's no room.
function ns.Macro.Ensure(name, body)
  local full = (PREFIX .. name):sub(1, 16)
  local index = GetMacroIndexByName(full)
  if index and index > 0 then
    EditMacro(index, full, ICON, body)
    return GetMacroIndexByName(full)
  end
  local _, perChar = GetNumMacros()
  local maxChar = MAX_CHARACTER_MACROS or 18
  if perChar >= maxChar then return nil end
  return CreateMacro(full, ICON, body, true) -- true = this character only
end

-- "/cast [stealth] Ravage; Claw" with a tooltip that follows the spell being cast.
function ns.Macro.StealthBody(stealthSpell, normalSpell)
  return "#showtooltip\n/cast [stealth] " .. stealthSpell .. "; " .. normalSpell
end
