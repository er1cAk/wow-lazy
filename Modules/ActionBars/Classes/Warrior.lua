-- Modules/ActionBars/Classes/Warrior.lua: warrior action bars. Edit this.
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

ns.ActionBars.CLASSES.WARRIOR = {
  -- Fight, Battle Stance
  [S.FORM1] = { "Heroic Strike", "Rend", "Overpower", { "Mortal Strike", "Bloodthirst", "Shield Slam" }, "Execute", "Bloodrage", "Charge", "Shield Bash", { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" } },
  -- Fight, Defensive Stance (tank)
  [S.FORM2] = { "Sunder Armor", "Revenge", "Heroic Strike", { "Shield Slam", "Bloodthirst", "Mortal Strike" }, "Taunt", "Bloodrage", { "Intervene", "Charge" }, "Shield Bash", { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" } },
  -- Fight, Berserker Stance
  [S.FORM3] = { "Heroic Strike", "Whirlwind", "Cleave", { "Bloodthirst", "Mortal Strike" }, "Execute", { "Recklessness", "Bloodrage" }, "Intercept", "Pummel", { "Shoot Bow", "Shoot Gun", "Shoot Crossbow", "Throw" } },
  -- Shift: defend, control
  [S.SHIFT] = { "Shield Block", "Shield Wall", "Last Stand", { "Intimidating Shout", "Hamstring" }, "Berserker Rage" },
  -- Ctrl: shouts, utility
  [S.CTRL] = { "Battle Shout", "Demoralizing Shout", false, "Thunder Clap" },
  -- Modes: stances
  [S.MODES] = { "Battle Stance", "Defensive Stance", "Berserker Stance" },
}
