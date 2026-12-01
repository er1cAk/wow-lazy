-- Lib/Spellbook.lua: find spells the character knows and put them on the cursor.
-- Stateless helper. Works with both the modern C_SpellBook API and the older Classic globals.
local _, ns = ...

local Spellbook = {}
ns.Spellbook = Spellbook

-- Returns name -> entry. Ranks are listed lowest first, so the last one seen is the highest rank.
function Spellbook.Scan()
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

function Spellbook.Pickup(entry)
  if entry.modern then
    C_SpellBook.PickupSpellBookItem(entry.index, Enum.SpellBookSpellBank.Player)
  elseif PickupSpellBookItem then
    PickupSpellBookItem(entry.index, BOOKTYPE_SPELL or "spell")
  else
    PickupSpell(entry.index, BOOKTYPE_SPELL or "spell")
  end
end
