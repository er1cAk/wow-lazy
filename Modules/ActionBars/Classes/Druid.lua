-- Modules/ActionBars/Classes/Druid.lua: druid action bar plan.
-- Each list is in key order: W, R, Q, T, G, X, C, A, Z (Bar 2: 1, 2, 3, Shift W/R/Q/T/G, Ctrl W/R/Q/T).
-- An entry is a spell name or {"First choice", "Fallback"}; the first known spell is used, highest rank.
-- { normal = "Claw", stealth = "Ravage" }: one key, Ravage while prowling and Claw otherwise (a small macro).
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.DRUID = {
  -- caster
  [S.MAIN] = {
    "Wrath", "Moonfire", "Starfire", "Insect Swarm", "Hurricane", "Innervate", "Barkskin", "Hibernate", "Faerie Fire" },
  -- Cat Form (W and R switch to the Prowl openers while stealthed)
  [S.FORM1] = {
    { normal = "Claw", stealth = "Ravage" }, { normal = "Rake", stealth = "Pounce" }, "Shred", "Rip", "Ferocious Bite", "Tiger's Fury", "Dash", "Prowl", "Faerie Fire (Feral)" },
  -- Prowl bar: only used if the client switches bars while prowling (modern client does; Classic doesn't)
  [S.FORM2] = {
    {"Ravage","Claw"}, {"Pounce","Rake"}, "Shred", "Rip", "Ferocious Bite", "Tiger's Fury", "Dash", "Prowl", "Faerie Fire (Feral)" },
  -- Bear Form
  [S.FORM3] = {
    "Maul", "Swipe", "Demoralizing Roar", "Bash", "Growl", "Enrage", "Feral Charge", "Frenzied Regeneration", "Faerie Fire (Feral)" },
  -- forms, heals, buffs
  [S.BAR2] = {
    "Cat Form", {"Dire Bear Form","Bear Form"}, "Travel Form",
    "Rejuvenation", "Regrowth", "Healing Touch", "Entangling Roots", {"Remove Curse","Abolish Poison","Cure Poison"},
    "Mark of the Wild", "Thorns" },
}
