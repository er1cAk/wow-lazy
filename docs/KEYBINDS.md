# In-game keybinds

The addon sets these with `/lazy binds`. For the keyboard side, see [KEYBOARD.md](KEYBOARD.md).

## Order of setup

1. Flash the WoW layer (see [KEYBOARD.md](KEYBOARD.md)).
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
