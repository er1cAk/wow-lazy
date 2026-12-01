-- Modules/ActionBars/Classes/Warrior.lua: warrior action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.WARRIOR = {
  -- Battle Stance
  [S.FORM1] = {
    "Heroic Strike", "Rend", "Overpower", {"Mortal Strike","Bloodthirst","Shield Slam"}, "Execute", "Bloodrage", "Charge", {"Pummel","Shield Bash"}, {"Shoot Bow","Shoot Gun","Shoot Crossbow","Throw"} },
  -- Defensive Stance
  [S.FORM2] = {
    "Heroic Strike", "Sunder Armor", "Revenge", {"Shield Slam","Mortal Strike","Bloodthirst"}, "Taunt", "Bloodrage", "Intervene", "Shield Bash", {"Shoot Bow","Shoot Gun","Shoot Crossbow","Throw"} },
  -- Berserker Stance
  [S.FORM3] = {
    "Heroic Strike", "Whirlwind", "Cleave", {"Bloodthirst","Mortal Strike"}, "Execute", {"Berserker Rage","Bloodrage"}, "Intercept", "Pummel", {"Shoot Bow","Shoot Gun","Shoot Crossbow","Throw"} },
  -- stances, defensives, shouts
  [S.BAR2] = {
    "Battle Stance", "Defensive Stance", "Berserker Stance",
    "Shield Block", "Shield Wall", "Last Stand", "Hamstring", "Thunder Clap",
    "Battle Shout", "Demoralizing Shout" },
}
