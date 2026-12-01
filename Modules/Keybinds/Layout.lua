-- Modules/Keybinds/Layout.lua: the keyboard layout. Same for every class. Edit this.
-- Portable: only keys every keyboard has (1-5, Q-T, A-G, Z-B, Shift, Ctrl). No Alt.
-- Don't add keys a Voyager or a normal keyboard lacks. See docs/KEYBOARD.md and docs/KEYBINDS.md.
--
-- One bar per keyboard layer. Every class uses the same key for the same job:
--   W builder   R second attack   Q opener   T finisher   G execute / taunt
--   X cooldown  C mobility        A interrupt / stealth    Z pull
-- Shift + the same keys = heal, defend, control. Ctrl + the same keys = buffs, utility.
-- Item bars (yours): left 4 5 potions + Shift Z X C V combat items, right Ctrl Z X C V everyday items.
local _, ns = ...

ns.Keybinds = {
  -- Each bar: the binding prefix for its buttons and { [button] = key }.
  -- Button order follows the keyboard (Lib/KeyOrder.lua): Fight Q W R T A G Z X C.
  bars = {
    { name = "fight", binding = "ACTIONBUTTON",          keys = ns.KeyOrder.Keys("fight") },
    { name = "shift", binding = "MULTIACTIONBAR1BUTTON", keys = ns.KeyOrder.Keys("mod", "SHIFT-") },
    { name = "ctrl",  binding = "MULTIACTIONBAR2BUTTON", keys = ns.KeyOrder.Keys("mod", "CTRL-") },
    { name = "modes", binding = "MULTIACTIONBAR3BUTTON", keys = ns.KeyOrder.Keys("modes") },
    -- Your item bars: Lazy binds these keys but never fills or clears the buttons. Drag your own
    -- items on; they change as you level. Left of the Fight bar: combat items (Action Bar 6).
    -- Right of it: everyday items (Action Bar 5). Keys sit by keyboard row, see Lib/KeyOrder.lua.
    { name = "items-left",  binding = "MULTIACTIONBAR5BUTTON", keys = ns.KeyOrder.ItemKeys("left") },
    { name = "items-right", binding = "MULTIACTIONBAR4BUTTON", keys = ns.KeyOrder.ItemKeys("right") },
  },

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

  -- Keys to unbind first: the game's defaults that would still fire Lazy's buttons
  -- (6-0 press main bar buttons 6-10; 4 and 5 belong to the item bars), Shift + mouse wheel
  -- (pages the main bar away while you hold Shift and zoom), and binds from older Lazy versions.
  clear = { "6", "7", "8", "9", "0", "-", "=",
            "SHIFT-MOUSEWHEELUP", "SHIFT-MOUSEWHEELDOWN",
            "ALT-1", "ALT-2", "ALT-3", "ALT-4", "ALT-5" },
}
