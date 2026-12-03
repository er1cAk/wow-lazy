# Every class, every key

Layout v2 (`/lazy v2`). Generated from `Layouts/V2/Classes/*.lua` by `tools/gen_classes_md.py`. Don't edit by hand. Layout v1 (`/lazy`, `/lazy v1`) is frozen as released in 1.6: [its list](https://github.com/er1cAk/wow-lazy/blob/v1.6.0/docs/CLASSES.md).

Same key, same job, on every class and in every form. Every button sits at its key's spot (see KEYBINDS.md).

| Bar | Keys |
|---|---|
| **Fight** | 1 pull · 2 cooldown · 3 mobility · 5 one more · Q opener · W builder · R second attack · T finisher · A interrupt / stealth · G execute / taunt · 4 combat racial |
| **Shift** | Q emergency · W heal / defend 1 · R heal / defend 2 · T crowd control · G cleanse · A second cleanse · 1-5 your fight items |
| **Ctrl** | Q mount / travel · W buff 1 · R buff 2 · T food / water / conjure · 1-5 pet bar |
| **Clicks** | no keys: what you set once between fights (auras, aspects, armors, pets), then the utility racial |

The Fight keys change with your form or stance. Shift and Ctrl stay the same, except a key a form gives its own spell (in brackets). The keyboard is for fighting: forms and stances are clicks on the game's stance bar, and the bottom row (Z X C V B) is the game's own.

