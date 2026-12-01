# Layer 2 — WoW (the addon)

What each keystroke or click does in the game. `/lazy` sets all of it; nothing here depends on which keyboard you have. For where the keys physically sit, see [KEYBOARD.md](KEYBOARD.md) (layer 1).

## Four bars, one per keyboard layer

The bars sit in a centered stack at the bottom of the screen, in the same order as the layers on your keyboard. Each shows exactly its buttons; empty ones are hidden.

```
            ┌──1──┬──2──┬──3──┬──V──┬──B──┐   Modes   forms / stances / auras · racials
            ├─^Q──┼─^W──┼─^R──┼─^T──┼─^G──┤   Ctrl    mount · buffs · food · Hearthstone
            ├─⇧Q──┼─⇧W──┼─⇧R──┼─⇧T──┼─⇧G──┤   Shift   emergency · heals · control · dispel
  ┌──Q──┬──W──┬──R──┼──T──┼──A──┼──G──┼──Z──┼──X──┬──C──┐   Fight   swaps with form / stance
  └─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

Buttons sit in the same left-to-right order as the keys on your keyboard (top row Q W R T, then A G, then Z X C), so the bar looks like your left hand.

## Same key, same job, every class

| Key | Plain (Fight bar) | Shift + | Ctrl + |
|---|---|---|---|
| **Q** | opener | emergency | mount / travel |
| **W** | builder | heal / defend 1 | buff 1 |
| **R** | second attack | heal / defend 2 | buff 2 |
| **T** | finisher | crowd control | food / water / conjure |
| **A** | interrupt / stealth | | |
| **G** | execute / taunt | dispel / cleanse | Hearthstone |
| **Z** | pull | | |
| **X** | cooldown | | |
| **C** | mobility (gap closer / escape) | | |
| **1 2 3** | forms / stances / auras / aspects / totems / pets | target self, party 1–2 | |
| **V B** | racials (combat, utility) | | |
| **4 5** | | target party 3–4 | |
| **E S D F** | move forward, left, back, right | | |

When you change form or stance (Cat, Bear, Battle, Defensive, Berserker, rogue Stealth), only the Fight bar swaps, and each key keeps its job: W is Claw in Cat Form and Maul in Bear Form. Prowl doesn't get its own bar in Forever, so Cat W and R are small macros that cast Ravage and Pounce while you're prowling.

Every class, key by key: [CLASSES.md](CLASSES.md). How to fight with it: [play/](play/README.md). Why it's built this way: [DESIGN.md](DESIGN.md).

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
2. Game options: Character Specific Keybindings off. `/lazy` turns the bars on itself.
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
