-- Modules/ActionBars/Classes/Rogue.lua: rogue action bars. Edit this.
-- Same job per key on every class (see Keybinds/Layout.lua):
--   Fight  W builder | R second attack | Q opener | T finisher | G execute/taunt | X cooldown | C mobility | A interrupt/stealth | Z pull
--   Shift  W heal/defend 1 | R heal/defend 2 | Q emergency | T crowd control | G dispel / cleanse
--   Ctrl   W buff 1 | R buff 2 | Q mount / travel | T food, water, conjure | G Hearthstone (automatic)
--   Modes  1 2 3 forms / stances / auras / aspects / totems / pets   (V B = racials, see Races/)
-- An entry is a spell name, {"First choice", "Fallback"}, or { normal = "Claw", stealth = "Ravage" }
-- (one key, a different spell while stealthed). false = leave that button empty.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.ROGUE = {
  -- Fight
  [S.MAIN] = { "Sinister Strike", "Slice and Dice", "Backstab", "Eviscerate", "Rupture", { "Adrenaline Rush", "Blade Flurry", "Cold Blood" }, "Sprint", "Kick", { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" } },
  -- Fight, stealthed (openers)
  [S.FORM1] = { "Cheap Shot", "Garrote", "Ambush", "Sap", "Pick Pocket", { "Cold Blood", "Adrenaline Rush" }, "Sprint", "Stealth", "Distract" },
  -- Shift: defend, control
  [S.SHIFT] = { "Evasion", "Feint", "Vanish", { "Kidney Shot", "Gouge" }, "Cloak of Shadows" },
  -- Modes: stealth and stuns
  [S.MODES] = { "Stealth", "Blind", "Gouge" },
}
