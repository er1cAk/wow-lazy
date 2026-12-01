-- Modules/Keybinds/Layout.lua: the keyboard layout. Same for every class. Edit this.
-- Portable: only keys every keyboard has (1-5, Q-T, A-G, Z-B, Shift, Ctrl). No Alt.
-- Don't add keys a Voyager or a normal keyboard lacks. See docs/KEYBOARD.md and docs/KEYBINDS.md.
--
-- One bar per keyboard layer. Every class uses the same key for the same job:
--   W builder   R second attack   Q opener   T finisher   G execute / taunt
--   X cooldown  C mobility        A interrupt / stealth    Z pull
-- Shift + the same keys = heal, defend, control. Ctrl + the same keys = buffs, utility.
local _, ns = ...

ns.Keybinds = {
  -- Each bar: the binding prefix for its buttons and the keys for buttons 1, 2, 3...
  -- Button order follows the keyboard (Lib/KeyOrder.lua): Fight Q W R T A G Z X C.
  bars = {
    { name = "fight", binding = "ACTIONBUTTON",          keys = ns.KeyOrder.Keys("fight") },
    { name = "shift", binding = "MULTIACTIONBAR1BUTTON", keys = ns.KeyOrder.Keys("mod", "SHIFT-") },
    { name = "ctrl",  binding = "MULTIACTIONBAR2BUTTON", keys = ns.KeyOrder.Keys("mod", "CTRL-") },
    { name = "modes", binding = "MULTIACTIONBAR3BUTTON", keys = ns.KeyOrder.Keys("modes") },
  },

  -- ESDF movement. WASD keys are reused for abilities.
  movement = { E = "MOVEFORWARD", D = "MOVEBACKWARD", S = "STRAFELEFT", F = "STRAFERIGHT" },

  -- Anything else: key = binding action.
  -- Party targeting is on Shift+1-5 so it works without an Alt key (Voyager has only 2 thumb keys).
  extra = {
    ["SHIFT-1"] = "TARGETSELF",
    ["SHIFT-2"] = "TARGETPARTYMEMBER1",
    ["SHIFT-3"] = "TARGETPARTYMEMBER2",
    ["SHIFT-4"] = "TARGETPARTYMEMBER3",
    ["SHIFT-5"] = "TARGETPARTYMEMBER4",
  },

  -- Keys to unbind first: the game's defaults that would still fire Lazy's buttons
  -- (4-0 press main bar buttons 4-10, so Rip also answered to 4), and binds from older Lazy versions.
  clear = { "4", "5", "6", "7", "8", "9", "0", "-", "=",
            "ALT-1", "ALT-2", "ALT-3", "ALT-4", "ALT-5" },
}
