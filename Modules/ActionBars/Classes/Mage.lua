-- Modules/ActionBars/Classes/Mage.lua: mage action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.MAGE = {
  -- main bar
  [S.MAIN] = {
    "Frostbolt", "Fireball", "Fire Blast", "Arcane Missiles", "Cone of Cold", {"Arcane Power","Combustion","Icy Veins","Presence of Mind"}, "Blink", "Counterspell", "Shoot" },
  -- armor, conjures, defensives, buffs
  [S.BAR2] = {
    {"Mage Armor","Ice Armor","Frost Armor"}, "Conjure Water", "Conjure Food",
    {"Ice Barrier","Mana Shield"}, "Frost Nova", {"Ice Block","Evocation"}, "Polymorph", {"Remove Curse","Remove Lesser Curse"},
    "Arcane Intellect", {"Amplify Magic","Dampen Magic"} },
}
