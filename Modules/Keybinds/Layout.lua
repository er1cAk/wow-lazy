-- Modules/Keybinds/Layout.lua: the keyboard layout. Same for every class. Edit this.
-- Portable: only keys every keyboard has (1-5, Q-T, A-G, Shift, Ctrl). No Alt.
-- Don't add keys a Voyager or a normal keyboard lacks. See docs/KEYBOARD.md and docs/KEYBINDS.md.
--
-- Strict layout: every button sits at its key's spot, one small keyboard per layer (Lib/KeyOrder.lua),
-- three rows each: number, top, home. The keyboard is for fighting. Every class uses the same key for
-- the same job:
--   1 pull   2 cooldown   3 mobility   4 racial   5 one more fight spell
--   Q opener   W builder   R second attack   T finisher   A interrupt / stealth   G execute / taunt
-- Shift + Q-G = heal, defend, control, cleanse. Ctrl + Q-G = buffs, utility.
-- Yours, never filled by Lazy: Shift 1-5, your fight items (potions, bandage, trinkets).
-- The bottom row (Z X C V B, with or without Shift / Ctrl) is the game's: sit, character, bags...
local _, ns = ...

ns.Keybinds = {
  -- Each bar: the binding prefix for its buttons and { [button] = key }, from the key's spot on screen.
  bars = {
    { name = "numbers", binding = "MULTIACTIONBAR3BUTTON", keys = ns.KeyOrder.Keys("numbers") },        -- bar 4: 1-5
    { name = "fight",   binding = "ACTIONBUTTON",          keys = ns.KeyOrder.Keys("fight") },          -- main bar
    { name = "shift",   binding = "MULTIACTIONBAR1BUTTON", keys = ns.KeyOrder.Keys("shift", "SHIFT-") }, -- bar 2
    { name = "ctrl",    binding = "MULTIACTIONBAR2BUTTON", keys = ns.KeyOrder.Keys("ctrl", "CTRL-") },   -- bar 3
    -- Your fight items, Shift 1-5 (bar 6): Lazy binds these keys but never fills or clears the buttons.
    { name = "items-shift", binding = "MULTIACTIONBAR5BUTTON", keys = ns.KeyOrder.Keys("items", "SHIFT-"), yours = true },
  },

  -- A key whose button is empty in every form on this character gets the game's own action back.
  -- Your item keys (bars marked yours) stay bound even while empty, since you drag items on whenever
  -- you have them.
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

  -- Game actions whose default key Lazy took. Whatever the game had on the old key moves to the new
  -- one: Ctrl + a right-hand letter, for things used out of combat. Read from the game, so it moves
  -- what your account really had there; /lazy lists every key it moved or freed.
  moved = {
    G = "CTRL-L",           -- target last hostile (L: last)
    R = "CTRL-Y",           -- chat reply
    ["SHIFT-R"] = "CTRL-I", -- re-whisper
    ["CTRL-S"] = "CTRL-O",  -- toggle sound (O: off); Ctrl+S strafes left now
  },

  -- Keys older versions bound that are the game's again: the bottom row, with and without Shift / Ctrl.
  -- Each gets the game's own action back, unless you bound something of your own there.
  -- Value: what an older Lazy bound there besides a bar button.
  released = {
    Z = true, X = true, C = true, V = true, B = true,
    ["SHIFT-Z"] = true, ["SHIFT-X"] = true, ["SHIFT-C"] = true, ["SHIFT-V"] = true, ["SHIFT-B"] = "TOGGLECHARACTER0",
    ["CTRL-Z"] = true, ["CTRL-X"] = true, ["CTRL-C"] = true, ["CTRL-V"] = true, ["CTRL-B"] = "OPENALLBAGS",
  },

  -- Where older versions moved a game action off a released key: emptied again once the action is
  -- back on its own key. New key = old key.
  unmoved = {
    ["CTRL-H"] = "Z", ["CTRL-K"] = "X", ["CTRL-N"] = "V", ["CTRL-J"] = "SHIFT-V", ["CTRL-U"] = "CTRL-V",
    ["CTRL-P"] = "SHIFT-C",
  },

  -- Keys to unbind first: the game's defaults that would still fire Lazy's buttons
  -- (6-0 press main bar buttons 6-10; 4 and 5 are on the number row now), Shift + mouse wheel
  -- (pages the main bar away while you hold Shift and zoom), and binds from older Lazy versions.
  clear = { "6", "7", "8", "9", "0", "-", "=",
            "SHIFT-MOUSEWHEELUP", "SHIFT-MOUSEWHEELDOWN",
            "ALT-1", "ALT-2", "ALT-3", "ALT-4", "ALT-5" },
}
