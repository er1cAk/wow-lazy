-- Modules/Keybinds.lua: binds keys from Config/Keys.lua to action bar slots. Saved account-wide.
local _, ns = ...

ns.RegisterModule({
  name = "binds",
  order = 10,
  description = "keybinds (whole account)",
  run = function()
    local K = ns.KEYS
    for key, action in pairs(K.movement) do SetBinding(key, action) end
    for i, key in ipairs(K.main) do SetBinding(key, "ACTIONBUTTON" .. i) end
    for i, key in ipairs(K.bar2) do SetBinding(key, "MULTIACTIONBAR1BUTTON" .. i) end
    for key, action in pairs(K.extra) do SetBinding(key, action) end
    SaveBindings(1) -- account-wide
  end,
})
