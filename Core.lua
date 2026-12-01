-- Core.lua: spellbook scan, bar filling, keybinds and the /lazy command.
local ADDON, ns = ...

local function say(msg) print("|cff66ccff" .. ADDON .. ":|r " .. msg) end

-- Name -> spellbook entry. Ranks are listed lowest first, so the last one seen is the highest rank.
local function scanSpellbook()
  local book = {}
  if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines and Enum and Enum.SpellBookSpellBank then
    local bank = Enum.SpellBookSpellBank.Player
    for line = 1, C_SpellBook.GetNumSpellBookSkillLines() do
      local info = C_SpellBook.GetSpellBookSkillLineInfo(line)
      if info then
        for i = info.itemIndexOffset + 1, info.itemIndexOffset + info.numSpellBookItems do
          local name = C_SpellBook.GetSpellBookItemName(i, bank)
          if name then book[name] = { index = i, modern = true } end
        end
      end
    end
  else
    for tab = 1, GetNumSpellTabs() do
      local _, _, offset, num = GetSpellTabInfo(tab)
      for i = offset + 1, offset + num do
        local name = GetSpellBookItemName(i, BOOKTYPE_SPELL or "spell")
        if name then book[name] = { index = i } end
      end
    end
  end
  return book
end

local function pickup(entry)
  if entry.modern then
    C_SpellBook.PickupSpellBookItem(entry.index, Enum.SpellBookSpellBank.Player)
  elseif PickupSpellBookItem then
    PickupSpellBookItem(entry.index, BOOKTYPE_SPELL or "spell")
  else
    PickupSpell(entry.index, BOOKTYPE_SPELL or "spell")
  end
end

local function place(book, slot, choices, missing)
  if type(choices) == "string" then choices = { choices } end
  for _, name in ipairs(choices) do
    local entry = book[name]
    if entry then
      ClearCursor()
      pickup(entry)
      PlaceAction(slot)
      ClearCursor()
      return
    end
  end
  missing[#missing + 1] = choices[1]
end

function ns.SetBindings()
  for key, action in pairs(ns.MOVEMENT) do SetBinding(key, action) end
  for i, key in ipairs(ns.MAIN_KEYS) do SetBinding(key, "ACTIONBUTTON" .. i) end
  for i, key in ipairs(ns.BAR2_KEYS) do SetBinding(key, "MULTIACTIONBAR1BUTTON" .. i) end
  for key, action in pairs(ns.EXTRA_BINDS) do SetBinding(key, action) end
  SaveBindings(1) -- account-wide, so every character gets them
end

function ns.FillBars()
  local _, class = UnitClass("player")
  local plan = ns.CLASSES[class]
  if not plan then say("no plan for class " .. tostring(class) .. " yet.") return end
  local book = scanSpellbook()
  local missing = {}
  for start, list in pairs(plan) do
    for i, choices in ipairs(list) do place(book, start + i - 1, choices, missing) end
  end
  ClearCursor()
  PickupItem(ns.HEARTHSTONE)
  if CursorHasItem() then PlaceAction(ns.SLOT.BAR3) end
  ClearCursor()
  if #missing > 0 then
    say("not learned yet (run /lazy again later): " .. table.concat(missing, ", "))
  end
end

SLASH_LAZYBARS1 = "/lazy"
SlashCmdList.LAZYBARS = function(arg)
  if InCombatLockdown() then say("leave combat first.") return end
  arg = (arg or ""):lower()
  if arg == "binds" then
    ns.SetBindings(); say("keybinds set.")
  elseif arg == "bars" then
    ns.FillBars(); say("action bars filled.")
  elseif arg == "help" then
    say("/lazy = binds + bars, /lazy binds = keybinds only, /lazy bars = action bars only")
  else
    ns.SetBindings(); ns.FillBars()
    say("done. Turn on Action Bar 2 and 3 in Options > Action Bars if you can't see them.")
  end
end
