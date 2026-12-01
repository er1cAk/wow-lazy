# Layer 2 — WoW (the addon)

What each keystroke or click does in the game. `/lazy` sets all of it; nothing here depends on which keyboard you have. For where the keys physically sit, see [KEYBOARD.md](KEYBOARD.md) (layer 1).

## Keys

Every key is bound to an action bar **slot**, and each slot has the same job on every class. Druid examples:

| Key | Job | Plain | Hold **Shift** | Hold **Ctrl** |
|---|---|---|---|---|
| W | main filler | Claw / Maul | heal 1 (Rejuvenation) | buff 1 (Mark of the Wild) |
| R | second ability | Rake / Swipe | heal 2 (Regrowth) | buff 2 (Thorns) |
| Q | third ability / opener | Shred / Demoralizing Roar | big heal (Healing Touch) | mount |
| T | finisher | Rip / Bash | crowd control (Entangling Roots) | food / water |
| G | execute / taunt | Ferocious Bite / Growl | dispel (Remove Curse) | Hearthstone |
| X | cooldown | Tiger's Fury / Enrage | | |
| C | gap closer / escape | Dash / Feral Charge | | |
| A | stealth / interrupt | Prowl | | |
| Z | pull / debuff | Faerie Fire (Feral) | | |
| V | combat racial | War Stomp | | |
| B | utility racial | Cultivation | | |
| 1 2 3 | forms / stances / pets | Cat, Bear, Travel | 1–5: target self, party 1–4 | |
| E S D F | move forward, left, back, right | | | |

Cat Form, Bear Form, Prowl and warrior stances each have their own main bar, so W–Z change with the form. Bar 2 (Shift/Ctrl layers) and Bar 3 (racials, Hearthstone) stay the same in every form.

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
| Shift + Middle | emergency / resurrect | Rebirth |

No Alt anywhere, so it works on a 4-row board like the Voyager.

## Order of setup

1. Flash layer 1 (see [KEYBOARD.md](KEYBOARD.md)).
2. Game options: Character Specific Keybindings off; Action Bar 2 and 3 on.
3. Type `/lazy` on each character.

## Manual fallback (no addon)

If the addon doesn't load, paste these lines into the chat box one at a time. The last line saves.

```
/run local b=SetBinding b("E","MOVEFORWARD")b("D","MOVEBACKWARD")b("S","STRAFELEFT")b("F","STRAFERIGHT")
/run local b=SetBinding b("W","ACTIONBUTTON1")b("R","ACTIONBUTTON2")b("Q","ACTIONBUTTON3")b("T","ACTIONBUTTON4")b("G","ACTIONBUTTON5")b("X","ACTIONBUTTON6")b("C","ACTIONBUTTON7")b("A","ACTIONBUTTON8")b("Z","ACTIONBUTTON9")
/run local b=SetBinding b("1","MULTIACTIONBAR1BUTTON1")b("2","MULTIACTIONBAR1BUTTON2")b("3","MULTIACTIONBAR1BUTTON3")b("SHIFT-W","MULTIACTIONBAR1BUTTON4")b("SHIFT-R","MULTIACTIONBAR1BUTTON5")
/run local b=SetBinding b("SHIFT-Q","MULTIACTIONBAR1BUTTON6")b("SHIFT-T","MULTIACTIONBAR1BUTTON7")b("SHIFT-G","MULTIACTIONBAR1BUTTON8")b("CTRL-W","MULTIACTIONBAR1BUTTON9")b("CTRL-R","MULTIACTIONBAR1BUTTON10")
/run local b=SetBinding b("CTRL-Q","MULTIACTIONBAR1BUTTON11")b("CTRL-T","MULTIACTIONBAR1BUTTON12")b("CTRL-G","MULTIACTIONBAR2BUTTON1")b("SHIFT-1","TARGETSELF")b("SHIFT-2","TARGETPARTYMEMBER1")
/run local b=SetBinding b("SHIFT-3","TARGETPARTYMEMBER2")b("SHIFT-4","TARGETPARTYMEMBER3")b("SHIFT-5","TARGETPARTYMEMBER4")b("V","MULTIACTIONBAR2BUTTON2")b("B","MULTIACTIONBAR2BUTTON3") SaveBindings(1)
```

To undo all keybinds: Esc → Options → Keybindings → Reset to Default.
