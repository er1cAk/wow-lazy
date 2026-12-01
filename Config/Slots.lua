-- Config/Slots.lua: first action slot of each bar (Classic numbering) and fixed items.
local _, ns = ...

ns.SLOT = {
  MAIN = 1,   -- main bar, no form
  FORM1 = 73, -- cat form / battle stance / rogue stealth
  FORM2 = 85, -- druid prowl / defensive stance
  FORM3 = 97, -- bear form / berserker stance
  BAR2 = 61,  -- Action Bar 2 (bottom left)
  BAR3 = 49,  -- Action Bar 3 (bottom right)
}

-- Items placed on fixed slots: slot = itemID
ns.ITEMS = {
  [ns.SLOT.BAR3] = 6948, -- Hearthstone (Ctrl+G)
}
