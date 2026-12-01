-- Modules/Keybinds/Keybinds.lua: applies Layout.lua. Saved account-wide.
local _, ns = ...

ns.RegisterModule({
  name = "binds",
  order = 10,
  description = "keybinds (whole account)",
  apply = function()
    local L = ns.Keybinds
    for _, key in ipairs(L.clear or {}) do SetBinding(key) end -- no action = unbound
    for key, action in pairs(L.movement) do SetBinding(key, action) end
    for _, bar in ipairs(L.bars) do
      for i, key in ipairs(bar.keys) do SetBinding(key, bar.binding .. i) end
    end
    for key, action in pairs(L.extra) do SetBinding(key, action) end
    SaveBindings(1) -- account-wide
  end,
})
