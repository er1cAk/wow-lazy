-- Modules/ActionBars/Classes/Paladin.lua: paladin action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.PALADIN = {
  -- main bar
  [S.MAIN] = {
    {"Crusader Strike","Judgement"}, "Seal of Righteousness", {"Seal of Command","Seal of the Crusader"}, "Exorcism", "Hammer of Wrath", "Consecration", {"Divine Shield","Divine Protection"}, "Hammer of Justice", {"Holy Shock","Judgement"} },
  -- auras, heals, blessings, mount
  [S.BAR2] = {
    "Devotion Aura", "Retribution Aura", "Concentration Aura",
    "Holy Light", "Flash of Light", "Lay on Hands", "Hammer of Justice", {"Cleanse","Purify"},
    "Blessing of Might", "Blessing of Wisdom", {"Summon Charger","Summon Warhorse"} },
}
