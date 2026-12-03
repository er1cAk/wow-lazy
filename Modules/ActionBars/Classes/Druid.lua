-- Modules/ActionBars/Classes/Druid.lua: druid action bars. Edit this.
-- Written the way the keys sit on the keyboard. Every class gives each key the same job:
--   Fight   Q opener   W builder   R second attack   T finisher
--           A interrupt / stealth   G execute / taunt
--           Z pull     X cooldown  C mobility
--   Shift + Q emergency   W heal/defend 1   R heal/defend 2   T crowd control   G dispel
--   Ctrl  + Q mount/travel   W buff 1   R buff 2   T food/water/conjure
--   Modes   1 2 3 auras / aspects / totems / pets   (V B racials: see Races/)
-- The keyboard is for fighting. Switching form or stance on purpose is a click on the game's stance bar;
-- a form key here only takes you back into a form from caster form ([noform]), never out of one.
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
local S = ns.ActionBars.SLOT

ns.ActionBars.CLASSES.DRUID = {
  -- Fight, caster (no form)
  [S.MAIN] = {
    Q = "Starfire",  W = "Wrath",  R = "Moonfire",  T = "Insect Swarm",
    A = "Hibernate",  G = "Hurricane",
    Z = "Faerie Fire",  X = "Innervate",  C = "Barkskin",
  },
  -- Z is Faerie Fire in every form (it works in Cat and Bear and lowers armor).
  -- Cat X: Shifting Power, the talent that replaced Tiger's Fury. Cat C: the Cat version of Feral Charge
  -- (talent) to jump in, else Dash.
  -- Fight, Cat Form (W/R turn into Ravage/Pounce while prowling)
  [S.FORM1] = {
    Q = "Shred",  W = { normal = "Claw", stealth = "Ravage" },  R = { normal = "Rake", stealth = "Pounce" },  T = "Rip",
    A = "Prowl",  G = "Ferocious Bite",
    Z = "Faerie Fire",  X = "Shifting Power",  C = { "Feral Charge", "Dash" },
  },
  -- Fight, prowling (only if the client swaps bars for Prowl)
  [S.FORM2] = {
    Q = "Shred",  W = { "Ravage", "Claw" },  R = { "Pounce", "Rake" },  T = "Rip",
    A = "Prowl",  G = "Ferocious Bite",
    Z = "Faerie Fire",  X = "Shifting Power",  C = { "Feral Charge", "Dash" },
  },
  -- Bear keys do the warrior's Defensive Stance jobs: Q Heroic Strike -> Maul, W Sunder Armor -> Lacerate,
  -- R Revenge -> Swipe, T Shield Slam -> Primal Bite. Demoralizing Roar is on Ctrl T, like the warrior's shouts.
  -- Fight, Bear Form
  [S.FORM3] = {
    Q = "Maul",  W = { "Lacerate", "Maul" },  R = "Swipe",  T = "Primal Bite",
    A = "Bash",  G = "Growl",
    Z = "Faerie Fire",  X = "Enrage",  C = "Feral Charge",
  },
  -- Heals and the dispel leave Cat or Bear and cast in one press. Q (emergency): Nature's Swiftness +
  -- Healing Touch in one press (the Restoration talent; else plain Healing Touch); in Cat Barkskin (it works
  -- in every form in Forever), in Bear Frenzied Regeneration. W in Cat: Cower, in Bear: Barkskin.
  -- Shift: heal, defend, control
  [S.SHIFT] = {
    Q = { lines = { "Nature's Swiftness", "Healing Touch" }, dropForm = true },
    W = { "Rejuvenation", dropForm = true },  R = { "Regrowth", dropForm = true },
    T = { "Entangling Roots", dropForm = true },  G = { "Remove Curse", "Abolish Poison", "Cure Poison", dropForm = true },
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
  -- Back into a form after a heal or a dispel (they leave the form): only from caster form, so a slip
  -- in Cat or Bear does nothing. Cat to Bear and the rest: click the stance bar. Travel: Ctrl Q.
  [S.MODES] = {
    ["1"] = "[noform] Cat Form",  ["2"] = { cond = "[noform]", spell = { "Dire Bear Form", "Bear Form" } },
    ["3"] = "[noform] Moonkin Form",
  },
}
