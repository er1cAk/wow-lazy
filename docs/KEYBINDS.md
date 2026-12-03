# Layer 2 — WoW (the addon)

What each keystroke or click does in the game. `/lazy` sets all of it; nothing here depends on which keyboard you have. For where the keys physically sit, see [KEYBOARD.md](KEYBOARD.md) (layer 1).

## The screen is your keyboard

Every button sits at its key's spot. One small keyboard per layer, side by side: Shift on the left, plain in the middle, Ctrl on the right. Columns are the keyboard's columns (straight on a Moonlander or Voyager), rows are its rows. E S D F are movement, so their spots stay empty, and so does every key without a button.

```
          Shift                       plain                       Ctrl
                                  ┌──1──┬──2──┬──3──┬──4──┬──5──┐                      number row
 ┌─⇧Q──┬─⇧W──┬─ · ─┬─⇧R──┬─⇧T──┐  ├──Q──┼──W──┼─ · ─┼──R──┼──T──┤  ┌─^Q──┬─^W──┬─ · ─┬─^R──┬─^T──┐   top row
 ├─ · ─┼─ · ─┼─ · ─┼─ · ─┼─⇧G──┤  ├──A──┼─ · ─┼─ · ─┼─ · ─┼──G──┤  ├─ · ─┼─ · ─┼─ · ─┼─ · ─┼─^G──┤   home row
 ├─⇧Z──┼─⇧X──┼─⇧C──┼─⇧V──┼─ · ─┤  ├──Z──┼──X──┼──C──┼──V──┼──B──┤  ├─^Z──┼─^X──┼─^C──┼─^V──┼─ · ─┤   bottom row
 └─────┴─────┴─────┴─────┴─────┘  └─────┴─────┴─────┴─────┴─────┘  └─────┴─────┴─────┴─────┴─────┘
 heals · defend · CC · dispel     1 2 3 modes · 4 5 your potions   mount · buffs · food        
 Z X C V your combat items        Q-G Z X C fight · V B racials    Z X C V your everyday items
```

Behind it, the game's 8 bars. The grid bars are 6 buttons wide (the empty 6th column is the gap between layers):

| Bar | Layer, rows | Keys |
|---|---|---|
| Action Bar 4 | plain number row | 1 2 3 (Lazy), 4 5 (yours) |
| Main bar, 2 rows | plain top + home rows | Q W R T, A G; the game swaps it for forms and stances |
| Action Bar 7 | plain bottom row | Z X C, V B racials |
| Action Bar 2, 2 rows | Shift top + home rows | Shift + Q W R T, G |
| Action Bar 6 | Shift bottom row | Shift + Z X C V: yours |
| Action Bar 3, 2 rows | Ctrl top + home rows | Ctrl + Q W R T, G |
| Action Bar 5 | Ctrl bottom row | Ctrl + Z X C V: yours |
| Action Bar 8, 3 rows of 4 | right of the Ctrl grid, outside it | no keys: yours, click only |
| Stance bar | on top of the number row | no keys: click to change form or stance |

Z X C sit on the bottom-row bar, which the game doesn't swap for forms. Where a class's Z, X or C spell differs by form, Lazy makes one character macro for that key that picks the spell by form (`Lazy Key X`: `/cast [bonusbar:1] Shifting Power; [bonusbar:3] Enrage; Innervate`). Where it's the same in every form, the spell goes on the button. Shift and Ctrl keys a class gives a form's own spell work the same way (`Lazy Key Shift Q`). In a form where such a key has nothing, its button shows the key's spell from another form, greyed out, instead of a question mark.

## Same key, same job, every class

