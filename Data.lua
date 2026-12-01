-- Data.lua: the layout and the per-class spell plans. This is the file to edit.
local _, ns = ...

-- Key layout (same for every class). See docs/KEYBINDS.md.
ns.MAIN_KEYS = { "W", "R", "Q", "T", "G", "X", "C", "A", "Z" } -- main bar slots 1-9
ns.BAR2_KEYS = { "1", "2", "3", "SHIFT-W", "SHIFT-R", "SHIFT-Q", "SHIFT-T", "SHIFT-G",
                 "CTRL-W", "CTRL-R", "CTRL-Q", "CTRL-T" }          -- Action Bar 2 slots 1-12
ns.MOVEMENT = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" }
ns.EXTRA_BINDS = {
  ["CTRL-G"] = "MULTIACTIONBAR2BUTTON1",
  ["ALT-1"] = "TARGETSELF",
  ["ALT-2"] = "TARGETPARTYMEMBER1",
  ["ALT-3"] = "TARGETPARTYMEMBER2",
  ["ALT-4"] = "TARGETPARTYMEMBER3",
  ["ALT-5"] = "TARGETPARTYMEMBER4",
}

-- First action slot of each bar.
local MAIN, FORM1, FORM2, FORM3, BAR2 = 1, 73, 85, 97, 61
ns.SLOT = {
  MAIN = MAIN,   -- main bar, no form
  FORM1 = FORM1, -- cat form / battle stance / rogue stealth
  FORM2 = FORM2, -- druid prowl / defensive stance
  FORM3 = FORM3, -- bear form / berserker stance
  BAR2 = BAR2,   -- Action Bar 2 (bottom left)
  BAR3 = 49,     -- Action Bar 3 (bottom right)
}
ns.HEARTHSTONE = 6948

