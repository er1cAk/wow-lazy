-- Modules/ActionBars/Levels/Druid.lua: the level each druid spell is learned at, shown when
-- /lazy lists spells you don't have yet. A number = trainer level, "talent" = from the talent tree.
-- Levels are Classic's; fix any that differ in Forever.
local _, ns = ...

ns.ActionBars.LEVELS.DRUID = {
  ["Wrath"] = 1, ["Healing Touch"] = 1, ["Mark of the Wild"] = 1,
  ["Moonfire"] = 4, ["Rejuvenation"] = 4,
  ["Thorns"] = 6,
  ["Entangling Roots"] = 8,
  ["Bear Form"] = 10, ["Demoralizing Roar"] = 10, ["Growl"] = 10, ["Maul"] = 10,
  ["Regrowth"] = 12, ["Enrage"] = 12,
  ["Bash"] = 14, ["Cure Poison"] = 14,
  ["Swipe"] = 16, ["Aquatic Form"] = 16,
  ["Faerie Fire"] = 18, ["Hibernate"] = 18,
  ["Cat Form"] = 20, ["Claw"] = 20, ["Prowl"] = 20, ["Rip"] = 20, ["Rebirth"] = 20, ["Starfire"] = 20,
  ["Shred"] = 22,
  ["Rake"] = 24, ["Tiger's Fury"] = 24, ["Remove Curse"] = 24,
  ["Abolish Poison"] = 26, ["Dash"] = 26,
  ["Challenging Roar"] = 28,
  ["Travel Form"] = 30,
  ["Ferocious Bite"] = 32, ["Ravage"] = 32,
  ["Pounce"] = 36,
  ["Dire Bear Form"] = 40, ["Hurricane"] = 40, ["Innervate"] = 40,
  ["Barkskin"] = 44,
  ["Feral Charge"] = "talent", ["Faerie Fire (Feral)"] = "talent", ["Insect Swarm"] = "talent",
  ["Omen of Clarity"] = "talent", ["Moonkin Form"] = "talent",
}
