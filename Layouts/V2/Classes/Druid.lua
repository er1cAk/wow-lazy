-- Layouts/V2/Classes/Druid.lua: druid action bars, layout v2. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   1 pull   2 cooldown   3 mobility   (4 racial: see Races/)   5 one more fight spell
--           Q opener   W builder   R second attack   T finisher   A interrupt / stealth   G execute / taunt
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G cleanse   A second cleanse
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure
--   Clicks  [S.CLICKS] = { ... }: what you set once between fights (auras, aspects, armors, pets), in
--           order on a bar without keys.
-- The keyboard is for fighting: forms and stances are clicks on the game's stance bar. The bottom row
-- (Z X C V B) is the game's own (sit, character, bags...).
-- A key holds a spell, { "First choice", "Fallback" }, or a smart entry (see Modules/ActionBars/Macros.lua):
--   { normal = "Claw", stealth = "Ravage" }   another spell while prowling
--   { "Rejuvenation", dropForm = true }        leaves Cat / Bear / Moonkin and casts, one press
--   { lines = { "Nature's Swiftness", "Healing Touch" } }   one press tries each line in turn
--   { clauses = { "[swimming] Aquatic Form", "Travel Form" } }   one /cast with conditions
-- Shift and Ctrl are the same in every form, except keys a form names itself: [S.FORM3] = { Q = ... }
-- inside the Shift plan is Shift Q in Bear Form. Leave a key out to keep its button empty.
-- Friendly spells go to the friend under the mouse, else your friendly target, else you: that's the
-- game's mouseover and self cast, which /lazy turns on (Settings), not a macro.
-- The highest known rank is used; unlearned spells are skipped and listed in chat.
local _, ns = ...
local L = ns.Layouts.v2
local S = L.SLOT

L.CLASSES.DRUID = {
  -- Fight, caster (no form)
  [S.MAIN] = {
    Q = "Starfire",  W = "Wrath",  R = "Moonfire",  T = "Insect Swarm",
    A = "Hibernate",  G = "Hurricane",
    ["1"] = "Faerie Fire",  ["2"] = "Innervate",  ["3"] = "Barkskin",
  },
  -- 1 is Faerie Fire in every form (it works in Cat and Bear and lowers armor).
  -- Cat 2: Shifting Power, the talent that replaced Tiger's Fury. Cat 3: the Cat version of Feral Charge
  -- (talent) to jump in, else Dash.
  -- Fight, Cat Form (W/R turn into Ravage/Pounce while prowling)
  [S.FORM1] = {
    Q = "Shred",  W = { normal = "Claw", stealth = "Ravage" },  R = { normal = "Rake", stealth = "Pounce" },  T = "Rip",
    A = "Prowl",  G = "Ferocious Bite",
    ["1"] = "Faerie Fire",  ["2"] = "Shifting Power",  ["3"] = { "Feral Charge", "Dash" },
  },
  -- Fight, prowling (only if the client swaps bars for Prowl)
  [S.FORM2] = {
    Q = "Shred",  W = { "Ravage", "Claw" },  R = { "Pounce", "Rake" },  T = "Rip",
    A = "Prowl",  G = "Ferocious Bite",
    ["1"] = "Faerie Fire",  ["2"] = "Shifting Power",  ["3"] = { "Feral Charge", "Dash" },
  },
  -- Bear keys do the warrior's Defensive Stance jobs: Q Heroic Strike -> Maul, W Sunder Armor -> Lacerate,
  -- R Revenge -> Swipe, T Shield Slam -> Primal Bite. Demoralizing Roar is on Ctrl T, like the warrior's shouts.
  -- Fight, Bear Form
  [S.FORM3] = {
    Q = "Maul",  W = { "Lacerate", "Maul" },  R = "Swipe",  T = "Primal Bite",
    A = "Bash",  G = "Growl",
    ["1"] = "Faerie Fire",  ["2"] = "Enrage",  ["3"] = "Feral Charge",
  },
  -- Heals and the dispel leave Cat or Bear and cast in one press. Q (emergency): Nature's Swiftness +
  -- Healing Touch in one press (the Restoration talent; else plain Healing Touch); in Cat Barkskin (it works
  -- in every form in Forever), in Bear Frenzied Regeneration. W in Cat: Cower, in Bear: Barkskin.
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = { lines = { "Nature's Swiftness", "Healing Touch" }, dropForm = true },
    W = { "Rejuvenation", dropForm = true },  R = { "Regrowth", dropForm = true },
    T = { "Entangling Roots", dropForm = true },
    G = { "Abolish Poison", "Cure Poison", dropForm = true },  A = { "Remove Curse", dropForm = true },
    [S.FORM1] = { Q = "Barkskin",  W = "Cower" },                                            -- Cat
    [S.FORM2] = { Q = "Barkskin",  W = "Cower" },                                            -- prowling
    [S.FORM3] = { Q = "Frenzied Regeneration",  W = "Barkskin",  T = "Challenging Roar" },  -- Bear: heal yourself, taunt all
  },
  -- Resurrects are on the mouse: Shift+Middle Revive, Ctrl+Middle Rebirth on a party frame
  -- (RaidFrames/ClickCasting/Druid.lua).
  -- Ctrl Q is one travel key: Aquatic Form in water, Cat Form indoors, Travel Form outdoors; Dash in Cat.
  -- Ctrl: buffs, utility (T: Nature's Grasp, Bear T: Demoralizing Roar; Cat R: Track Humanoids)
  [S.CTRL] = {
    Q = { clauses = { "[swimming] Aquatic Form", "[indoors] Cat Form", "[outdoors] Travel Form", "Cat Form" } },
    W = { "Mark of the Wild", dropForm = true },  R = { "Thorns", dropForm = true },  T = "Nature's Grasp",
    [S.FORM1] = { Q = "Dash",  R = "Track Humanoids" },  -- Cat
    [S.FORM2] = { Q = "Dash",  R = "Track Humanoids" },  -- prowling
    [S.FORM3] = { T = "Demoralizing Roar" },             -- Bear
  },
  -- Clicks: Teleport: Moonglade. Forms are on the game's stance bar.
  [S.CLICKS] = { "Teleport: Moonglade" },
}
