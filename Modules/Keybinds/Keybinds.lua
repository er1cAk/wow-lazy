-- Modules/Keybinds/Keybinds.lua: applies Layout.lua. Saved account-wide.
local _, ns = ...

ns.RegisterModule({
  name = "binds",
  order = 10,
  description = "keybinds (whole account)",
  apply = function(report)
    local L = ns.Keybinds
    local bound, failed = 0, {}
    local function bind(key, action)
      if SetBinding(key, action) then bound = bound + 1 else failed[#failed + 1] = key end
    end
    for _, key in ipairs(L.clear or {}) do SetBinding(key) end -- no action = unbound
    for key, action in pairs(L.movement) do bind(key, action) end
    for _, bar in ipairs(L.bars) do
      for i, key in ipairs(bar.keys) do bind(key, bar.binding .. i) end
    end
    for key, action in pairs(L.extra) do bind(key, action) end
    SaveBindings(1) -- account-wide
    report:Done(bound .. " keys bound")
    if #failed > 0 then report:Warn("couldn't bind: " .. table.concat(failed, ", ")) end
  end,
})