-- Each entry is a spell name, or a list of names in order of preference.
-- The first spell the character knows is used, at its highest rank.
--
-- Main bar roles:  W filler | R second | Q third/opener | T finisher | G execute/taunt
--                  X cooldown | C gap closer/escape | A stealth/interrupt | Z ranged pull/debuff
-- Bar 2 roles:     1-3 forms/stances/pets | Shift-W/R/Q heals or defensives | Shift-T CC
--                  Shift-G dispel | Ctrl-W/R buffs | Ctrl-Q mount | Ctrl-T free
ns.CLASSES = {
  DRUID = {
    [MAIN] = { "Wrath", "Moonfire", "Starfire", "Insect Swarm", "Hurricane", "Innervate", "Barkskin", "Hibernate", "Faerie Fire" },
    [FORM1] = { "Claw", "Rake", "Shred", "Rip", "Ferocious Bite", "Tiger's Fury", "Dash", "Prowl", "Faerie Fire (Feral)" },
    [FORM2] = { {"Ravage","Claw"}, {"Pounce","Rake"}, "Shred", "Rip", "Ferocious Bite", "Tiger's Fury", "Dash", "Prowl", "Faerie Fire (Feral)" },
    [FORM3] = { "Maul", "Swipe", "Demoralizing Roar", "Bash", "Growl", "Enrage", "Feral Charge", "Frenzied Regeneration", "Faerie Fire (Feral)" },
    [BAR2] = { "Cat Form", {"Dire Bear Form","Bear Form"}, "Travel Form",
               "Rejuvenation", "Regrowth", "Healing Touch", "Entangling Roots", {"Remove Curse","Abolish Poison","Cure Poison"},
               "Mark of the Wild", "Thorns" },
  },
  WARRIOR = {
    [FORM1] = { "Heroic Strike", "Rend", "Overpower", {"Mortal Strike","Bloodthirst","Shield Slam"}, "Execute", "Bloodrage", "Charge", {"Pummel","Shield Bash"}, {"Shoot Bow","Shoot Gun","Shoot Crossbow","Throw"} },
    [FORM2] = { "Heroic Strike", "Sunder Armor", "Revenge", {"Shield Slam","Mortal Strike","Bloodthirst"}, "Taunt", "Bloodrage", "Intervene", "Shield Bash", {"Shoot Bow","Shoot Gun","Shoot Crossbow","Throw"} },
    [FORM3] = { "Heroic Strike", "Whirlwind", "Cleave", {"Bloodthirst","Mortal Strike"}, "Execute", {"Berserker Rage","Bloodrage"}, "Intercept", "Pummel", {"Shoot Bow","Shoot Gun","Shoot Crossbow","Throw"} },
    [BAR2] = { "Battle Stance", "Defensive Stance", "Berserker Stance",
               "Shield Block", "Shield Wall", "Last Stand", "Hamstring", "Thunder Clap",
               "Battle Shout", "Demoralizing Shout" },
  },
  PALADIN = {
    [MAIN] = { {"Crusader Strike","Judgement"}, "Seal of Righteousness", {"Seal of Command","Seal of the Crusader"}, "Exorcism", "Hammer of Wrath", "Consecration", {"Divine Shield","Divine Protection"}, "Hammer of Justice", {"Holy Shock","Judgement"} },
    [BAR2] = { "Devotion Aura", "Retribution Aura", "Concentration Aura",
               "Holy Light", "Flash of Light", "Lay on Hands", "Hammer of Justice", {"Cleanse","Purify"},
               "Blessing of Might", "Blessing of Wisdom", {"Summon Charger","Summon Warhorse"} },
  },
  HUNTER = {
    [MAIN] = { {"Steady Shot","Arcane Shot"}, "Serpent Sting", "Hunter's Mark", "Multi-Shot", "Raptor Strike", "Rapid Fire", "Disengage", "Mongoose Bite", "Concussive Shot" },
    [BAR2] = { "Call Pet", "Mend Pet", "Revive Pet",
               "Aspect of the Hawk", "Aspect of the Monkey", "Feign Death", "Wing Clip", "Freezing Trap",
               "Aspect of the Cheetah", "Trueshot Aura" },
  },
  ROGUE = {
    [MAIN] = { "Sinister Strike", "Slice and Dice", "Backstab", "Eviscerate", "Rupture", {"Adrenaline Rush","Blade Flurry","Cold Blood"}, "Sprint", "Stealth", {"Throw","Shoot Bow","Shoot Gun","Shoot Crossbow"} },
    [FORM1] = { "Cheap Shot", "Garrote", "Ambush", "Sap", "Pick Pocket", {"Cold Blood","Adrenaline Rush"}, "Sprint", "Stealth", "Distract" },
    [BAR2] = { "Kick", "Gouge", "Blind",
               "Evasion", "Vanish", "Feint", "Kidney Shot", "Sap" },
  },
  PRIEST = {
    [MAIN] = { {"Mind Flay","Smite"}, "Shadow Word: Pain", "Mind Blast", "Holy Fire", "Shadow Word: Death", "Inner Focus", "Fade", "Silence", "Shoot" },
    [BAR2] = { "Shadowform", "Inner Fire", "Power Word: Shield",
               "Renew", {"Flash Heal","Lesser Heal"}, {"Greater Heal","Heal","Lesser Heal"}, "Psychic Scream", {"Dispel Magic","Cure Disease"},
               "Power Word: Fortitude", {"Divine Spirit","Shadow Protection"} },
  },
  MAGE = {
    [MAIN] = { "Frostbolt", "Fireball", "Fire Blast", "Arcane Missiles", "Cone of Cold", {"Arcane Power","Combustion","Icy Veins","Presence of Mind"}, "Blink", "Counterspell", "Shoot" },
    [BAR2] = { {"Mage Armor","Ice Armor","Frost Armor"}, "Conjure Water", "Conjure Food",
               {"Ice Barrier","Mana Shield"}, "Frost Nova", {"Ice Block","Evocation"}, "Polymorph", {"Remove Curse","Remove Lesser Curse"},
               "Arcane Intellect", {"Amplify Magic","Dampen Magic"} },
  },
  WARLOCK = {
    [MAIN] = { "Shadow Bolt", "Corruption", "Immolate", "Curse of Agony", "Drain Soul", "Life Tap", "Death Coil", "Drain Life", "Shoot" },
    [BAR2] = { {"Summon Voidwalker","Summon Imp"}, "Summon Imp", {"Summon Felhunter","Summon Succubus"},
               {"Demon Armor","Demon Skin"}, "Health Funnel", "Shadow Ward", "Fear", "Howl of Terror",
               "Unending Breath", "Drain Mana", {"Summon Dreadsteed","Summon Felsteed"} },
  },
  SHAMAN = {
    [MAIN] = { "Lightning Bolt", "Earth Shock", "Flame Shock", "Stormstrike", "Chain Lightning", {"Elemental Mastery","Shamanistic Rage"}, "Ghost Wolf", "Frost Shock", "Purge" },
    [BAR2] = { "Searing Totem", {"Strength of Earth Totem","Stoneskin Totem"}, {"Mana Spring Totem","Healing Stream Totem"},
               {"Lesser Healing Wave","Healing Wave"}, "Healing Wave", "Chain Heal", "Earthbind Totem", {"Cure Poison","Cure Disease"},
               {"Water Shield","Lightning Shield"}, {"Windfury Weapon","Flametongue Weapon","Rockbiter Weapon"} },
  },
}
