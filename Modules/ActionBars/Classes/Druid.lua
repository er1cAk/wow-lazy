-- Modules/ActionBars/Classes/Druid.lua: druid action bars. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   Q opener   W builder   R second attack   T finisher
--           A interrupt / stealth   G execute / taunt
--           Z pull     X cooldown  C mobility
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G dispel
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure   G Hearthstone (automatic)
--   Modes   1 2 3 forms / stances / auras / aspects / totems / pets   (V B racials: see Races/)
-- A spell is a name, { "First choice", "Fallback" }, or { normal = "Claw", stealth = "Ravage" }
-- (a different spell while stealthed). Leave a key out to keep its button empty.
-- Shift and Ctrl are the same in every form, except keys a form names itself: [S.FORM3] = { Q = ... }
-- inside the Shift plan is Shift Q in Bear Form.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.DRUID = {
  -- Fight, caster (no form)
  [S.MAIN] = {
    Q = "Starfire",  W = "Wrath",  R = "Moonfire",  T = "Insect Swarm",
    A = "Hibernate",  G = "Hurricane",
    Z = "Faerie Fire",  X = "Innervate",  C = "Barkskin",
  },
  -- Z is Faerie Fire in every form (it works in Cat and Bear and lowers armor).
  -- Cat X: Shifting Power, the talent that replaced Tiger's Fury in Forever.
  -- Fight, Cat Form (W/R turn into Ravage/Pounce while prowling)
  [S.FORM1] = {
    Q = "Shred",  W = { normal = "Claw", stealth = "Ravage" },  R = { normal = "Rake", stealth = "Pounce" },  T = "Rip",
    A = "Prowl",  G = "Ferocious Bite",
    Z = "Faerie Fire",  X = "Shifting Power",  C = "Dash",
  },
  -- Fight, prowling (only if the client swaps bars for Prowl)
  [S.FORM2] = {
    Q = "Shred",  W = { "Ravage", "Claw" },  R = { "Pounce", "Rake" },  T = "Rip",
    A = "Prowl",  G = "Ferocious Bite",
    Z = "Faerie Fire",  X = "Shifting Power",  C = "Dash",
  },
  -- Bear keys do the warrior's Defensive Stance jobs: Q Heroic Strike -> Maul, W Sunder Armor -> Lacerate,
  -- R Revenge -> Swipe, T Shield Slam -> Primal Bite. Demoralizing Roar is on Ctrl T, like the warrior's shouts.
  -- Fight, Bear Form
  [S.FORM3] = {
    Q = "Maul",  W = { "Lacerate", "Maul" },  R = "Swipe",  T = "Primal Bite",
    A = "Bash",  G = "Growl",
    Z = "Faerie Fire",  X = "Enrage",  C = "Feral Charge",
  },
  -- Caster heals don't work in Cat or Bear, so there Shift Q and T cast the form's own spell.
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = "Healing Touch",  W = "Rejuvenation",  R = "Regrowth",  T = "Entangling Roots",  G = { "Remove Curse", "Abolish Poison", "Cure Poison" },
    [S.FORM1] = { Q = "Cower" },                                           -- Cat: drop threat
    [S.FORM2] = { Q = "Cower" },                                           -- prowling
    [S.FORM3] = { Q = "Frenzied Regeneration",  T = "Challenging Roar" },  -- Bear: heal yourself, taunt all
  },
  -- Resurrects are on the mouse: Shift+Middle Revive, Ctrl+Middle Rebirth on a party frame
  -- (RaidFrames/ClickCasting/Druid.lua).
  -- Ctrl: buffs, utility (T: Nature's Grasp, Bear T: Demoralizing Roar, a shout like the warrior's; Cat R: Track Humanoids)
  [S.CTRL] = {
    Q = "Aquatic Form",  W = "Mark of the Wild",  R = "Thorns",  T = "Nature's Grasp",
    [S.FORM1] = { R = "Track Humanoids" },  -- Cat
    [S.FORM2] = { R = "Track Humanoids" },  -- prowling
    [S.FORM3] = { T = "Demoralizing Roar" },  -- Bear
  },
  -- Modes: forms
  [S.MODES] = {
    ["1"] = "Cat Form",  ["2"] = { "Dire Bear Form", "Bear Form" },  ["3"] = { "Moonkin Form", "Travel Form" },
  },
}
