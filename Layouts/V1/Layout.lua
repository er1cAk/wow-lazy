-- Layouts/V1/Layout.lua: layout v1, the 1.x layout (as released in 1.6). /lazy and /lazy v1 use it.
-- Frozen: kept as it was so you can always go back. New spells and ideas go into v2.
--
-- Strict keyboard grid, one small keyboard per layer, side by side, Shift | plain | Ctrl:
--
--         Shift                plain                Ctrl
--                         [1] [2] [3] [4] [5]                         number row
--   [Q] [W]  .  [R] [T]   [Q] [W]  .  [R] [T]   [Q] [W]  .  [R] [T]   top row
--    .   .   .   .  [G]   [A]  .   .   .  [G]    .   .   .   .  [G]   home row
--   [Z] [X] [C] [V]  .    [Z] [X] [C] [V] [B]   [Z] [X] [C] [V]  .    bottom row
--
-- Every class uses the same key for the same job:
--   W builder   R second attack   Q opener   T finisher   G execute / taunt
--   X cooldown  C mobility        A interrupt / stealth    Z pull
--   1 2 3 forms / stances / auras / aspects / totems / pets   V B racials
-- Shift + the same keys = heal, defend, control. Ctrl + the same keys = buffs, utility.
-- Yours, never filled by Lazy: 4 5 potions, Shift Z X C V combat items, Ctrl Z X C V everyday items.
local _, ns = ...

local SLOT = {
  MAIN = 1,    -- main bar, plain top + home rows, no form (caster / no stance)
  FORM1 = 73,  -- the main bar in cat form / battle stance / rogue stealth
  FORM2 = 85,  -- ... defensive stance (and druid prowl, only if the client swaps for it)
  FORM3 = 97,  -- ... bear form / berserker stance
  SHIFT = 61,  -- Action Bar 2: Shift top + home rows
  CTRL = 49,   -- Action Bar 3: Ctrl top + home rows
  MODES = 25,  -- Action Bar 4: plain number row
  BOTTOM = 157, -- Action Bar 7: plain bottom row
  ITEMS_CTRL = 37,   -- Action Bar 5: Ctrl bottom row, everyday items: YOURS
  ITEMS_SHIFT = 145, -- Action Bar 6: Shift bottom row, combat items: YOURS
}

