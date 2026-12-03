# Every class, every key

Generated from `Modules/ActionBars/Classes/*.lua` by `tools/gen_classes_md.py`. Don't edit by hand.

Same key, same job, on every class and in every form. Every button sits at its key's spot (see KEYBINDS.md).

| Bar | Keys |
|---|---|
| **Modes** (top) | 1 2 3 auras / aspects / totems / pets · V B racials |
| **Ctrl** | Q mount / travel · W buff 1 · R buff 2 · T food / water / conjure |
| **Shift** | Q emergency · W heal / defend 1 · R heal / defend 2 · T crowd control · G dispel |
| **Fight** (bottom) | Q opener · W builder · R second attack · T finisher · A interrupt / stealth · G execute / taunt · Z pull · X cooldown · C mobility |

The Fight bar changes with your form or stance. Shift and Ctrl stay the same, except a key a form gives its own spell (in brackets). The keyboard is for fighting: switch form or stance on purpose by clicking the game's stance bar; `[noform]` on a number key means it only takes you back into that form from caster form, never out of one.

How to read a key: `A / B` the first one you know · `a + b` one press tries a, then b (b fires when a can't, or both when a is off the global cooldown) · `[...]` a macro condition (`[combat]` in combat, `[stance:3]` Berserker Stance, `[swimming]`...) · (leaves the form) drops Cat or Bear and casts in the same press · X also casts your race's burst racial. Friendly spells go to the friend under the mouse, else your friendly target, else you (the game's mouseover and self cast, set by `/lazy`).

## Druid

| Key | Job | caster | Cat Form | prowling | Bear Form |
|---|---|---|---|---|---|
| **Q** | opener | Starfire | Shred | Shred | Maul |
| **W** | builder | Wrath | Claw (stealth: Ravage) | Ravage / Claw | Lacerate / Maul |
| **R** | second attack | Moonfire | Rake (stealth: Pounce) | Pounce / Rake | Swipe |
| **T** | finisher | Insect Swarm | Rip | Rip | Primal Bite |
| **A** | interrupt / stealth | Hibernate | Prowl | Prowl | Bash |
| **G** | execute / taunt | Hurricane | Ferocious Bite | Ferocious Bite | Growl |
| **Z** | pull | Faerie Fire | Faerie Fire | Faerie Fire | Faerie Fire |
| **X** | cooldown | Innervate | Shifting Power | Shifting Power | Enrage |
| **C** | mobility | Barkskin | Feral Charge / Dash | Feral Charge / Dash | Feral Charge |

**Shift +** Q Nature's Swiftness + Healing Touch (leaves the form) (Cat Form, prowling: Barkskin · Bear Form: Frenzied Regeneration) · W Rejuvenation (leaves the form) (Cat Form, prowling: Cower · Bear Form: Barkskin) · R Regrowth (leaves the form) · T Entangling Roots (leaves the form) (Bear Form: Challenging Roar) · G Remove Curse / Abolish Poison / Cure Poison (leaves the form)  
**Ctrl +** Q [swimming] Aquatic Form ; [indoors] Cat Form ; [outdoors] Travel Form ; Cat Form (Cat Form, prowling: Dash) · W Mark of the Wild (leaves the form) · R Thorns (leaves the form) (Cat Form, prowling: Track Humanoids) · T Nature's Grasp (Bear Form: Demoralizing Roar)  
**Modes** 1 [noform] Cat Form · 2 [noform] Dire Bear Form / Bear Form · 3 [noform] Moonkin Form · V/B racials

## Hunter

| Key | Job | no form |
|---|---|---|
| **Q** | opener | Hunter's Mark |
| **W** | builder | Arcane Shot |
| **R** | second attack | Serpent Sting |
| **T** | finisher | Aimed Shot / Multi-Shot |
| **A** | interrupt / stealth | Scatter Shot / Intimidation |
| **G** | execute / taunt | Raptor Strike |
| **Z** | pull | Concussive Shot |
| **X** | cooldown | Rapid Fire |
| **C** | mobility | Disengage |

**Shift +** Q Deterrence · W Mend Pet · R Feign Death · T Freezing Trap · G Tranquilizing Shot  
**Ctrl +** Q Aspect of the Cheetah · W Trueshot Aura · R Call Pet · T Revive Pet  
**Modes** 1 Aspect of the Hawk · 2 Aspect of the Monkey · 3 — · V/B racials

## Mage

| Key | Job | no form |
|---|---|---|
| **Q** | opener | Fire Blast |
| **W** | builder | Frostbolt |
| **R** | second attack | Fireball |
| **T** | finisher | Pyroblast / Arcane Missiles |
| **A** | interrupt / stealth | Counterspell |
| **G** | execute / taunt | Cone of Cold |
| **Z** | pull | Shoot |
| **X** | cooldown | Arcane Power / Combustion / Presence of Mind |
| **C** | mobility | Blink |

**Shift +** Q Ice Block / Evocation · W Ice Barrier / Mana Shield · R Frost Nova · T Polymorph · G Remove Lesser Curse  
**Ctrl +** Q — · W Arcane Intellect · R Amplify Magic / Dampen Magic · T Conjure Water  
**Modes** 1 Ice Armor / Frost Armor · 2 Mage Armor · 3 Conjure Food · V/B racials

## Paladin

| Key | Job | no form |
|---|---|---|
| **Q** | opener | Seal of Command / Seal of the Crusader |
| **W** | builder | Holy Strike / Judgement |
| **R** | second attack | Seal of Righteousness |
| **T** | finisher | Holy Shock / Consecration |
| **A** | interrupt / stealth | Hammer of Justice |
| **G** | execute / taunt | Hammer of Wrath |
| **Z** | pull | Exorcism / Judgement |
| **X** | cooldown | Consecration |
| **C** | mobility | Divine Shield / Divine Protection |

**Shift +** Q Lay on Hands · W Flash of Light · R Holy Light · T Repentance / Turn Undead · G Cleanse / Purify  
**Ctrl +** Q Summon Charger / Summon Warhorse · W Blessing of Kings / Blessing of Might · R Blessing of Wisdom · T Blessing of Protection  
**Modes** 1 Devotion Aura · 2 Retribution Aura · 3 Concentration Aura · V/B racials

## Priest

| Key | Job | no form |
|---|---|---|
| **Q** | opener | Mind Blast |
| **W** | builder | Mind Flay / Smite |
| **R** | second attack | Shadow Word: Pain |
| **T** | finisher | Devouring Plague / Holy Fire |
| **A** | interrupt / stealth | Silence |
| **G** | execute / taunt | Shadow Word: Death |
| **Z** | pull | Shoot |
| **X** | cooldown | Power Infusion / Inner Focus |
| **C** | mobility | Fade |

**Shift +** Q Greater Heal / Heal / Lesser Heal · W Flash Heal / Lesser Heal · R Renew · T Psychic Scream · G Dispel Magic  
**Ctrl +** Q — · W Power Word: Fortitude · R Divine Spirit / Shadow Protection · T Inner Fire  
**Modes** 1 [noform] Shadowform · 2 Power Word: Shield · 3 Abolish Disease / Cure Disease · V/B racials

## Rogue

| Key | Job | no form | stealthed |
|---|---|---|---|
| **Q** | opener | Backstab | Ambush |
| **W** | builder | Sinister Strike | Cheap Shot |
| **R** | second attack | Slice and Dice | Garrote |
| **T** | finisher | Eviscerate | Sap |
| **A** | interrupt / stealth | Kick | Stealth |
| **G** | execute / taunt | Rupture | Pick Pocket |
| **Z** | pull | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw | Distract |
| **X** | cooldown | Adrenaline Rush / Blade Flurry / Cold Blood | Cold Blood / Adrenaline Rush |
| **C** | mobility | Sprint | Sprint |

**Shift +** Q Vanish · W Evasion · R Feint · T Kidney Shot / Gouge · G —  
**Ctrl +** Q — · W — · R — · T —  
**Modes** 1 [nostealth] Stealth · 2 Blind · 3 Gouge · V/B racials

## Shaman

| Key | Job | no form |
|---|---|---|
| **Q** | opener | Stormstrike |
| **W** | builder | Lightning Bolt |
| **R** | second attack | Flame Shock |
| **T** | finisher | Chain Lightning |
| **A** | interrupt / stealth | Earth Shock |
| **G** | execute / taunt | Frost Shock |
| **Z** | pull | Purge |
| **X** | cooldown | Nature's Swiftness / Mana Tide Totem |
| **C** | mobility | Ghost Wolf |

**Shift +** Q Healing Wave · W Lesser Healing Wave / Healing Wave · R Chain Heal · T Earthbind Totem · G Cure Poison / Cure Disease  
**Ctrl +** Q — · W Water Shield / Lightning Shield · R Windfury Weapon / Flametongue Weapon / Rockbiter Weapon · T Water Walking  
**Modes** 1 Searing Totem · 2 Strength of Earth Totem / Stoneskin Totem · 3 Mana Spring Totem / Healing Stream Totem · V/B racials

## Warlock

| Key | Job | no form |
|---|---|---|
| **Q** | opener | Immolate |
| **W** | builder | Shadow Bolt |
| **R** | second attack | Corruption |
| **T** | finisher | Bane of Agony |
| **A** | interrupt / stealth | Drain Life |
| **G** | execute / taunt | Drain Soul |
| **Z** | pull | Shoot |
| **X** | cooldown | Life Tap |
| **C** | mobility | Howl of Terror |

**Shift +** Q Death Coil · W Health Funnel · R Shadow Ward · T Fear · G Banish  
**Ctrl +** Q — · W Demon Armor / Demon Skin · R Unending Breath · T Create Healthstone  
**Modes** 1 Summon Imp · 2 Summon Voidwalker · 3 Summon Felhunter / Summon Succubus / Summon Incubus · V/B racials

## Warrior

| Key | Job | Battle Stance | Defensive Stance | Berserker Stance |
|---|---|---|---|---|
| **Q** | opener | Overpower | Heroic Strike | Cleave |
| **W** | builder | Heroic Strike | Sunder Armor | Heroic Strike |
| **R** | second attack | Rend | Revenge | Whirlwind |
| **T** | finisher | Mortal Strike / Bloodthirst / Shield Slam | Shield Slam / Bloodthirst / Mortal Strike | Bloodthirst / Mortal Strike |
| **A** | interrupt / stealth | [equipped:Shields,nostance:3] Shield Bash ; [stance:3] Pummel ; Berserker Stance | [equipped:Shields,nostance:3] Shield Bash ; [stance:3] Pummel ; Berserker Stance | [equipped:Shields,nostance:3] Shield Bash ; [stance:3] Pummel ; Berserker Stance |
| **G** | execute / taunt | Execute + Victory Rush | Taunt | Execute + Victory Rush |
| **Z** | pull | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw | Shoot Bow / Shoot Gun / Shoot Crossbow / Throw |
| **X** | cooldown | Sweeping Strikes / Death Wish / Bloodrage | Bloodrage | Recklessness / Death Wish / Bloodrage |
| **C** | mobility | Charge + [combat] Bloodrage | Battle Stance | [combat] Bloodrage + Intercept |

**Shift +** Q Last Stand / Victory Rush · W [equipped:Shields,stance:2] Shield Block ; [equipped:Shields] Defensive Stance · R [equipped:Shields,stance:2] Shield Wall ; [equipped:Shields] Defensive Stance · T Intimidating Shout / Hamstring (Defensive Stance: Challenging Shout) · G [stance:3] Berserker Rage ; Berserker Stance  
**Ctrl +** Q — · W Battle Shout · R Demoralizing Shout · T Thunder Clap  
**Modes** 1 — · 2 — · 3 — · V/B racials

## Racials (X burst · V defensive / escape · B utility)

The burst racial fires with your X cooldown in one press (a class that keeps X for something else gets it on B).

| Race | with X | V | B |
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
