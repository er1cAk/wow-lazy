-- Modules/ActionBars/Classes/Druid.lua: druid action bars. Edit this.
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

ns.ActionBars.CLASSES.DRUID = {
  -- Fight, caster (no form)
  [S.MAIN] = { "Wrath", "Moonfire", "Starfire", "Insect Swarm", "Hurricane", "Innervate", "Barkskin", "Hibernate", "Faerie Fire" },
  -- Fight, Cat Form (W/R turn into Ravage/Pounce while prowling)
  [S.FORM1] = { { normal = "Claw", stealth = "Ravage" }, { normal = "Rake", stealth = "Pounce" }, "Shred", "Rip", "Ferocious Bite", "Tiger's Fury", "Dash", "Prowl", "Faerie Fire (Feral)" },
  -- Fight, prowling (only if the client swaps bars for Prowl)
  [S.FORM2] = { { "Ravage", "Claw" }, { "Pounce", "Rake" }, "Shred", "Rip", "Ferocious Bite", "Tiger's Fury", "Dash", "Prowl", "Faerie Fire (Feral)" },
  -- Fight, Bear Form
  [S.FORM3] = { "Maul", "Swipe", "Demoralizing Roar", "Challenging Roar", "Growl", "Enrage", "Feral Charge", "Bash", "Faerie Fire (Feral)" },
  -- Shift: heal, defend, control
  [S.SHIFT] = { "Rejuvenation", "Regrowth", "Healing Touch", "Entangling Roots", { "Remove Curse", "Abolish Poison", "Cure Poison" } },
  -- Ctrl: buffs, utility
  [S.CTRL] = { "Mark of the Wild", "Thorns", "Aquatic Form", "Omen of Clarity" },
  -- Modes: forms
  [S.MODES] = { "Cat Form", { "Dire Bear Form", "Bear Form" }, { "Moonkin Form", "Travel Form" } },
}
