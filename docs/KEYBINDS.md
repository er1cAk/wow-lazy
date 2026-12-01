# Keyboard setup

LazyBars binds keys in the game. This page covers the keyboard side, for a ZSA Moonlander configured in Oryx. On a normal keyboard you can skip it.

## Oryx (ZSA Moonlander)

1. Go to configure.zsa.io, sign in and open your layout.
2. Add a new layer and name it **WoW**.
3. On the WoW layer, set the **left half** like a normal QWERTY keyboard:
   - Number row: Esc, 1, 2, 3, 4, 5
   - Row 2: Tab, Q, W, E, R, T
   - Row 3: (anything), A, S, D, F, G
   - Row 4: (anything), Z, X, C, V, B
4. Use plain keys only. Turn **off** tap-hold, home-row mods and dual-function keys on this layer; they add input delay you will feel in combat.
5. Left thumb cluster: put **Left Shift, Left Ctrl, Left Alt** on the three biggest thumb keys (plain keys, not one-shot). Put **Enter** on another thumb key so you can open chat.
6. Add a **Toggle layer: WoW** key on your normal layer, and the same toggle on the WoW layer, to switch between playing and typing.
7. Keep the right half as normal letters so you can type in chat.
8. Compile, download, and flash with ZSA's **Keymapp** app (press the reset button when it asks).
9. Test in a text editor: left keys type plain letters, thumb keys act as Shift / Ctrl / Alt.

## Order of setup

1. Flash the WoW layer.
2. Game options: Character Specific Keybindings off; Action Bar 2 and 3 on.
3. Type `/lazy` on each character.

## Manual fallback (no addon)

If the addon doesn't load, paste these lines into the chat box one at a time. The last line saves.

```
/run local b=SetBinding b("E","MOVEFORWARD")b("D","MOVEBACKWARD")b("S","STRAFELEFT")b("F","STRAFERIGHT")
/run local b=SetBinding b("W","ACTIONBUTTON1")b("R","ACTIONBUTTON2")b("Q","ACTIONBUTTON3")b("T","ACTIONBUTTON4")b("G","ACTIONBUTTON5")b("X","ACTIONBUTTON6")b("C","ACTIONBUTTON7")b("A","ACTIONBUTTON8")b("Z","ACTIONBUTTON9")
/run local b=SetBinding b("1","MULTIACTIONBAR1BUTTON1")b("2","MULTIACTIONBAR1BUTTON2")b("3","MULTIACTIONBAR1BUTTON3")b("SHIFT-W","MULTIACTIONBAR1BUTTON4")b("SHIFT-R","MULTIACTIONBAR1BUTTON5")
/run local b=SetBinding b("SHIFT-Q","MULTIACTIONBAR1BUTTON6")b("SHIFT-T","MULTIACTIONBAR1BUTTON7")b("SHIFT-G","MULTIACTIONBAR1BUTTON8")b("CTRL-W","MULTIACTIONBAR1BUTTON9")b("CTRL-R","MULTIACTIONBAR1BUTTON10")
/run local b=SetBinding b("CTRL-Q","MULTIACTIONBAR1BUTTON11")b("CTRL-T","MULTIACTIONBAR1BUTTON12")b("CTRL-G","MULTIACTIONBAR2BUTTON1")b("ALT-1","TARGETSELF")b("ALT-2","TARGETPARTYMEMBER1")
/run local b=SetBinding b("ALT-3","TARGETPARTYMEMBER2")b("ALT-4","TARGETPARTYMEMBER3")b("ALT-5","TARGETPARTYMEMBER4") SaveBindings(1)
```

To undo all keybinds: Esc → Options → Keybindings → Reset to Default.
