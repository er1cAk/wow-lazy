# Layer 2 — WoW (the addon)

This page describes **layout v2** (`/lazy v2`). Layout v1 (`/lazy`, `/lazy v1`) is frozen as released in 1.6: [its page](https://github.com/er1cAk/wow-lazy/blob/v1.6.0/docs/KEYBINDS.md).

What each keystroke or click does in the game. `/lazy` sets all of it; nothing here depends on which keyboard you have. For where the keys physically sit, see [KEYBOARD.md](KEYBOARD.md) (layer 1).

## The screen is your keyboard

Every button sits at its key's spot. One small keyboard per layer, side by side: Shift on the left, plain in the middle, Ctrl on the right, three rows each: the number row, the top row and the home row. Columns are the keyboard's columns (straight on a Moonlander or Voyager), rows are its rows. E S D F are movement, so their spots stay empty, and so does every key without a button. **The keyboard is for fighting**; the bottom row (Z X C V B, with or without Shift or Ctrl) is the game's own: sit, character, bags, nameplates, sheathe.

```
                                       [ stance bar: click ]
          Shift                       plain                       Ctrl
 ┌─⇧1──┬─⇧2──┬─⇧3──┬─⇧4──┬─⇧5──┐  ┌──1──┬──2──┬──3──┬──4──┬──5──┐  ┌─^1──┬─^2──┬─^3──┬─^4──┬─^5──┐   number row
 ├─⇧Q──┼─⇧W──┼─ · ─┼─⇧R──┼─⇧T──┤  ├──Q──┼──W──┼─ · ─┼──R──┼──T──┤  ├─^Q──┼─^W──┼─ · ─┼─^R──┼─^T──┤   top row
 ├─⇧A──┼─ · ─┼─ · ─┼─ · ─┼─⇧G──┤  ├──A──┼─ · ─┼─ · ─┼─ · ─┼──G──┤  ├─ · ─┼─ · ─┼─ · ─┼─ · ─┼─^G──┤   home row
 └─────┴─────┴─────┴─────┴─────┘  └─────┴─────┴─────┴─────┴─────┘  └─────┴─────┴─────┴─────┴─────┘
 1-5 your fight items             1-5 pull · cooldown · mobility   1-5 pet bar
 heals · defend · CC · cleanse        · racial · one more           mount · buffs · food
                                  Q-G fight
                [ click bar: auras, aspects, armors, pets ]  [ your click-only rooms ]
```

Behind it, the game's bars. The grid bars are 6 buttons wide (the empty 6th column is the gap between layers):

| Bar | Layer, rows | Keys |
|---|---|---|
| Action Bar 4 | plain number row | 1 2 3 4 5 |
| Main bar, 2 rows | plain top + home rows | Q W R T, A G; the game swaps it for forms and stances |
| Action Bar 6 | Shift number row | Shift + 1–5: yours |
| Action Bar 2, 2 rows | Shift top + home rows | Shift + Q W R T, A G |
| Pet bar | Ctrl number row | Ctrl + 1–5 (hunter, warlock) |
| Action Bar 3, 2 rows | Ctrl top + home rows | Ctrl + Q W R T, G |
| Stance bar | on top of the number row | no keys: click to change form or stance |
| Action Bar 7 | under the main bar | no keys: Lazy's click bar (auras, aspects, armors, pets, the utility racial) |
| Action Bar 5, Action Bar 8 | under Ctrl, right of Ctrl | no keys: yours, click only |

The number row isn't swapped for forms. Where a class's 1, 2 or 3 spell differs by form, Lazy makes one character macro for that key that picks the spell by form (`Lazy Key 2`: `/cast [bonusbar:1] Shifting Power; [bonusbar:3] Enrage; Innervate`). Where it's the same in every form, the spell goes on the button. Shift and Ctrl keys a class gives a form's own spell work the same way (`Lazy Key Shift Q`). In a form where such a key has nothing, its button shows the key's spell from another form, greyed out, instead of a question mark.

## Same key, same job, every class

| Key | Plain | Shift + | Ctrl + |
|---|---|---|---|
| **1** | pull | your fight items (potions, bandage, trinkets) | pet bar: attack, follow, stay, pet ability 1–2 |
| **2** | cooldown (+ burst racial in the same press) | | |
| **3** | mobility (gap closer / escape) | | |
| **4** | combat racial | | |
| **5** | one more fight spell (warlock: burst racial) | | |
| **Q** | opener | emergency | mount / travel |
| **W** | builder | heal / defend 1 | buff 1 |
| **R** | second attack | heal / defend 2 | buff 2 |
| **T** | finisher | crowd control | food / water / conjure |
| **A** | interrupt / stealth | second cleanse | interact (loot, talk, pick up) |
| **G** | execute / taunt | cleanse | |
| **E S D F** | move forward, left, back, right | | |
| **Z X C V B** | the game's: sheathe, sit, character, nameplates, bags | the game's | the game's |

When you change form or stance (Cat, Bear, Battle, Defensive, Berserker, rogue Stealth), the Fight keys change, and each key keeps its job: W is Claw in Cat Form and Lacerate in Bear Form. Shift and Ctrl stay the same, except a few keys where the form can't cast the caster spell and gets its own: a druid's Shift Q is Nature's Swiftness + Healing Touch, Barkskin in Cat and Frenzied Regeneration in Bear. A caster heal, cleanse or buff with no form version leaves the form and casts in the same press.

**Forms, stances and what you set once are clicks.** Change form or stance on the game's stance bar on top of the number row. Auras, aspects, armors, pet summons and the utility racial (Perception, Find Treasure, Cannibalize) are on Lazy's click bar under the main bar. The Hearthstone and your other things go in the click-only rooms. In a fight the keys switch for you: a druid heal or cleanse leaves Cat or Bear in the same press (click Cat on the stance bar to go back); a warrior key whose spell needs another stance switches you there first (A Pummel, 3 Charge from Defensive, Shift W / R Shield Block / Shield Wall, Shift G Berserker Rage), press it again to cast.

With the game's mouseover cast on (`/lazy settings` turns it on), every key casts on the unit under your mouse, on the world or on a party frame, else on your target, else on you for a helpful spell. Party members: the game's F1–F5, mouseover, or a click on their frame. Prowl doesn't get its own bar in Forever, so Cat W and R are small macros that cast Ravage and Pounce while you're prowling.

Every class, key by key: [CLASSES.md](CLASSES.md). How to fight with it: [play/](play/README.md). Why it's built this way: [DESIGN.md](DESIGN.md).

## Your items

The keys below are **yours**: Lazy binds them but never fills or empties their buttons, so what you put there survives every `/lazy`. Drag items on; empty buttons stay hidden and only show while you drag. So is every key Lazy has nothing on for your character: put a spell or item on it and it stays, and the key presses it. If an item sits on a key Lazy fills now (a potion on 4 from an older layout), `/lazy` moves it to a free Shift 1–5 key, or a click-only room, and says where.

| Keys | Where | Meant for |
|---|---|---|
| **Shift + 1 2 3 4 5** | Shift number row | health potion, mana / rage potion, bandage, trinket 1, trinket 2 |
| **click only** (6 + 12 buttons) | Action Bar 5 under the Ctrl grid, Action Bar 8 right of it | Hearthstone, food and drink, elixirs, quest items, fishing pole, toys |

## Game keys Lazy took, and where they went

Lazy reads what your account really had on each key, moves it, and lists every change in its status line the first time.

| Game action | Old key | New key |
|---|---|---|
| Target last hostile | G | **Ctrl+L** (last) |
| Chat reply | R | **Ctrl+Y** |
| Re-whisper | Shift+R | **Ctrl+I** |
| Toggle sound | Ctrl+S | **Ctrl+O** (off) |
| Move, strafe | W A S D | **E S D F**, also with Shift or Ctrl held |
| Turn left / right | Q E (A D on some setups) | mouse: hold right button and move |
| Action bar page 1–6 | Shift+1–6, Shift+mouse wheel | gone: Shift+1–5 are your item keys, Shift+wheel zooms |

The bottom row keeps the game's keys: sheathe (Z), sit (X), character (C), nameplates (V, Shift+V, Ctrl+V), bags (B). An older Lazy had moved them; `/lazy` gives them back and frees the keys they had moved to (Ctrl+H, K, N, J, U, P, Shift+B, Ctrl+B), unless you bound something of your own there. Spellbook (P), talents (N), quest log (L), map (M) and the other right-hand panel keys stay where the game put them.

**Keys Lazy doesn't use on a character stay the game's.** Keybinds are set after the bars and saved for each character. A key whose button is empty in every form keeps what you bound to it yourself; otherwise it gets the game's own action back. Where the game's own action would press a bar button or move you (an empty 5 would press main bar button 5, an empty A would turn left), the key is left unbound instead. Your item keys (Shift 1–5) stay bound even while empty. `/lazy` lists every key it gave back or left unbound. Learned a spell for an empty key? Run `/lazy` again.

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
3. Type `/lazy v2` on each character (`/lazy` alone keeps the layout it last used; v1 until you choose).

## Manual fallback (no addon)

If the addon doesn't load, paste these lines into the chat box one at a time. The last line saves.

```
/run local b=SetBinding b("E","MOVEFORWARD")b("D","MOVEBACKWARD")b("S","STRAFELEFT")b("F","STRAFERIGHT")
/run local b=SetBinding for k,i in pairs({A=1,G=5,Q=7,W=8,R=10,T=11}) do b(k,"ACTIONBUTTON"..i) end for _,k in ipairs({"6","7","8","9","0","-","="}) do b(k) end
/run local b=SetBinding for i=1,5 do b(tostring(i),"MULTIACTIONBAR3BUTTON"..i) b("SHIFT-"..i,"MULTIACTIONBAR5BUTTON"..i) end
/run local b=SetBinding for k,i in pairs({A=1,G=5,Q=7,W=8,R=10,T=11}) do b("SHIFT-"..k,"MULTIACTIONBAR1BUTTON"..i) end
/run local b=SetBinding for k,i in pairs({G=5,Q=7,W=8,R=10,T=11}) do b("CTRL-"..k,"MULTIACTIONBAR2BUTTON"..i) end b("CTRL-A","INTERACTTARGET") SaveBindings(1)
```

To undo all keybinds: Esc → Options → Keybindings → Reset to Default.
