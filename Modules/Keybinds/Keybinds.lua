-- Modules/Keybinds/Keybinds.lua: applies Layout.lua. Saved account-wide.
local _, ns = ...

ns.RegisterModule({
  name = "binds",
  order = 10,
  description = "keybinds (whole account)",
  apply = function()
    local L = ns.Keybinds
    for key, action in pairs(L.movement) do SetBinding(key, action) end
    for i, key in ipairs(L.main) do SetBinding(key, "ACTIONBUTTON" .. i) end
    for i, key in ipairs(L.bar2) do SetBinding(key, "MULTIACTIONBAR1BUTTON" .. i) end
    for key, action in pairs(L.extra) do SetBinding(key, action) end
    SaveBindings(1) -- account-wide
  end,
})
