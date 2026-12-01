-- Modules/ActionBars/Classes/Shaman.lua: shaman action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.SHAMAN = {
  -- main bar
  [S.MAIN] = {
    "Lightning Bolt", "Earth Shock", "Flame Shock", "Stormstrike", "Chain Lightning", {"Elemental Mastery","Shamanistic Rage"}, "Ghost Wolf", "Frost Shock", "Purge" },
  -- totems, heals, shields, weapon
  [S.BAR2] = {
    "Searing Totem", {"Strength of Earth Totem","Stoneskin Totem"}, {"Mana Spring Totem","Healing Stream Totem"},
    {"Lesser Healing Wave","Healing Wave"}, "Healing Wave", "Chain Heal", "Earthbind Totem", {"Cure Poison","Cure Disease"},
    {"Water Shield","Lightning Shield"}, {"Windfury Weapon","Flametongue Weapon","Rockbiter Weapon"} },
}
