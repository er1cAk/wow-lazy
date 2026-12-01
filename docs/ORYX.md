# Oryx setup (ZSA Moonlander)

The keyboard side of LazyBars. The addon binds keys in the game; this layer puts those keys where the left hand rests.

Not tested on Erik's board yet. Update this page with the real layout (or a link to it) once it's flashed.

## The WoW layer

Left half (what the game sees). Abilities from the addon are shown under each key.

```
 ┌───────┬───────┬───────┬───────┬───────┬───────┬───────┐
 │  Esc  │   1   │   2   │   3   │   4   │   5   │       │
 │       │ form1 │ form2 │ form3 │       │       │       │
 ├───────┼───────┼───────┼───────┼───────┼───────┼───────┤
 │  Tab  │   Q   │   W   │   E   │   R   │   T   │       │
 │ next  │ abil3 │filler │  fwd  │ abil2 │finish │       │
 ├───────┼───────┼───────┼───────┼───────┼───────┼───────┤
 │       │   A   │   S   │   D   │   F   │   G   │       │
 │       │stealth│ left  │ back  │ right │execute│       │
 ├───────┼───────┼───────┼───────┼───────┼───────┼───────┘
 │       │   Z   │   X   │   C   │   V   │   B   │
 │       │ pull  │  cd   │escape │       │       │
 └───────┴───────┴───────┴───────┴───────┴───────┘
                         ┌───────┬───────┬───────┐
       thumb cluster →   │ Shift │ Ctrl  │  Alt  │   + Enter on a spare thumb key
                         └───────┴───────┴───────┘
```

- **ESDF** is movement. Abilities sit around it, so the fingers never leave home.
- **Shift / Ctrl / Alt** on the thumbs turn every letter into 3 more binds without moving the fingers: Shift = heals/defensives/CC, Ctrl = buffs/utility, Alt+1–5 = target self/party.
- **Right half:** keep normal letters so you can type in chat.

## Steps

1. Go to configure.zsa.io, sign in and open your layout.
2. Add a new layer and name it **WoW**.
3. On the WoW layer, set the left half exactly as in the diagram: plain `Esc 1 2 3 4 5`, `Tab Q W E R T`, `A S D F G`, `Z X C V B`.
4. Use **plain keys only** on this layer. Turn off tap-hold, home-row mods and dual-function keys; they add input delay you feel in combat.
5. Left thumb cluster: **Left Shift, Left Ctrl, Left Alt** on the three biggest thumb keys (plain, not one-shot). **Enter** on another thumb key to open chat.
6. Add a **Toggle layer: WoW** (TG) key on your normal layer, and the same toggle on the WoW layer, to switch between playing and typing.
7. Compile, download, and flash with ZSA's **Keymapp** app (press the reset button when it asks).
8. Test in a text editor: left keys type plain letters, thumb keys act as Shift / Ctrl / Alt.

## Keeping it in sync

Oryx layouts live in your ZSA account, so every computer flashes the same layout. If you change the WoW layer, update the diagram here and, if keys moved, `Modules/Keybinds/Layout.lua`.
