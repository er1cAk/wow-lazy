-- Modules/ActionBars/Classes/Paladin.lua: paladin action bars. Edit this.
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

ns.ActionBars.CLASSES.PALADIN = {
  -- Fight
  [S.MAIN] = { { "Crusader Strike", "Judgement" }, "Seal of Righteousness", { "Seal of Command", "Seal of the Crusader" }, { "Holy Shock", "Consecration" }, "Hammer of Wrath", { "Avenging Wrath", "Consecration" }, { "Divine Shield", "Divine Protection" }, "Hammer of Justice", { "Exorcism", "Judgement" } },
  -- Shift: heal, defend, control
  [S.SHIFT] = { "Flash of Light", "Holy Light", "Lay on Hands", { "Repentance", "Turn Undead" }, { "Cleanse", "Purify" } },
  -- Ctrl: blessings, mount
  [S.CTRL] = { { "Blessing of Kings", "Blessing of Might" }, "Blessing of Wisdom", { "Summon Charger", "Summon Warhorse" }, "Blessing of Protection" },
  -- Modes: auras
  [S.MODES] = { "Devotion Aura", "Retribution Aura", "Concentration Aura" },
}