How to read a key: `A / B` the first one you know · `a + b` one press tries a, then b (b fires when a can't, or both when a is off the global cooldown) · `[...]` a macro condition (`[combat]` in combat, `[stance:3]` Berserker Stance, `[swimming]`...) · (leaves the form) drops Cat or Bear and casts in the same press · 2 also casts your race's burst racial. Friendly spells go to the friend under the mouse, else your friendly target, else you (the game's mouseover and self cast, set by `/lazy`).

## Druid

| Key | Job | caster | Cat Form | prowling | Bear Form |
|---|---|---|---|---|---|
| **1** | pull | Faerie Fire | Faerie Fire | Faerie Fire | Faerie Fire |
| **2** | cooldown | Innervate | Shifting Power | Shifting Power | Enrage |
| **3** | mobility | Barkskin | Feral Charge / Dash | Feral Charge / Dash | Feral Charge |
| **5** | one more | — | — | — | — |
| **Q** | opener | Starfire | Shred | Shred | Maul |
| **W** | builder | Wrath | Claw (stealth: Ravage) | Ravage / Claw | Lacerate / Maul |
| **R** | second attack | Moonfire | Rake (stealth: Pounce) | Pounce / Rake | Swipe |
| **T** | finisher | Insect Swarm | Rip | Rip | Primal Bite |
| **A** | interrupt / stealth | Hibernate | Prowl | Prowl | Bash |
| **G** | execute / taunt | Hurricane | Ferocious Bite | Ferocious Bite | Growl |

**Shift +** Q Nature's Swiftness + Healing Touch (leaves the form) (Cat Form, prowling: Barkskin · Bear Form: Frenzied Regeneration) · W Rejuvenation (leaves the form) (Cat Form, prowling: Cower · Bear Form: Barkskin) · R Regrowth (leaves the form) · T Entangling Roots (leaves the form) (Bear Form: Challenging Roar) · G Abolish Poison / Cure Poison (leaves the form) · A Remove Curse (leaves the form)  
**Ctrl +** Q [swimming] Aquatic Form ; [indoors] Cat Form ; [outdoors] Travel Form ; Cat Form (Cat Form, prowling: Dash) · W Mark of the Wild (leaves the form) · R Thorns (leaves the form) (Cat Form, prowling: Track Humanoids) · T Nature's Grasp (Bear Form: Demoralizing Roar)  
**Clicks** Teleport: Moonglade

## Hunter

| Key | Job | no form |
|---|---|---|
| **1** | pull | Concussive Shot |
| **2** | cooldown | Rapid Fire |
| **3** | mobility | Disengage |
| **5** | one more | — |
| **Q** | opener | Hunter's Mark |
| **W** | builder | Arcane Shot |
| **R** | second attack | Serpent Sting |
| **T** | finisher | Aimed Shot / Multi-Shot |
| **A** | interrupt / stealth | Scatter Shot / Intimidation |
| **G** | execute / taunt | Raptor Strike |

**Shift +** Q Deterrence · W Mend Pet · R Feign Death · T Freezing Trap · G Tranquilizing Shot · A —  
**Ctrl +** Q Aspect of the Cheetah · W Trueshot Aura · R Call Pet · T Revive Pet  
**Clicks** Aspect of the Hawk · Aspect of the Monkey

## Mage

| Key | Job | no form |
|---|---|---|
| **1** | pull | Shoot |
| **2** | cooldown | Arcane Power / Combustion / Presence of Mind |
| **3** | mobility | Blink |
| **5** | one more | — |
| **Q** | opener | Fire Blast |
| **W** | builder | Frostbolt |
| **R** | second attack | Fireball |
| **T** | finisher | Pyroblast / Arcane Missiles |
| **A** | interrupt / stealth | Counterspell |
| **G** | execute / taunt | Cone of Cold |

**Shift +** Q Ice Block / Evocation · W Ice Barrier / Mana Shield · R Frost Nova · T Polymorph · G Remove Lesser Curse · A —  
**Ctrl +** Q — · W Arcane Intellect · R Amplify Magic / Dampen Magic · T Conjure Water  
**Clicks** Ice Armor / Frost Armor · Mage Armor · Conjure Food

## Paladin

| Key | Job | no form |
|---|---|---|
| **1** | pull | Exorcism / Judgement |
| **2** | cooldown | Consecration |
| **3** | mobility | Divine Shield / Divine Protection |
| **5** | one more | — |
| **Q** | opener | Seal of Command / Seal of the Crusader |
| **W** | builder | Holy Strike / Judgement |
| **R** | second attack | Seal of Righteousness |
| **T** | finisher | Holy Shock / Consecration |
| **A** | interrupt / stealth | Hammer of Justice |
| **G** | execute / taunt | Hammer of Wrath |

**Shift +** Q Lay on Hands · W Flash of Light · R Holy Light · T Repentance / Turn Undead · G Cleanse / Purify · A —  
**Ctrl +** Q Summon Charger / Summon Warhorse · W Blessing of Kings / Blessing of Might · R Blessing of Wisdom · T Blessing of Protection  
**Clicks** Devotion Aura · Retribution Aura · Concentration Aura

## Priest

| Key | Job | no form |
|---|---|---|
| **1** | pull | Shoot |
| **2** | cooldown | Power Infusion / Inner Focus |
| **3** | mobility | Fade |
| **5** | one more | Power Word: Shield |
| **Q** | opener | Mind Blast |
| **W** | builder | Mind Flay / Smite |
| **R** | second attack | Shadow Word: Pain |
| **T** | finisher | Devouring Plague / Holy Fire |
| **A** | interrupt / stealth | Silence |
| **G** | execute / taunt | Shadow Word: Death |

**Shift +** Q Greater Heal / Heal / Lesser Heal · W Flash Heal / Lesser Heal · R Renew · T Psychic Scream · G Dispel Magic · A Abolish Disease / Cure Disease  
**Ctrl +** Q — · W Power Word: Fortitude · R Divine Spirit / Shadow Protection · T Inner Fire  
**Clicks** Shadowform

## Rogue

| Key | Job | no form | stealthed |
|---|---|---|---|
| **1** | pull | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw | Distract |
| **2** | cooldown | Adrenaline Rush / Blade Flurry / Cold Blood | Cold Blood / Adrenaline Rush |
| **3** | mobility | Sprint | Sprint |
| **5** | one more | Gouge | Gouge |
| **Q** | opener | Backstab | Ambush |
| **W** | builder | Sinister Strike | Cheap Shot |
| **R** | second attack | Slice and Dice | Garrote |
| **T** | finisher | Eviscerate | Sap |
| **A** | interrupt / stealth | Kick | Stealth |
| **G** | execute / taunt | Rupture | Pick Pocket |

**Shift +** Q Vanish · W Evasion · R Feint · T Kidney Shot · G — · A Blind  
**Ctrl +** Q — · W — · R — · T —  
**Clicks** —

## Shaman

| Key | Job | no form |
|---|---|---|
| **1** | pull | Purge |
| **2** | cooldown | Nature's Swiftness / Mana Tide Totem |
| **3** | mobility | Ghost Wolf |
| **5** | one more | Searing Totem |
| **Q** | opener | Stormstrike |
| **W** | builder | Lightning Bolt |
| **R** | second attack | Flame Shock |
| **T** | finisher | Chain Lightning |
| **A** | interrupt / stealth | Earth Shock |
| **G** | execute / taunt | Frost Shock |

**Shift +** Q Healing Wave · W Lesser Healing Wave / Healing Wave · R Chain Heal · T Earthbind Totem · G Cure Poison · A Cure Disease  
**Ctrl +** Q — · W Water Shield / Lightning Shield · R Windfury Weapon / Flametongue Weapon / Rockbiter Weapon · T Water Walking  
**Clicks** Strength of Earth Totem / Stoneskin Totem · Mana Spring Totem / Healing Stream Totem

## Warlock

| Key | Job | no form |
|---|---|---|
| **1** | pull | Shoot |
| **2** | cooldown | Life Tap |
| **3** | mobility | Howl of Terror |
| **5** | one more | — |
| **Q** | opener | Immolate |
| **W** | builder | Shadow Bolt |
| **R** | second attack | Corruption |
| **T** | finisher | Bane of Agony |
| **A** | interrupt / stealth | Drain Life |
| **G** | execute / taunt | Drain Soul |

**Shift +** Q Death Coil · W Health Funnel · R Shadow Ward · T Fear · G Banish · A —  
**Ctrl +** Q — · W Demon Armor / Demon Skin · R Unending Breath · T Create Healthstone  
**Clicks** Summon Imp · Summon Voidwalker · Summon Felhunter / Summon Succubus / Summon Incubus

## Warrior

| Key | Job | Battle Stance | Defensive Stance | Berserker Stance |
|---|---|---|---|---|
| **1** | pull | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw |
| **2** | cooldown | Sweeping Strikes / Death Wish / Bloodrage | Bloodrage | Recklessness / Death Wish / Bloodrage |
| **3** | mobility | Charge + [combat] Bloodrage | Battle Stance | [combat] Bloodrage + Intercept |
| **5** | one more | — | — | — |
| **Q** | opener | Overpower | Heroic Strike | Cleave |
| **W** | builder | Heroic Strike | Sunder Armor | Heroic Strike |
| **R** | second attack | Rend | Revenge | Whirlwind |
| **T** | finisher | Mortal Strike / Bloodthirst / Shield Slam | Shield Slam / Bloodthirst / Mortal Strike | Bloodthirst / Mortal Strike |
| **A** | interrupt / stealth | [equipped:Shields,nostance:3] Shield Bash ; [stance:3] Pummel ; Berserker Stance | [equipped:Shields,nostance:3] Shield Bash ; [stance:3] Pummel ; Berserker Stance | [equipped:Shields,nostance:3] Shield Bash ; [stance:3] Pummel ; Berserker Stance |
| **G** | execute / taunt | Execute + Victory Rush | Taunt | Execute + Victory Rush |

**Shift +** Q Last Stand / Victory Rush · W [equipped:Shields,stance:2] Shield Block ; [equipped:Shields] Defensive Stance · R [equipped:Shields,stance:2] Shield Wall ; [equipped:Shields] Defensive Stance · T Intimidating Shout / Hamstring (Defensive Stance: Challenging Shout) · G [stance:3] Berserker Rage ; Berserker Stance · A —  
**Ctrl +** Q — · W Battle Shout · R Demoralizing Shout · T Thunder Clap  
**Clicks** —

## Racials (burst with 2 · combat on 4 · utility a click)

The burst racial fires with your cooldown on 2 in one press (a class that keeps 2 for something else gets it on 5).

| Race | with 2 | 4 | click |
|---|---|---|---|
| Dwarf | — | Stoneform | Find Treasure |
| Gnome | Eureka! | Escape Artist | — |
| Human | — | Will to Survive | Perception |
| NightElf | Elune's Light | Shadowmeld | — |
| Orc | Blood Fury | Shatter Curse | — |
| Skyborne | — | Walk on Air | Read Leyline / Skysight |
| Tauren | — | War Stomp | — |
| Troll | Berserking | Rapid Regeneration | — |
| Undead | — | Will of the Forsaken | Cannibalize |
