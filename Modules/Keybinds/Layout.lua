-- Modules/Keybinds/Layout.lua: the keyboard layout. Same for every class. Edit this.
-- Portable: only keys every keyboard has (1-5, Q-T, A-G, Z-B, Shift, Ctrl). No Alt.
-- Don't add keys a Voyager or a normal keyboard lacks. See docs/KEYBOARD.md and docs/KEYBINDS.md.
--
-- Strict layout: every button sits at its key's spot, one small keyboard per layer (Lib/KeyOrder.lua).
-- Every class uses the same key for the same job:
--   W builder   R second attack   Q opener   T finisher   G execute / taunt
--   X cooldown  C mobility        A interrupt / stealth    Z pull
-- Shift + the same keys = heal, defend, control. Ctrl + the same keys = buffs, utility.
-- Yours, never filled by Lazy: 4 5 potions, Shift Z X C V combat items, Ctrl Z X C V everyday items.
local _, ns = ...

ns.Keybinds = {
  -- Each bar: the binding prefix for its buttons and { [button] = key }, from the key's spot on screen.
  bars = {
    { name = "numbers", binding = "MULTIACTIONBAR3BUTTON", keys = ns.KeyOrder.Keys("numbers") },               -- bar 4: 1-5
    { name = "fight",   binding = "ACTIONBUTTON",          keys = ns.KeyOrder.Keys("fight") },                 -- main bar
    { name = "bottom",  binding = "MULTIACTIONBAR6BUTTON", keys = ns.KeyOrder.Keys("bottom") },                -- bar 7: Z-B
    { name = "shift",   binding = "MULTIACTIONBAR1BUTTON", keys = ns.KeyOrder.Keys("mod", "SHIFT-", "MultiBarBottomLeft") },
    { name = "ctrl",    binding = "MULTIACTIONBAR2BUTTON", keys = ns.KeyOrder.Keys("mod", "CTRL-", "MultiBarBottomRight") },
    -- Your item rows: Lazy binds these keys but never fills or clears the buttons.
    { name = "items-shift", binding = "MULTIACTIONBAR5BUTTON", keys = ns.KeyOrder.Keys("items", "SHIFT-", "MultiBar5"), yours = true },
    { name = "items-ctrl",  binding = "MULTIACTIONBAR4BUTTON", keys = ns.KeyOrder.Keys("items", "CTRL-", "MultiBarLeft"), yours = true },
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

  -- Keys to unbind first: the game's defaults that would still fire Lazy's buttons
  -- (6-0 press main bar buttons 6-10; 4 and 5 are on the number row now), Shift + mouse wheel
  -- (pages the main bar away while you hold Shift and zoom), and binds from older Lazy versions.
  clear = { "6", "7", "8", "9", "0", "-", "=",
            "SHIFT-MOUSEWHEELUP", "SHIFT-MOUSEWHEELDOWN",
            "ALT-1", "ALT-2", "ALT-3", "ALT-4", "ALT-5" },
}
