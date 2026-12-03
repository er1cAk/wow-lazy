# Why Lazy looks the way it does

Lazy is for people who want to log in, type `/lazy`, and play. Every choice below exists so you never have to think about your UI again.

## The rules we kept

**1. One command, same result everywhere.**
`/lazy` sets keybinds, bars, bar positions, game options, raid frames and click casting. On a new computer, a new character or after a reinstall, it comes out identical. Changes are made once in this repo and reach every computer through WowUp.

**2. The keyboard is fixed. We fill it.**
We decided the keys first: the left hand does everything, the right hand stays on the mouse. Then we put the best spell on each key. The keyboard never changes to fit a class; the class fills the keyboard.

- Movement: **E S D F** (one key to the right of WASD, so the fingers keep more keys around them).
- Abilities: the keys around movement, **Q W R T · A G · Z X C**, plus **1 2 3** and **V B**.
- Layers: **Shift** (outer pinky) and **Ctrl** (thumb). No Alt, because small split boards don't have a good spot for it.
- Only keys every keyboard has. It works on a Moonlander, a Voyager or a normal keyboard.

**3. Same key, same job, on every class.**
Each key has a meaning, not a spell. Learn the meaning once and every character just works:

| Key | Plain | Shift + | Ctrl + |
|---|---|---|---|
| **Q** | opener | emergency | mount / travel |
| **W** | builder (your main button) | heal / defend 1 | buff 1 |
| **R** | second attack (DoT, debuff) | heal / defend 2 | buff 2 |
| **T** | finisher (big hit) | crowd control | food / water / conjure |
| **A** | interrupt / stealth | | |
| **G** | execute / taunt | dispel | |
| **Z** | pull (ranged) | | |
| **X** | cooldown (+ burst racial) | | |
| **C** | mobility (charge, blink, sprint) | | |
| **1 2 3** | auras, aspects, totems, pets; a form only from caster form | target self, party 1–2 | |
| **V B** | racials (combat, utility) | | |

Shift+3, Shift+4 and Shift+5 are not shown but target party 2–4. Ctrl+1–5 drive your pet (attack, follow, stay, two abilities).

**Your own buttons.** Potions, food and trinkets change every few levels, so Lazy leaves them to you: keys that are bound but whose buttons Lazy never touches. 4 and 5 for potions (fast, plain keys), Shift+Z X C V for combat items (Shift = defend), Ctrl+Z X C V for everyday items (Ctrl = out of combat). Empty buttons stay hidden. Ctrl+A is the interact key, Ctrl+B bags, Shift+B character.

**4. The screen is your keyboard, strictly.**
Every button sits at its key's spot: one small keyboard per layer side by side, Shift on the left, plain in the middle, Ctrl on the right; rows are the keyboard's rows, columns its columns. Movement keys and keys without a button are empty spots, never filled by something else. A strict picture is easier on the mind: you never translate between the bar and your hand. The plain layer, used most, sits in the middle of the screen.

**5. Forms don't change the keys.**
In Cat, Bear, Battle Stance or rogue Stealth, the Fight keys change, and every key keeps its job. W is Claw in Cat and Lacerate in Bear: both are "your main button". Shift and Ctrl stay the same, except where the form can't cast the caster spell: there the key does the same job with the form's own spell (Shift Q, emergency: Healing Touch, Cower in Cat, Frenzied Regeneration in Bear).

**6. Native first.**
Blizzard's own raid frames, click casting, Edit Mode and bags instead of extra addons. Fewer addons, fewer things to break after a patch.

**7. Small, readable files.**
One file per class, one per race, one per click-casting class. Class files are written the way the keyboard looks:

```lua
Q = "Shred",  W = "Claw",  R = "Rake",  T = "Rip",
A = "Prowl",  G = "Ferocious Bite",
Z = "Faerie Fire",  C = "Dash",
```

**8. Set up, never play for you.**
Lazy never acts in combat and automates nothing in a fight. It only arranges things.

## Decisions along the way

