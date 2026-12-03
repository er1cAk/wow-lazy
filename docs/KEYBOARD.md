# Layer 1 — Keyboard (Oryx)

There are two separate layouts:

| Layer | Decides | Where | Page |
|---|---|---|---|
| **1. Keyboard** | which physical key sends which keystroke (W, Shift, Ctrl…) | Oryx, flashed to the keyboard | this page |
| **2. WoW** | what each keystroke or click does in the game | the addon (`/lazy`) | [KEYBINDS.md](KEYBINDS.md) |

Switching keyboards means redoing only layer 1. The WoW layer stays the same.

The diagram below shows layout v2 (`/lazy v2`); layout v1 (`/lazy`, `/lazy v1`) uses the same keyboard layer with other jobs on the keys ([v1's page](https://github.com/er1cAk/wow-lazy/blob/v1.6.0/docs/KEYBOARD.md)).


Lazy only binds keys that **every keyboard has**: the number row 1–5, the top and home letter rows (Q–T, A–G), Shift, Ctrl and Space; the bottom row (Z–B) keeps the game's own keys. No Alt key is needed. So the same in-game binds work on:

- a **ZSA Moonlander** or **ZSA Voyager** (configured in Oryx),
- any other split keyboard with at least 6 columns per side and 2 thumb keys,
- a **normal keyboard**, with nothing to set up.

The split-keyboard layer below just puts those keys where the left hand rests. It is optional.

## The layout (left half)

Designed for the smallest common board, the Voyager: 6 columns, 4 rows, 2 thumb keys. The outer pinky column keeps Erik's everyday keys (Esc, Tab, Backspace, Shift).

```
 ┌───────┬───────┬───────┬───────┬───────┬───────┐
 │  Esc  │   1   │   2   │   3   │   4   │   5   │
 │       │ pull  │  cd   │escape │racial │ more  │   Shift+1–5 = your fight items
 ├───────┼───────┼───────┼───────┼───────┼───────┤
 │  Tab  │   Q   │   W   │   E   │   R   │   T   │
 │ next  │opener │filler │  fwd  │ abil2 │finish │
 ├───────┼───────┼───────┼───────┼───────┼───────┤
 │ Bksp  │   A   │   S   │   D   │   F   │   G   │
 │       │interr.│ left  │ back  │ right │execute│
 ├───────┼───────┼───────┼───────┼───────┼───────┤
 │ Shift │   Z   │   X   │   C   │   V   │   B   │
 │ heals │sheathe│  sit  │ char. │ names │ bags  │   the game's own keys
 └───────┴───────┴───────┴───────┴───────┴───────┘
   Moonlander only, extra row under Z (like a normal keyboard's bottom row):
   ┌───────┬───────┐
   │ Ctrl  │  Alt  │   layer-switch / hold keys move to the arrow keys (Alt isn't used by Lazy)
   └───────┴───────┘
                                 ┌───────┬───────┐
                 thumb keys →    │ Space │ Ctrl  │
                                 │ jump  │ buffs │
                                 └───────┴───────┘
                                   ↑ closest to the keys
```

- **ESDF** is movement. Abilities sit around it, so the fingers never leave home.
- **Shift** on the outer pinky column, bottom row: hold it with the pinky for heals/defensives/CC/cleanses, and **Shift+1–5** for your fight items (potions, bandage, trinkets).
- **Bottom row** Z X C V B is the game's own (sheathe, sit, character, nameplates, bags), with or without Shift or Ctrl.
- **Thumbs:** Space (jump) on the key closest to the keyboard, **Ctrl** next to it for buffs/utility. Every split board has at least these two.
- **Moonlander:** the first two keys of the extra row under Z are **Ctrl** and **Alt**, where a normal keyboard has them. Move any layer-switch or hold keys from there to the arrow keys. Lazy doesn't use Alt at all, so it's only there for typing habits.
- **Voyager:** no extra row, so Ctrl lives on the thumb next to Space.
- **Right half:** normal letters and Enter, for chat.

## Oryx (Moonlander and Voyager)

1. Go to configure.zsa.io, sign in and open your layout.
2. Add a new layer and name it **WoW**.
3. On the WoW layer, set the left half exactly as in the diagram.
4. Use **plain keys only** on this layer. No tap-hold, home-row mods or dual-function keys (for example Z that turns into Ctrl when held): they add input delay and can fire the wrong key in combat.
5. Thumbs: **Space** on the key closest to the keyboard, **Left Ctrl** next to it. Outer column top to bottom: **Esc, Tab, Backspace, Left Shift**. On a Moonlander, the first two keys of the extra row under Z are **Left Ctrl** and **Left Alt**; move any layer-switch or hold keys from that row to the arrow keys.
6. Add a **Toggle layer: WoW** (TG) key on your normal layer and the same toggle on the WoW layer, to switch between playing and typing. A right-half key works well, since the right hand is free for it between fights.
7. Compile, download, and flash with ZSA's **Keymapp** app.
8. Test in a text editor: left keys type plain letters, the outer column gives Esc/Tab/Backspace/Shift, the thumbs give Space and Ctrl.

Oryx layouts live in your ZSA account, so every computer flashes the same one. Switching to another board means rebuilding only this one layer; the in-game binds don't change.

## Other keyboards

- **Normal keyboard:** nothing to do. Shift and Ctrl are already where the layout expects them.
- **Other split keyboards (QMK, ZMK, Vial…):** make a layer that matches the diagram, with plain keys and no tap-hold.

If you change this layer, keep the layout's keybinds (`binds` in `Layouts/V2/Layout.lua`) and the diagram here in sync.
