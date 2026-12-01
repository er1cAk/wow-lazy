-- Modules/ActionBars/Classes/Shaman.lua: shaman action bars. Edit this.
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

ns.ActionBars.CLASSES.SHAMAN = {
  -- Fight
  [S.MAIN] = { "Lightning Bolt", "Flame Shock", "Stormstrike", "Chain Lightning", "Frost Shock", { "Elemental Mastery", "Shamanistic Rage" }, "Ghost Wolf", "Earth Shock", "Purge" },
  -- Shift: heal, control
  [S.SHIFT] = { { "Lesser Healing Wave", "Healing Wave" }, "Chain Heal", "Healing Wave", "Earthbind Totem", { "Cure Poison", "Cure Disease" } },
  -- Ctrl: shields, weapon, utility
  [S.CTRL] = { { "Water Shield", "Lightning Shield" }, { "Windfury Weapon", "Flametongue Weapon", "Rockbiter Weapon" }, false, "Water Walking" },
  -- Modes: totems
  [S.MODES] = { "Searing Totem", { "Strength of Earth Totem", "Stoneskin Totem" }, { "Mana Spring Totem", "Healing Stream Totem" } },
}
