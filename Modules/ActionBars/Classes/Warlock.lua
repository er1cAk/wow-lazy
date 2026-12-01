-- Modules/ActionBars/Classes/Warlock.lua: warlock action bars. Edit this.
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

ns.ActionBars.CLASSES.WARLOCK = {
  -- Fight
  [S.MAIN] = { "Shadow Bolt", "Corruption", "Immolate", "Curse of Agony", "Drain Soul", "Life Tap", "Howl of Terror", "Drain Life", "Shoot" },
  -- Shift: heal, defend, control
  [S.SHIFT] = { "Health Funnel", "Shadow Ward", "Death Coil", "Fear", "Banish" },
  -- Ctrl: buffs, mount, healthstone
  [S.CTRL] = { { "Demon Armor", "Demon Skin" }, "Unending Breath", { "Summon Dreadsteed", "Summon Felsteed" }, "Create Healthstone" },
  -- Modes: demons
  [S.MODES] = { "Summon Imp", "Summon Voidwalker", { "Summon Felhunter", "Summon Succubus" } },
}
