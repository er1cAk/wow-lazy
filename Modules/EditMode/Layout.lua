-- Modules/EditMode/Layout.lua: your saved Edit Mode layout (bar and frame positions). Edit this.
--
-- How to fill it:
--   1. Arrange your UI in Edit Mode (Esc -> Edit Mode) and save it as a custom layout.
--   2. Type /lazy export editmode, copy the string from the popup.
--   3. Paste it between the [[ ]] below, commit, release. Every computer gets it.
local _, ns = ...

ns.EditMode = {
  -- Name the layout gets in Edit Mode on every character. Replaced each time /lazy runs.
  name = "Lazy",

  -- Paste the export string here. Leave nil until you have one.
  -- Erik's layout with the strict keyboard grid (Lib/KeyOrder.lua): three small keyboards side by side,
  -- Shift | plain | Ctrl (plain in the middle), three rows each (number, top, home), every button at its
  -- key's spot, 2 px apart inside and between bars. The main bar is the anchor, the others hang off it:
  --   bar 6 Shift 1-5 (your fight items) / bar 2 (2 rows: Shift top + home)          (left)
  --   stance bar / bar 4 number row / main bar (2 rows: top + home)                    (middle)
  --   pet bar (Ctrl 1-5) / bar 3 (2 rows: Ctrl top + home)                            (right)
  -- Below the grids, no keys: bar 7 Lazy's click bar (auras, aspects, armors, pets) under the main bar,
  -- bar 5 your click-only room under Ctrl. Bar 8 is your click-only room too: 3 rows of 4 right of the
  -- Ctrl grid. 6 buttons per row; the 6th column and E S D F stay empty (hidden), the 6th column is the
  -- gap between layers. The stance bar sits on top of the number row: forms and stances are clicks.
  -- Not checked in game yet.
  layout = [[5 0 59 0 0 0 1 1 UIParent 23.5 -897.0 -1 ##$%%/&('%)$+$,# 0 1 0 2 0 MainActionBar -2.0 0.0 -1 ##$%%/&('%(#,# 0 2 0 0 2 MainActionBar 2.0 0.0 -1 ##$%%/&('%(#,# 0 3 0 6 0 MainActionBar 0.0 2.0 -1 ##$$%)&('%(#,# 0 4 0 0 6 MultiBarBottomRight 0.0 -2.0 -1 ##$$%)&('%(#,# 0 5 0 6 0 MultiBarBottomLeft 0.0 2.0 -1 ##$$%)&('%(#,# 0 6 0 0 6 MainActionBar 0.0 -2.0 -1 ##$$%)&('%(#,# 0 7 0 0 2 MultiBarBottomRight 2.0 0.0 -1 ##$&%/&('%(#,# 0 10 0 6 0 MultiBarRight 0.0 2.0 -1 ##$$&('% 0 11 0 6 0 MultiBarBottomRight 0.0 2.0 -1 ##$$&('%,# 0 12 0 6 0 StanceBar 0.0 4.0 -1 ##$$&('% 1 -1 0 4 4 UIParent 0.0 -242.5 -1 ##$#%$ 2 -1 1 2 2 UIParent 0.0 0.0 -1 ##$#%(&( 3 0 0 1 1 UIParent -298.0 -726.0 -1 $#3# 3 1 0 1 1 UIParent 298.0 -726.0 -1 %#3# 3 2 0 8 2 TargetFrame -4.5 -26.0 -1 %#&#3# 3 3 0 0 0 UIParent 1134.9 -405.3 -1 '$(#)#-k.G/#1#3&5#6(7-7$8+9( 3 4 0 0 0 UIParent 886.5 -407.6 -1 ,#-k.G/#0#1#2(3&5%6)7-7$8-9* 3 5 0 2 2 UIParent -822.5 -342.5 -1 &$*$3( 3 6 1 5 5 UIParent 0.0 0.0 -1 -=.+/#4$5#6(7-7$8(9( 3 7 1 4 4 UIParent 0.0 0.0 -1 3# 4 -1 1 7 7 UIParent 0.0 -4.0 -1 # 5 -1 1 7 7 UIParent 0.0 -4.0 -1 # 6 0 1 2 2 UIParent -255.0 -10.0 -1 ##$#%#&.(()( 6 1 1 2 2 UIParent -270.0 -155.0 -1 ##$#%#'+(()(-$ 6 2 1 1 1 UIParent 0.0 -25.0 -1 ##$#%$&.(()(+#,-,$ 7 -1 1 7 7 UIParent 0.0 -4.0 -1 # 8 -1 0 7 7 UIParent -1671.0 34.0 -1 #'$A%$&i 9 -1 1 7 7 UIParent 0.0 -4.0 -1 # 10 -1 1 0 0 UIParent 16.0 -116.0 -1 # 11 -1 1 8 8 UIParent -9.0 85.0 -1 # 12 -1 1 2 2 UIParent -110.0 -275.0 -1 #K$#%# 13 -1 0 8 6 BagsBar -4.0 0.0 -1 ##$#%) 14 -1 0 7 7 UIParent 1760.5 2.0 -1 ##$#%( 15 0 0 4 4 UIParent 0.0 -506.5 -1 &- 15 1 1 7 7 UIParent 0.0 17.0 -1 &- 16 -1 1 5 5 UIParent 0.0 0.0 -1 #( 17 -1 1 1 1 UIParent 0.0 -100.0 -1 ## 18 -1 1 5 5 UIParent 0.0 0.0 -1 #- 19 -1 1 7 7 UIParent 0.0 0.0 -1 ## 20 0 0 7 1 UtilityCooldownViewer -5.0 4.0 -1 ##$/%$&('%(-($)#+$,$-$ 20 1 0 4 4 UIParent 0.0 -167.0 -1 ##$*%$&('%(-($)#+$,$-$ 20 2 0 8 2 PlayerFrame -20.0 -12.0 -1 ##$$%$&('((-($)#+$,$-$ 20 3 1 7 7 UIParent 420.0 430.0 -1 #$$$%#&('((-($)#*#+$,$-$.-.$ 21 -1 1 7 7 UIParent -410.0 380.0 -1 ##%#&#'((()#*-*$+#,&-#.#/(0#1# 22 0 1 8 7 UIParent -457.0 336.0 -1 #$$$%#&('((#)U*$+%,$-#.#/U0% 22 1 1 1 1 UIParent 0.0 -40.0 -1 &('()U*#+% 22 2 1 1 1 UIParent 0.0 -90.0 -1 &('()U*#+% 22 3 1 1 1 UIParent 0.0 -130.0 -1 &('()U*#+% 23 -1 1 0 0 UIParent 0.0 0.0 -1 ##$#%$&7&%'7(%)U+$,$-$.(/U 24 -1 1 1 1 UIParent 0.0 -182.0 -1 # 25 -1 1 5 7 UIParent -28.0 128.0 -1 # 26 0 0 7 7 UIParent -962.0 0.0 -1 #$ 26 1 0 8 2 BagsBar 26.0 2.0 -1 #$ 27 -1 1 4 4 Minimap -68.0 -68.0 -1 #- 28 -1 1 4 4 UIParent 0.0 0.0 -1 #( 29 0 0 8 2 SwingTimerOffHandFrame 0.0 4.0 -1 #($U%#&D&%'2($)$ 29 1 0 7 7 UIParent -1069.0 2.0 -1 #($U%#&D&%'2($)$ 29 2 0 8 2 SwingTimerMainHandFrame 0.0 4.0 -1 #($U%#&D&%'2($)$]],
}