- **Buttons follow the keyboard, not a job list.** An early version listed spells by job (W R Q T…), so the bar read W R Q while the keyboard reads Q W E R T. Confusing. Then the bars were one row per layer (the Fight bar held Q W R T A G Z X C in one line), so a button's row didn't match its key's row. Now every button sits at its key's spot.
- **Bottom-row Fight keys use a small macro.** The game swaps only the main bar for forms, and the main bar holds the top and home rows. Z X C sit on their own bar, so where their spell differs by form, Lazy writes one character macro per key that picks the spell by form.
- **Displaced game keys move to Ctrl + right hand.** Sit, sheathe, nameplates, reply and the rest are out-of-combat actions, so they go where the right hand reaches them with Ctrl held. Lazy reads what was on each key before it changes anything and reports every move.
- **Keys Lazy doesn't use stay the game's.** A Tauren's B cast Cultivation, a racial nobody presses, instead of opening the bags. Now keybinds are set after the bars, per character: a key with nothing on it keeps your own bind or gets the game's own action back, unless that action is a bar button or movement (then it's unbound). Item keys stay bound, since items come and go.
- **Shift and Ctrl follow the form where they'd be dead.** Caster heals and buffs can't be cast in Cat or Bear, so those keys did nothing there, while Cower, Frenzied Regeneration, Challenging Roar and Track Humanoids had no key at all. A Shift or Ctrl plan can name a form's own spell for a key; Lazy writes one macro for that key, like Z X C.
- **Movement works with any layer key held.** E S D F are bound with Shift and Ctrl too; otherwise the game's Ctrl+S (mute) would fire while you strafe with the Ctrl bar.
- **Old number binds are cleared.** The game's 4–0 keys still pressed buttons (Rip showed up on 4). `/lazy` unbinds them. Only when they'd press a bar button: something you bound there yourself stays.
- **The keyboard is for fighting; the rest is clicks.** Keys hold what a fight needs: attacks, heals, crowd control, dispels. Things you do on purpose between fights are clicks: changing form or stance on the game's stance bar (on top of the number row), the Hearthstone and anything else in the click-only room. Forms used to sit on 1 2 3, and a slip during a fight knocked you out of Cat or into the wrong stance, losing your energy or rage.
- **In a fight, the key switches for you.** A druid heal or dispel leaves Cat or Bear in the same press; **1** (Cat) and **2** (Bear) take you back, but only from caster form (`[noform]`), so they can never knock you out of a form. A warrior key whose spell needs another stance switches first, press again to cast (Forever locks five abilities to each stance). A deliberate stance change mid-fight is rare and is a click.
- **Prowl swaps W and R by macro.** Forever doesn't switch to a separate bar while prowling, so Cat W/R cast Ravage/Pounce while stealthed.
- **Click-only room for items, outside the grid.** The strict grid left only the 10 keyed item buttons, where the older layout had 24 (14 of them click-only). Bar 8 brings 12 back: 3 rows of 4 right of the Ctrl grid, no keys, so the keyboard picture stays strict.
- **Only Lazy's own keys are emptied before filling.** No duplicate Prowl or Mark of the Wild from older setups, and what you put on the other keys survives every `/lazy` (it used to empty whole bars). A spell Lazy places that also sits on one of your keys is taken off as a duplicate.
- **Spell names come from the game and are checked.** The first class files were written from Classic guides, so they named spells Forever doesn't have (Tiger's Fury, Faerie Fire (Feral)) or can't cast (Omen of Clarity is passive there). Now `tools/gen_spells.py` reads every class spell from Forever's own data into `Modules/ActionBars/Spells/`, and a check on every pull request rejects a key that names a spell missing from it, a passive one, or one the game won't cast in that bar's form (Maul on the Cat bar, Charge in Defensive Stance).
- **Resurrects live on the mouse.** You resurrect someone by clicking their party frame, so the druid's Revive (Shift+Middle) and Rebirth (Ctrl+Middle) are click casts, not keys.
- **Smart keys, one action per press.** A veteran presses the right interrupt for the stance, finishes with Execute or Victory Rush, and heals out of Cat without a form key first. A plan key can now be a small macro: the first spell that applies (`clauses`), two spells where the first is off the global cooldown (`lines`), or leave the form and cast (`dropForm`). Each press still does one thing you chose; nothing is timed or targeted for you.
- **Mouseover by the game's setting, not by macro.** Forever has native mouseover cast (`enableMouseoverCast`). It covers every key, keeps real spell buttons (cooldowns, range, icons) and spends no macro slots, where `[@mouseover,help]` macros would need one per key.
- **Burst racial with the cooldown.** Blood Fury, Berserking, Elune's Light and Eureka! are worth most when stacked with the class cooldown, so X casts both. The rest stay on V and B. Warlocks keep X for Life Tap, so their burst goes on B.
- **Highest rank, first known spell.** A key can list fallbacks (`{ "Mortal Strike", "Bloodthirst" }`); whatever you know goes in, so the bars follow your talents.

## Play guides

How to actually fight with this layout, class by class: [play/](play/README.md).
