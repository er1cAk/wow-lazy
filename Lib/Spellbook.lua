-- Lib/Spellbook.lua: find spells the character knows and put them on the cursor.
-- Stateless helper. Works with both the modern C_SpellBook API and the older Classic globals.
local _, ns = ...

local Spellbook = {}
ns.Spellbook = Spellbook

-- Returns name -> { index, spellID, modern }. Ranks are listed lowest first, so the last one seen is the highest rank.
function Spellbook.Scan()
  local book = {}
  if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines and Enum and Enum.SpellBookSpellBank then
    local bank = Enum.SpellBookSpellBank.Player
    for line = 1, C_SpellBook.GetNumSpellBookSkillLines() do
      local info = C_SpellBook.GetSpellBookSkillLineInfo(line)
      if info then
        for i = info.itemIndexOffset + 1, info.itemIndexOffset + info.numSpellBookItems do
          local name = C_SpellBook.GetSpellBookItemName(i, bank)
          if name then
            local info2 = C_SpellBook.GetSpellBookItemInfo and C_SpellBook.GetSpellBookItemInfo(i, bank)
            book[name] = { index = i, modern = true, spellID = info2 and (info2.spellID or info2.actionID) }
          end
        end
      end
    end
  else
    for tab = 1, GetNumSpellTabs() do
      local _, _, offset, num = GetSpellTabInfo(tab)
      for i = offset + 1, offset + num do
        local name = GetSpellBookItemName(i, BOOKTYPE_SPELL or "spell")
        if name then
          local id = GetSpellBookItemInfo and select(2, GetSpellBookItemInfo(i, BOOKTYPE_SPELL or "spell"))
          book[name] = { index = i, spellID = id }
        end
      end
    end
  end
  return book
end

-- choices: a spell name or a list of fallbacks. Returns the first known entry and its name,
-- or nil and the first (preferred) name, for "not learned yet" messages.
function Spellbook.FindFirst(book, choices)
  if type(choices) == "string" then choices = { choices } end
  for _, name in ipairs(choices) do
    if book[name] then return book[name], name end
  end
  return nil, choices[1]
end

function Spellbook.Pickup(entry)
  if entry.modern then
    C_SpellBook.PickupSpellBookItem(entry.index, Enum.SpellBookSpellBank.Player)
  elseif PickupSpellBookItem then
    PickupSpellBookItem(entry.index, BOOKTYPE_SPELL or "spell")
  else
    PickupSpell(entry.index, BOOKTYPE_SPELL or "spell")
  end
end
