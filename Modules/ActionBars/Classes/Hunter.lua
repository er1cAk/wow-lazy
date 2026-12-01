-- Modules/ActionBars/Classes/Hunter.lua: hunter action bars. Edit this.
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

ns.ActionBars.CLASSES.HUNTER = {
  -- Fight
  [S.MAIN] = { { "Steady Shot", "Arcane Shot" }, "Serpent Sting", "Hunter's Mark", { "Aimed Shot", "Multi-Shot" }, "Raptor Strike", "Rapid Fire", "Disengage", { "Scatter Shot", "Intimidation" }, "Concussive Shot" },
  -- Shift: pet heal, defend, control
  [S.SHIFT] = { "Mend Pet", "Feign Death", "Deterrence", "Freezing Trap", "Tranquilizing Shot" },
  -- Ctrl: buffs, pet
  [S.CTRL] = { "Trueshot Aura", "Call Pet", false, "Revive Pet" },
  -- Modes: aspects
  [S.MODES] = { "Aspect of the Hawk", "Aspect of the Monkey", "Aspect of the Cheetah" },
}
