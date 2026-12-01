-- Modules/ActionBars/Classes/Mage.lua: mage action bars. Edit this.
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

ns.ActionBars.CLASSES.MAGE = {
  -- Fight
  [S.MAIN] = { "Frostbolt", "Fireball", "Fire Blast", { "Pyroblast", "Arcane Missiles" }, "Cone of Cold", { "Arcane Power", "Combustion", "Icy Veins", "Presence of Mind" }, "Blink", "Counterspell", "Shoot" },
  -- Shift: defend, control
  [S.SHIFT] = { { "Ice Barrier", "Mana Shield" }, "Frost Nova", { "Ice Block", "Evocation" }, "Polymorph", { "Remove Curse", "Remove Lesser Curse" } },
  -- Ctrl: buffs, conjure
  [S.CTRL] = { "Arcane Intellect", { "Amplify Magic", "Dampen Magic" }, false, "Conjure Water" },
  -- Modes: armor, conjure
  [S.MODES] = { { "Ice Armor", "Frost Armor" }, "Mage Armor", "Conjure Food" },
}
