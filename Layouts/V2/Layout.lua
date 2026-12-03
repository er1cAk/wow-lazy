-- Layouts/V2/Layout.lua: layout v2, the keyboard for fighting. /lazy v2 switches to it.
--
-- Strict keyboard grid, one small keyboard per layer, side by side, Shift | plain | Ctrl, three rows each:
--
--         Shift                plain                Ctrl
--   [1] [2] [3] [4] [5]   [1] [2] [3] [4] [5]    pet bar (hunter, warlock)   number row
--   [Q] [W]  .  [R] [T]   [Q] [W]  .  [R] [T]   [Q] [W]  .  [R] [T]         top row
--   [A]  .   .   .  [G]   [A]  .   .   .  [G]    .   .   .   .  [G]         home row
--
-- The bottom row (Z X C V B, with or without Shift / Ctrl) is the game's: sheathe, sit, character,
-- nameplates, bags. Lazy doesn't bind it. Every class uses the same key for the same job:
--   1 pull   2 cooldown   3 mobility   4 racial   5 one more fight spell
--   Q opener   W builder   R second attack   T finisher   A interrupt / stealth   G execute / taunt
-- Shift + Q-G = heal, defend, control, cleanse. Ctrl + Q-G = buffs, utility.
-- Yours, never filled by Lazy: Shift 1-5, your fight items (potions, bandage, trinkets).
-- Clicks, no keys: forms and stances on the game's stance bar; auras, aspects, armors, pets on
-- Lazy's click bar (bar 7); your Hearthstone and food in the click-only rooms (bars 5 and 8).
local _, ns = ...

local SLOT = {
  MAIN = 1,      -- main bar, plain top + home rows, no form (caster / no stance)
  FORM1 = 73,    -- the main bar in cat form / battle stance / rogue stealth
  FORM2 = 85,    -- ... defensive stance (and druid prowl, only if the client swaps for it)
  FORM3 = 97,    -- ... bear form / berserker stance
  SHIFT = 61,    -- Action Bar 2: Shift top + home rows
  CTRL = 49,     -- Action Bar 3: Ctrl top + home rows
  NUMBERS = 25,  -- Action Bar 4: plain number row
  ITEMS = 145,   -- Action Bar 6: Shift number row, your fight items: YOURS
  CLICKS = 157,  -- Action Bar 7: Lazy's click bar, no keys
}