| Key | Plain | Shift + | Ctrl + |
|---|---|---|---|
| **Q** | opener | emergency | mount / travel |
| **W** | builder | heal / defend 1 | buff 1 |
| **R** | second attack | heal / defend 2 | buff 2 |
| **T** | finisher | crowd control | food / water / conjure |
| **A** | interrupt / stealth | | |
| **G** | execute / taunt | dispel / cleanse | |
| **Z** | pull | | |
| **X** | cooldown (+ burst racial in the same press) | | |
| **C** | mobility (gap closer / escape) | | |
| **1 2 3** | auras / aspects / totems / pets; a form only from caster form | target self, party 1–2 | pet attack, follow, stay |
| **V B** | racials (combat, utility; warlock: burst racial on B) | | |
| **4 5** | items: potions | target party 3–4 | pet ability 1–2 |
| **Z X C V** (items) | | combat items | food, elixirs, everyday items |
| **A** (extra) | | | interact (loot, talk, pick up) |
| **B** (extra) | | character panel | all bags |
| **E S D F** | move forward, left, back, right | | |

When you change form or stance (Cat, Bear, Battle, Defensive, Berserker, rogue Stealth), the Fight keys change, and each key keeps its job: W is Claw in Cat Form and Lacerate in Bear Form. Shift and Ctrl stay the same, except a few keys where the form can't cast the caster spell and gets its own: a druid's Shift Q is Nature's Swiftness + Healing Touch, Barkskin in Cat and Frenzied Regeneration in Bear. A caster heal or buff with no form version leaves the form and casts in the same press.

**The keyboard is for fighting.** To change form or stance on purpose, click the game's stance bar on top of the number row; the Hearthstone and other things between fights are clicks too (drag them into the click-only room). In a fight the keys switch for you: after a druid heal or dispel, **1** takes you back to Cat and **2** to Bear, but only from caster form, so a slip never knocks you out of a form. A warrior key whose spell needs another stance switches you there first (A Pummel, C Charge from Defensive, Shift W / R Shield Block / Shield Wall, Shift G Berserker Rage); press it again to cast.

With the game's mouseover cast on (`/lazy settings` turns it on), every key casts on the unit under your mouse, on the world or on a party frame, else on your target, else on you for a helpful spell. Prowl doesn't get its own bar in Forever, so Cat W and R are small macros that cast Ravage and Pounce while you're prowling.

Every class, key by key: [CLASSES.md](CLASSES.md). How to fight with it: [play/](play/README.md). Why it's built this way: [DESIGN.md](DESIGN.md).

## Your items

The keys below are **yours**: Lazy binds them but never fills or empties their buttons, so what you put there survives every `/lazy`. Drag items on; empty buttons stay hidden and only show while you drag. So is every key Lazy has nothing on for your character: put a spell or item on it and it stays, and the key presses it.

| Keys | Where | Meant for |
|---|---|---|
| **4 · 5** | plain number row | health potion · mana / rage potion |
| **Shift + Z X C V** | Shift bottom row | bandage, trinket 1, trinket 2, spare (healthstone, explosive...) |
| **Ctrl + Z X C V** | Ctrl bottom row | food and drink, well-fed food, elixirs / scrolls, quest item or fishing pole |
| **click only** (12 buttons) | Action Bar 8, right of the Ctrl grid | anything you'd rather click than press: quest items, fishing pole, spare food, toys |

Spellbook (P), talents (N), quest log (L) and map (M) keep their default keys.

## Game keys Lazy took, and where they went

Lazy's keys sit on the game's left-hand defaults. Anything the game had there moves to **Ctrl + a right-hand letter**: things you use out of combat, so your left thumb holds Ctrl while the right hand leaves the mouse for a moment. Lazy reads what your account really had on each key, moves it, and lists every change in its status line the first time.

