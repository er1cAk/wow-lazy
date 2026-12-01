-- Modules/ActionBars/Classes/Warlock.lua: warlock action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.WARLOCK = {
  -- main bar
  [S.MAIN] = {
    "Shadow Bolt", "Corruption", "Immolate", "Curse of Agony", "Drain Soul", "Life Tap", "Death Coil", "Drain Life", "Shoot" },
  -- pets, defensives, CC, mount
  [S.BAR2] = {
    {"Summon Voidwalker","Summon Imp"}, "Summon Imp", {"Summon Felhunter","Summon Succubus"},
    {"Demon Armor","Demon Skin"}, "Health Funnel", "Shadow Ward", "Fear", "Howl of Terror",
    "Unending Breath", "Drain Mana", {"Summon Dreadsteed","Summon Felsteed"} },
}