ns.Layouts.v1 = {
  name = "v1",
  title = "the 1.x layout: fight keys on Z X C, forms on 1 2 3",
  SLOT = SLOT,
  -- The game's frame for each bar (Lib/KeyOrder.lua reads its fill direction).
  FRAME = {
    [SLOT.MAIN] = "MainActionBar", [SLOT.SHIFT] = "MultiBarBottomLeft", [SLOT.CTRL] = "MultiBarBottomRight",
    [SLOT.MODES] = "MultiBarRight", [SLOT.BOTTOM] = "MultiBar6",
    [SLOT.ITEMS_CTRL] = "MultiBarLeft", [SLOT.ITEMS_SHIFT] = "MultiBar5",
  },
  -- Each bar's keys, rows from top to bottom ("." = no button there).
  grids = {
    numbers = { frame = "MultiBarRight", rows = { "12345" } },
    fight   = { frame = "MainActionBar", rows = { "QW.RT", "A...G" } },
    bottom  = { frame = "MultiBar6",     rows = { "ZXCVB" } },
    mod     = { rows = { "QW.RT", "....G" } },  -- frame given by the caller (Shift or Ctrl bar)
    items   = { rows = { "ZXCV" } },
  },
  -- Which grid each plan list uses (fight for everything else), and the Shift / Ctrl bars.
  kinds = { [SLOT.SHIFT] = "mod", [SLOT.CTRL] = "mod", [SLOT.MODES] = "numbers", [SLOT.BOTTOM] = "bottom" },
  layers = { [SLOT.SHIFT] = "Shift ", [SLOT.CTRL] = "Ctrl " },
  -- Fight keys that aren't on the main bar (Z X C) go on this bar, one macro per key where the form matters.
  overflow = { start = SLOT.BOTTOM, kind = "bottom" },
  -- Racials: combat on V, utility on B; the burst racial casts with X, or on B for a class with BURST = false.
  race = {
    combat = { start = SLOT.BOTTOM, kind = "bottom", key = "V" },
    utility = { start = SLOT.BOTTOM, kind = "bottom", key = "B" },
    burstWith = "X",
    burstAlone = { start = SLOT.BOTTOM, kind = "bottom", key = "B" },
  },
  items = { -- items Lazy places: bar, key, itemID
    { bar = SLOT.CTRL, kind = "mod", key = "G", item = 6948 }, -- Hearthstone (Ctrl+G)
  },
  -- Forms and stances live on the number row (keys 1 2 3), so the game's own stance bar is a duplicate.
  stanceBar = "hide",

  -- /lazy bars empties only what it fills: the keys this character's plan names (in every form), the
  -- racial keys and Ctrl G, so nothing from an older plan stays behind. Every other key is yours: what
  -- you put there stays. On the grid bars below, spots without a key (E S D F, the 6th column) are kept
  -- empty, so the bars stay a picture of the keyboard. Set CLEAR_FIRST to false to empty nothing.
  CLEAR_FIRST = true,
  GRID_BARS = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.SHIFT, SLOT.CTRL, SLOT.BOTTOM, SLOT.MODES },
  -- Your item bars. A spell Lazy put on one of its keys that's also here (or on another key it doesn't
  -- fill) is a duplicate from an older setup and gets taken off.
  ITEM_BARS = { SLOT.ITEMS_SHIFT, SLOT.ITEMS_CTRL },
  BAR_SIZE = 12,

  CLASSES = {}, -- filled by Layouts/V1/Classes/*.lua, keyed by class token (DRUID, WARRIOR, ...)

  binds = {
    -- Each bar: the binding prefix for its buttons, its grid, the key prefix and the frame it sits on.
    bars = {
      { name = "numbers", binding = "MULTIACTIONBAR3BUTTON", kind = "numbers" },          -- bar 4: 1-5
      { name = "fight",   binding = "ACTIONBUTTON",          kind = "fight" },            -- main bar
      { name = "bottom",  binding = "MULTIACTIONBAR6BUTTON", kind = "bottom" },           -- bar 7: Z-B
      { name = "shift",   binding = "MULTIACTIONBAR1BUTTON", kind = "mod", prefix = "SHIFT-", frame = "MultiBarBottomLeft" },
      { name = "ctrl",    binding = "MULTIACTIONBAR2BUTTON", kind = "mod", prefix = "CTRL-", frame = "MultiBarBottomRight" },
      -- Your item rows: Lazy binds these keys but never fills or clears the buttons.
      { name = "items-shift", binding = "MULTIACTIONBAR5BUTTON", kind = "items", prefix = "SHIFT-", frame = "MultiBar5", yours = true },
      { name = "items-ctrl",  binding = "MULTIACTIONBAR4BUTTON", kind = "items", prefix = "CTRL-", frame = "MultiBarLeft", yours = true },
    },
    -- A key whose button is empty in every form on this character gets the game's own action back
    -- (a Tauren has no B racial, so B opens the bags). Your item keys (4 5 and the bars marked yours)
    -- stay bound even while empty, since you drag items on whenever you have them.
    yours = { ["4"] = true, ["5"] = true },
    -- ESDF movement. WASD keys are reused for abilities. Also bound with Shift and Ctrl held, so you
    -- keep moving while holding a layer key (the game's own Ctrl+S would otherwise mute the sound).
    movement = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" },
    -- Anything else: key = binding action.
    -- Party targeting is on Shift+1-5 so it works without an Alt key (Voyager has only 2 thumb keys).
    extra = {
      ["SHIFT-1"] = "TARGETSELF",
      ["SHIFT-2"] = "TARGETPARTYMEMBER1",
      ["SHIFT-3"] = "TARGETPARTYMEMBER2",
      ["SHIFT-4"] = "TARGETPARTYMEMBER3",
      ["SHIFT-5"] = "TARGETPARTYMEMBER4",
      -- Panels the layout took the default key from (B bags, C character).
      -- Spellbook P, talents N, quest log L and map M keep their default keys.
      ["CTRL-B"]  = "OPENALLBAGS",
      ["SHIFT-B"] = "TOGGLECHARACTER0",
      -- Interact key: loot, talk to NPCs, pick up quest objects (SoftTargetInteract in Settings/CVars.lua).
      ["CTRL-A"] = "INTERACTTARGET",
      -- Pet bar (hunter, warlock): attack, follow, stay, pet ability 1 and 2.
      ["CTRL-1"] = "BONUSACTIONBUTTON1",
      ["CTRL-2"] = "BONUSACTIONBUTTON2",
      ["CTRL-3"] = "BONUSACTIONBUTTON3",
      ["CTRL-4"] = "BONUSACTIONBUTTON4",
      ["CTRL-5"] = "BONUSACTIONBUTTON5",
    },
    -- Game actions whose default key Lazy took. Whatever the game had on the old key moves to the new
    -- one: Ctrl + a right-hand letter, for things used out of combat. Read from the game, so it moves
    -- what your account really had there; /lazy lists every key it moved or freed.
    moved = {
      Z = "CTRL-H",           -- sheathe / unsheathe weapon (H: holster)
      X = "CTRL-K",           -- sit / move down (K: kneel)
      G = "CTRL-L",           -- target last hostile (L: last)
      V = "CTRL-N",           -- enemy nameplates (N: nameplates)
      ["SHIFT-V"] = "CTRL-J", -- friendly nameplates
      ["CTRL-V"] = "CTRL-U",  -- all nameplates
      R = "CTRL-Y",           -- chat reply
      ["SHIFT-R"] = "CTRL-I", -- re-whisper
      ["CTRL-S"] = "CTRL-O",  -- toggle sound (O: off); Ctrl+S strafes left now
      ["SHIFT-C"] = "CTRL-P", -- item comparison cycling (P: peek); Shift+C is a combat item key now
    },
    -- Keys v2 binds that v1 doesn't: given back to the game when they still press a bar button.
    released = { ["SHIFT-A"] = true },
    -- Keys to unbind first: the game's defaults that would still fire Lazy's buttons
    -- (6-0 press main bar buttons 6-10; 4 and 5 are on the number row now), Shift + mouse wheel
    -- (pages the main bar away while you hold Shift and zoom), and binds from older Lazy versions.
    clear = { "6", "7", "8", "9", "0", "-", "=",
              "SHIFT-MOUSEWHEELUP", "SHIFT-MOUSEWHEELDOWN",
              "ALT-1", "ALT-2", "ALT-3", "ALT-4", "ALT-5" },
  },

  -- Edit Mode: Erik's layout with the strict keyboard grid, three small keyboards side by side,
  -- Shift | plain | Ctrl (plain in the middle), every button at its key's spot, 2 px apart inside and
  -- between bars. The main bar is the anchor, the others hang off it:
  --   bar 2 (2 rows) / bar 6 bottom row (Shift, left of the main bar)
  --   bar 4 number row  /  main bar (2 rows: top + home)  /  bar 7 bottom row        (plain)
  --   bar 3 (2 rows) / bar 5 bottom row (Ctrl, right of the main bar)
  -- Bar 8 is your click-only item room: 3 rows of 4 right of the Ctrl grid. The stance bar (left of
  -- Shift) is hidden. Not checked in game yet.
  editMode = {
    name = "Lazy", -- the layout's name in Edit Mode, replaced each time /lazy v1 runs
    layout = [[5 0 59 0 0 0 1 1 UIParent 23.5 -897.0 -1 ##$%%/&('%)$+$,# 0 1 0 2 0 MainActionBar -2.0 0.0 -1 ##$%%/&('%(#,# 0 2 0 0 2 MainActionBar 2.0 0.0 -1 ##$%%/&('%(#,# 0 3 0 6 0 MainActionBar 0.0 2.0 -1 ##$$%)&('%(#,# 0 4 0 0 6 MultiBarBottomRight 0.0 -2.0 -1 ##$$%)&('%(#,# 0 5 0 0 6 MultiBarBottomLeft 0.0 -2.0 -1 ##$$%)&('%(#,# 0 6 0 0 6 MainActionBar 0.0 -2.0 -1 ##$$%)&('%(#,# 0 7 0 0 2 MultiBarBottomRight 2.0 0.0 -1 ##$&%/&('%(#,# 0 10 0 8 6 MultiBarBottomLeft -4.0 0.0 -1 ##$$&('% 0 11 1 7 7 UIParent 0.0 -4.0 -1 ##$$&('%,# 0 12 0 6 0 StanceBar 0.0 4.0 -1 ##$$&('% 1 -1 0 4 4 UIParent 0.0 -242.5 -1 ##$#%$ 2 -1 1 2 2 UIParent 0.0 0.0 -1 ##$#%(&( 3 0 0 1 1 UIParent -298.0 -726.0 -1 $#3# 3 1 0 1 1 UIParent 298.0 -726.0 -1 %#3# 3 2 0 8 2 TargetFrame -4.5 -26.0 -1 %#&#3# 3 3 0 0 0 UIParent 1134.9 -405.3 -1 '$(#)#-k.G/#1#3&5#6(7-7$8+9( 3 4 0 0 0 UIParent 886.5 -407.6 -1 ,#-k.G/#0#1#2(3&5%6)7-7$8-9* 3 5 0 2 2 UIParent -822.5 -342.5 -1 &$*$3( 3 6 1 5 5 UIParent 0.0 0.0 -1 -=.+/#4$5#6(7-7$8(9( 3 7 1 4 4 UIParent 0.0 0.0 -1 3# 4 -1 1 7 7 UIParent 0.0 -4.0 -1 # 5 -1 1 7 7 UIParent 0.0 -4.0 -1 # 6 0 1 2 2 UIParent -255.0 -10.0 -1 ##$#%#&.(()( 6 1 1 2 2 UIParent -270.0 -155.0 -1 ##$#%#'+(()(-$ 6 2 1 1 1 UIParent 0.0 -25.0 -1 ##$#%$&.(()(+#,-,$ 7 -1 1 7 7 UIParent 0.0 -4.0 -1 # 8 -1 0 7 7 UIParent -1671.0 34.0 -1 #'$A%$&i 9 -1 1 7 7 UIParent 0.0 -4.0 -1 # 10 -1 1 0 0 UIParent 16.0 -116.0 -1 # 11 -1 1 8 8 UIParent -9.0 85.0 -1 # 12 -1 1 2 2 UIParent -110.0 -275.0 -1 #K$#%# 13 -1 0 8 6 BagsBar -4.0 0.0 -1 ##$#%) 14 -1 0 7 7 UIParent 1760.5 2.0 -1 ##$#%( 15 0 0 4 4 UIParent 0.0 -506.5 -1 &- 15 1 1 7 7 UIParent 0.0 17.0 -1 &- 16 -1 1 5 5 UIParent 0.0 0.0 -1 #( 17 -1 1 1 1 UIParent 0.0 -100.0 -1 ## 18 -1 1 5 5 UIParent 0.0 0.0 -1 #- 19 -1 1 7 7 UIParent 0.0 0.0 -1 ## 20 0 0 7 1 UtilityCooldownViewer -5.0 4.0 -1 ##$/%$&('%(-($)#+$,$-$ 20 1 0 4 4 UIParent 0.0 -167.0 -1 ##$*%$&('%(-($)#+$,$-$ 20 2 0 8 2 PlayerFrame -20.0 -12.0 -1 ##$$%$&('((-($)#+$,$-$ 20 3 1 7 7 UIParent 420.0 430.0 -1 #$$$%#&('((-($)#*#+$,$-$.-.$ 21 -1 1 7 7 UIParent -410.0 380.0 -1 ##%#&#'((()#*-*$+#,&-#.#/(0#1# 22 0 1 8 7 UIParent -457.0 336.0 -1 #$$$%#&('((#)U*$+%,$-#.#/U0% 22 1 1 1 1 UIParent 0.0 -40.0 -1 &('()U*#+% 22 2 1 1 1 UIParent 0.0 -90.0 -1 &('()U*#+% 22 3 1 1 1 UIParent 0.0 -130.0 -1 &('()U*#+% 23 -1 1 0 0 UIParent 0.0 0.0 -1 ##$#%$&7&%'7(%)U+$,$-$.(/U 24 -1 1 1 1 UIParent 0.0 -182.0 -1 # 25 -1 1 5 7 UIParent -28.0 128.0 -1 # 26 0 0 7 7 UIParent -962.0 0.0 -1 #$ 26 1 0 8 2 BagsBar 26.0 2.0 -1 #$ 27 -1 1 4 4 Minimap -68.0 -68.0 -1 #- 28 -1 1 4 4 UIParent 0.0 0.0 -1 #( 29 0 0 8 2 SwingTimerOffHandFrame 0.0 4.0 -1 #($U%#&D&%'2($)$ 29 1 0 7 7 UIParent -1069.0 2.0 -1 #($U%#&D&%'2($)$ 29 2 0 8 2 SwingTimerMainHandFrame 0.0 4.0 -1 #($U%#&D&%'2($)$]],
  },
}
