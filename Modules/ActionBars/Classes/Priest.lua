-- Modules/ActionBars/Classes/Priest.lua: priest action bars. Edit this.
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

ns.ActionBars.CLASSES.PRIEST = {
  -- Fight
  [S.MAIN] = { { "Mind Flay", "Smite" }, "Shadow Word: Pain", "Mind Blast", { "Devouring Plague", "Holy Fire" }, "Shadow Word: Death", { "Power Infusion", "Inner Focus" }, "Fade", "Silence", "Shoot" },
  -- Shift: heal, defend, control
  [S.SHIFT] = { { "Flash Heal", "Lesser Heal" }, "Renew", { "Greater Heal", "Heal", "Lesser Heal" }, "Psychic Scream", "Dispel Magic" },
  -- Ctrl: buffs
  [S.CTRL] = { "Power Word: Fortitude", { "Divine Spirit", "Shadow Protection" }, false, "Inner Fire" },
  -- Modes
  [S.MODES] = { "Shadowform", "Power Word: Shield", { "Abolish Disease", "Cure Disease" } },
}