ns.Layouts.v2 = {
  name = "v2",
  title = "the keyboard for fighting: three rows per layer, forms and modes are clicks",
  SLOT = SLOT,
  -- The game's frame for each bar (Lib/KeyOrder.lua reads its fill direction).
  FRAME = {
    [SLOT.MAIN] = "MainActionBar", [SLOT.SHIFT] = "MultiBarBottomLeft", [SLOT.CTRL] = "MultiBarBottomRight",
    [SLOT.NUMBERS] = "MultiBarRight", [SLOT.ITEMS] = "MultiBar5", [SLOT.CLICKS] = "MultiBar6",
  },
  -- Each bar's keys, rows from top to bottom ("." = no button there).
  grids = {
    numbers = { frame = "MultiBarRight",       rows = { "12345" } },
    fight   = { frame = "MainActionBar",       rows = { "QW.RT", "A...G" } },
    shift   = { frame = "MultiBarBottomLeft",  rows = { "QW.RT", "A...G" } },
    ctrl    = { frame = "MultiBarBottomRight", rows = { "QW.RT", "....G" } },  -- Ctrl+A is the interact key
    items   = { frame = "MultiBar5",           rows = { "12345" } },
  },
  -- Which grid each plan list uses (fight for everything else), and the Shift / Ctrl bars.
  kinds = { [SLOT.SHIFT] = "shift", [SLOT.CTRL] = "ctrl", [SLOT.NUMBERS] = "numbers", [SLOT.ITEMS] = "items" },
  layers = { [SLOT.SHIFT] = "Shift ", [SLOT.CTRL] = "Ctrl " },
  -- Fight keys that aren't on the main bar (1 2 3 5) go on the number row, one macro per key where the
  -- form matters.
  overflow = { start = SLOT.NUMBERS, kind = "numbers" },
  -- Racials: combat on 4, utility a click; the burst racial casts with 2, or on 5 for a class with
  -- BURST = false.
  race = {
    combat = { start = SLOT.NUMBERS, kind = "numbers", key = "4" },
    utility = "clicks",
    burstWith = "2",
    burstAlone = { start = SLOT.NUMBERS, kind = "numbers", key = "5" },
  },
  -- Lazy's click bar, no keys: the class's [S.CLICKS] list, then the utility racial.
  clicks = { start = SLOT.CLICKS },
  -- Forms and stances are clicks on the game's own stance bar.
  stanceBar = "show",

  -- /lazy bars empties only what it fills: the keys this character's plan names (in every form), the
  -- racial keys and the click bar, so nothing from an older plan stays behind. Every other key is
  -- yours: what you put there stays. On the grid bars below, spots without a key (E S D F, the 6th
  -- column) are kept empty, so the bars stay a picture of the keyboard. Set CLEAR_FIRST to false to
  -- empty nothing.
  CLEAR_FIRST = true,
  GRID_BARS = { SLOT.MAIN, SLOT.FORM1, SLOT.FORM2, SLOT.FORM3, SLOT.SHIFT, SLOT.CTRL, SLOT.NUMBERS },
  -- Your item bar. A spell Lazy put on one of its keys that's also here (or on another key it doesn't
  -- fill) is a duplicate from an older setup and gets taken off.
  ITEM_BARS = { SLOT.ITEMS },
  -- An item on a slot Lazy is about to empty (your potion on 4 from v1) moves to the first free
  -- button here: your Shift 1-5, then the click-only rooms (bar 8, bar 5).
  itemRooms = { { start = SLOT.ITEMS, kind = "items" }, { start = 169, size = 12 }, { start = 37, size = 12 } },
  -- What v1 puts on keys v2 doesn't fill, moved off when you switch to v2 (if still there): the
  -- Hearthstone goes to a click-only room.
  retired = {
    { bar = SLOT.CTRL, kind = "ctrl", keys = { "G" }, items = { [6948] = "Hearthstone" } },
  },
  BAR_SIZE = 12,

  CLASSES = {}, -- filled by Layouts/V2/Classes/*.lua, keyed by class token (DRUID, WARRIOR, ...)

  binds = {
    -- Each bar: the binding prefix for its buttons and its grid.
    bars = {
      { name = "numbers", binding = "MULTIACTIONBAR3BUTTON", kind = "numbers" },                -- bar 4: 1-5
      { name = "fight",   binding = "ACTIONBUTTON",          kind = "fight" },                  -- main bar
      { name = "shift",   binding = "MULTIACTIONBAR1BUTTON", kind = "shift", prefix = "SHIFT-" }, -- bar 2
      { name = "ctrl",    binding = "MULTIACTIONBAR2BUTTON", kind = "ctrl", prefix = "CTRL-" },   -- bar 3
      -- Your fight items, Shift 1-5 (bar 6): Lazy binds these keys but never fills or clears the buttons.
      { name = "items-shift", binding = "MULTIACTIONBAR5BUTTON", kind = "items", prefix = "SHIFT-", yours = true },
    },
    -- A key whose button is empty in every form on this character gets the game's own action back.
    -- Your item keys (bars marked yours) stay bound even while empty.
    yours = {},
    -- ESDF movement. WASD keys are reused for abilities. Also bound with Shift and Ctrl held, so you
    -- keep moving while holding a layer key (the game's own Ctrl+S would otherwise mute the sound).
    movement = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" },
    -- Anything else: key = binding action. Party members: the game's F1-F5, mouseover and frame clicks.
    extra = {
      -- Interact key: loot, talk to NPCs, pick up quest objects (SoftTargetInteract in Settings/CVars.lua).
      ["CTRL-A"] = "INTERACTTARGET",
      -- Pet bar (hunter, warlock): attack, follow, stay, pet ability 1 and 2.
      ["CTRL-1"] = "BONUSACTIONBUTTON1",
      ["CTRL-2"] = "BONUSACTIONBUTTON2",
      ["CTRL-3"] = "BONUSACTIONBUTTON3",
      ["CTRL-4"] = "BONUSACTIONBUTTON4",
      ["CTRL-5"] = "BONUSACTIONBUTTON5",
    },
    -- Game actions whose default key Lazy took: what the game had on the old key moves to the new one,
    -- Ctrl + a right-hand letter. /lazy lists every key it moved or freed.
    moved = {
      G = "CTRL-L",           -- target last hostile (L: last)
      R = "CTRL-Y",           -- chat reply
      ["SHIFT-R"] = "CTRL-I", -- re-whisper
      ["CTRL-S"] = "CTRL-O",  -- toggle sound (O: off); Ctrl+S strafes left now
    },
    -- Keys v1 binds that are the game's in v2: the bottom row, with and without Shift / Ctrl. Each gets
    -- the game's own action back, unless you bound something of your own there.
    -- Value: what v1 bound there besides a bar button.
    released = {
      Z = true, X = true, C = true, V = true, B = true,
      ["SHIFT-Z"] = true, ["SHIFT-X"] = true, ["SHIFT-C"] = true, ["SHIFT-V"] = true, ["SHIFT-B"] = "TOGGLECHARACTER0",
      ["CTRL-Z"] = true, ["CTRL-X"] = true, ["CTRL-C"] = true, ["CTRL-V"] = true, ["CTRL-B"] = "OPENALLBAGS",
    },
    -- Where v1 moved a game action off a released key: emptied again once the action is back on its
    -- own key. New key = old key.
    unmoved = {
      ["CTRL-H"] = "Z", ["CTRL-K"] = "X", ["CTRL-N"] = "V", ["CTRL-J"] = "SHIFT-V", ["CTRL-U"] = "CTRL-V",
      ["CTRL-P"] = "SHIFT-C",
    },
    -- Keys to unbind first: the game's defaults that would still fire Lazy's buttons (6-0 press main
    -- bar buttons 6-10), Shift + mouse wheel (pages the main bar away while you hold Shift and zoom),
    -- and binds from older Lazy versions.
    clear = { "6", "7", "8", "9", "0", "-", "=",
              "SHIFT-MOUSEWHEELUP", "SHIFT-MOUSEWHEELDOWN",
              "ALT-1", "ALT-2", "ALT-3", "ALT-4", "ALT-5" },
  },

  -- Edit Mode: three small keyboards side by side, Shift | plain | Ctrl (plain in the middle), three
  -- rows each (number, top, home), every button at its key's spot, 2 px apart inside and between bars.
  -- The main bar is the anchor, the others hang off it:
  --   bar 6 Shift 1-5 (your fight items) / bar 2 (2 rows: Shift top + home)          (left)
  --   stance bar / bar 4 number row / main bar (2 rows: top + home)                    (middle)
  --   pet bar (Ctrl 1-5) / bar 3 (2 rows: Ctrl top + home)                            (right)
  -- Below the grids, no keys: bar 7 Lazy's click bar under the main bar, bar 5 your click-only room
  -- under Ctrl. Bar 8 is your click-only room too: 3 rows of 4 right of the Ctrl grid. Not checked in
  -- game yet.
  editMode = {
    name = "Lazy v2", -- the layout's name in Edit Mode, replaced each time /lazy v2 runs
    layout = [[5 0 59 0 0 0 1 1 UIParent 23.5 -897.0 -1 ##$%%/&('%)$+$,# 0 1 0 2 0 MainActionBar -2.0 0.0 -1 ##$%%/&('%(#,# 0 2 0 0 2 MainActionBar 2.0 0.0 -1 ##$%%/&('%(#,# 0 3 0 6 0 MainActionBar 0.0 2.0 -1 ##$$%)&('%(#,# 0 4 0 0 6 MultiBarBottomRight 0.0 -2.0 -1 ##$$%)&('%(#,# 0 5 0 6 0 MultiBarBottomLeft 0.0 2.0 -1 ##$$%)&('%(#,# 0 6 0 0 6 MainActionBar 0.0 -2.0 -1 ##$$%)&('%(#,# 0 7 0 0 2 MultiBarBottomRight 2.0 0.0 -1 ##$&%/&('%(#,# 0 10 0 6 0 MultiBarRight 0.0 2.0 -1 ##$$&('% 0 11 0 6 0 MultiBarBottomRight 0.0 2.0 -1 ##$$&('%,# 0 12 0 6 0 StanceBar 0.0 4.0 -1 ##$$&('% 1 -1 0 4 4 UIParent 0.0 -242.5 -1 ##$#%$ 2 -1 1 2 2 UIParent 0.0 0.0 -1 ##$#%(&( 3 0 0 1 1 UIParent -298.0 -726.0 -1 $#3# 3 1 0 1 1 UIParent 298.0 -726.0 -1 %#3# 3 2 0 8 2 TargetFrame -4.5 -26.0 -1 %#&#3# 3 3 0 0 0 UIParent 1134.9 -405.3 -1 '$(#)#-k.G/#1#3&5#6(7-7$8+9( 3 4 0 0 0 UIParent 886.5 -407.6 -1 ,#-k.G/#0#1#2(3&5%6)7-7$8-9* 3 5 0 2 2 UIParent -822.5 -342.5 -1 &$*$3( 3 6 1 5 5 UIParent 0.0 0.0 -1 -=.+/#4$5#6(7-7$8(9( 3 7 1 4 4 UIParent 0.0 0.0 -1 3# 4 -1 1 7 7 UIParent 0.0 -4.0 -1 # 5 -1 1 7 7 UIParent 0.0 -4.0 -1 # 6 0 1 2 2 UIParent -255.0 -10.0 -1 ##$#%#&.(()( 6 1 1 2 2 UIParent -270.0 -155.0 -1 ##$#%#'+(()(-$ 6 2 1 1 1 UIParent 0.0 -25.0 -1 ##$#%$&.(()(+#,-,$ 7 -1 1 7 7 UIParent 0.0 -4.0 -1 # 8 -1 0 7 7 UIParent -1671.0 34.0 -1 #'$A%$&i 9 -1 1 7 7 UIParent 0.0 -4.0 -1 # 10 -1 1 0 0 UIParent 16.0 -116.0 -1 # 11 -1 1 8 8 UIParent -9.0 85.0 -1 # 12 -1 1 2 2 UIParent -110.0 -275.0 -1 #K$#%# 13 -1 0 8 6 BagsBar -4.0 0.0 -1 ##$#%) 14 -1 0 7 7 UIParent 1760.5 2.0 -1 ##$#%( 15 0 0 4 4 UIParent 0.0 -506.5 -1 &- 15 1 1 7 7 UIParent 0.0 17.0 -1 &- 16 -1 1 5 5 UIParent 0.0 0.0 -1 #( 17 -1 1 1 1 UIParent 0.0 -100.0 -1 ## 18 -1 1 5 5 UIParent 0.0 0.0 -1 #- 19 -1 1 7 7 UIParent 0.0 0.0 -1 ## 20 0 0 7 1 UtilityCooldownViewer -5.0 4.0 -1 ##$/%$&('%(-($)#+$,$-$ 20 1 0 4 4 UIParent 0.0 -167.0 -1 ##$*%$&('%(-($)#+$,$-$ 20 2 0 8 2 PlayerFrame -20.0 -12.0 -1 ##$$%$&('((-($)#+$,$-$ 20 3 1 7 7 UIParent 420.0 430.0 -1 #$$$%#&('((-($)#*#+$,$-$.-.$ 21 -1 1 7 7 UIParent -410.0 380.0 -1 ##%#&#'((()#*-*$+#,&-#.#/(0#1# 22 0 1 8 7 UIParent -457.0 336.0 -1 #$$$%#&('((#)U*$+%,$-#.#/U0% 22 1 1 1 1 UIParent 0.0 -40.0 -1 &('()U*#+% 22 2 1 1 1 UIParent 0.0 -90.0 -1 &('()U*#+% 22 3 1 1 1 UIParent 0.0 -130.0 -1 &('()U*#+% 23 -1 1 0 0 UIParent 0.0 0.0 -1 ##$#%$&7&%'7(%)U+$,$-$.(/U 24 -1 1 1 1 UIParent 0.0 -182.0 -1 # 25 -1 1 5 7 UIParent -28.0 128.0 -1 # 26 0 0 7 7 UIParent -962.0 0.0 -1 #$ 26 1 0 8 2 BagsBar 26.0 2.0 -1 #$ 27 -1 1 4 4 Minimap -68.0 -68.0 -1 #- 28 -1 1 4 4 UIParent 0.0 0.0 -1 #( 29 0 0 8 2 SwingTimerOffHandFrame 0.0 4.0 -1 #($U%#&D&%'2($)$ 29 1 0 7 7 UIParent -1069.0 2.0 -1 #($U%#&D&%'2($)$ 29 2 0 8 2 SwingTimerMainHandFrame 0.0 4.0 -1 #($U%#&D&%'2($)$]],
  },
}