| Game action | Old key | New key |
|---|---|---|
| Character panel | C | **Shift+B** |
| Open all bags | B | **Ctrl+B** |
| Sheathe / unsheathe weapon | Z | **Ctrl+H** (holster) |
| Sit / move down | X | **Ctrl+K** (kneel) |
| Target last hostile | G | **Ctrl+L** (last) |
| Enemy nameplates | V | **Ctrl+N** (nameplates) |
| Friendly nameplates | Shift+V | **Ctrl+J** |
| All nameplates | Ctrl+V | **Ctrl+U** |
| Chat reply | R | **Ctrl+Y** |
| Re-whisper | Shift+R | **Ctrl+I** |
| Toggle sound | Ctrl+S | **Ctrl+O** (off) |
| Item comparison cycling | Shift+C | **Ctrl+P** (peek) |
| Move, strafe | W A S D | **E S D F**, also with Shift or Ctrl held |
| Turn left / right | Q E (A D on some setups) | mouse: hold right button and move |
| Action bar page 1–6 | Shift+1–6, Shift+mouse wheel | gone: Shift+1–5 target your party, Shift+wheel zooms |

Spellbook (P), talents (N), quest log (L), map (M), social (O), guild (J), group finder (I), reputation (U) and the other right-hand panel keys stay where the game put them.

**Keys Lazy doesn't use on a character stay the game's.** Keybinds are set after the bars and saved for each character. A key whose button is empty in every form keeps what you bound to it yourself; otherwise it gets the game's own action back: a Tauren has no B racial, so B opens the bags; a class without a pull spell gets its sheathe key back on Z. Where the game's own action would press a bar button or move you (an empty 3 would press main bar button 3, an empty A would turn left), the key is left unbound instead. Your item keys (4 5, Shift and Ctrl Z X C V) stay bound even while empty. `/lazy` lists every key it gave back or left unbound. Learned a spell for an empty key? Run `/lazy` again.

## Mouse: click casting on party/raid frames

Hold a modifier and click a teammate's frame: the spell goes straight onto them, no targeting. Same scheme for every class (`/lazy raidframes`):

| Click | Job | Druid |
|---|---|---|
| Left | select target | |
| Right | menu | |
| Shift + Left | quick heal | Rejuvenation |
| Shift + Right | second heal / HoT | Regrowth |
| Ctrl + Left | big heal | Healing Touch |
| Ctrl + Right | dispel | Remove Curse |
| Middle | second dispel | Cure / Abolish Poison |
| Shift + Ctrl + Left | buff 1 | Mark of the Wild |
| Shift + Ctrl + Right | buff 2 | Thorns |
| Shift + Middle | emergency / resurrect | Revive |
| Ctrl + Middle | combat resurrect (druid only) | Rebirth |

No Alt anywhere, so it works on a 4-row board like the Voyager.

## Order of setup

1. Flash layer 1 (see [KEYBOARD.md](KEYBOARD.md)).
2. Nothing to set in the game options: `/lazy` turns the bars on and saves keybinds for each character (Character Specific Keybindings turns on by itself).
3. Type `/lazy` on each character.

## Manual fallback (no addon)

If the addon doesn't load, paste these lines into the chat box one at a time. The last line saves.

```
/run local b=SetBinding b("E","MOVEFORWARD")b("D","MOVEBACKWARD")b("S","STRAFELEFT")b("F","STRAFERIGHT")
/run local b=SetBinding for i,k in ipairs({"Q","W","R","T","A","G","Z","X","C"}) do b(k,"ACTIONBUTTON"..i) end for _,k in ipairs({"4","5","6","7","8","9","0","-","="}) do b(k) end
/run local b,p=SetBinding,"MULTIACTIONBAR1BUTTON" for i,k in ipairs({"Q","W","R","T","G"}) do b("SHIFT-"..k,p..i) end
/run local b,p=SetBinding,"MULTIACTIONBAR2BUTTON" for i,k in ipairs({"Q","W","R","T","G"}) do b("CTRL-"..k,p..i) end
/run local b,p=SetBinding,"MULTIACTIONBAR3BUTTON" for i,k in ipairs({"1","2","3","V","B"}) do b(k,p..i) end
/run local b=SetBinding b("SHIFT-1","TARGETSELF") for i=1,4 do b("SHIFT-"..(i+1),"TARGETPARTYMEMBER"..i) end SaveBindings(1)
```

To undo all keybinds: Esc → Options → Keybindings → Reset to Default.
