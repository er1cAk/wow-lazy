-- Modules/Keybinds/Keybinds.lua: applies Layout.lua. Saved account-wide.
-- Before changing anything it reads what the game had on each key, so actions Lazy displaces are
-- moved to their new key (Layout.moved) or listed as freed, never lost silently.
local _, ns = ...

local MODIFIERS = { "", "SHIFT-", "CTRL-" }

-- Readable "Ctrl+H" for "CTRL-H".
local function keyText(key)
  return (key:gsub("CTRL%-", "Ctrl+"):gsub("SHIFT%-", "Shift+"):gsub("ALT%-", "Alt+"))
end

-- The game's own name for a binding action ("Sit/Move Down"), or the action itself.
local function actionText(action)
  local ok, text = pcall(GetBindingText, action, "BINDING_NAME_")
  return (ok and text and text ~= "" and text ~= action) and text or action
end

-- Action bar buttons are Lazy's business; their old keys aren't worth listing.
local function isBarButton(action)
  return action:find("^ACTIONBUTTON") or action:find("^MULTIACTIONBAR") or action:find("^BONUSACTIONBUTTON")
end

ns.RegisterModule({
  name = "binds",
  order = 10,
  description = "keybinds (whole account)",
  apply = function(report)
    local L = ns.Keybinds

    -- Everything Lazy is about to bind: key -> action.
    local plan = {}
    for key, action in pairs(L.movement) do
      for _, mod in ipairs(MODIFIERS) do plan[mod .. key] = action end
    end
    for _, bar in ipairs(L.bars) do
      for i, key in pairs(bar.keys) do plan[key] = bar.binding .. i end
    end
    for key, action in pairs(L.extra) do plan[key] = action end
    local ours = {}
    for _, action in pairs(plan) do ours[action] = true end

    -- What the game has on the keys Lazy will change, before changing them.
    local before = {}
    local function look(key)
      local action = GetBindingAction(key)
      if action and action ~= "" and not ours[action] and not isBarButton(action) then before[key] = action end
    end
    for key in pairs(plan) do look(key) end
    for _, key in ipairs(L.clear or {}) do look(key) end
    for _, newKey in pairs(L.moved or {}) do look(newKey) end

    local bound, failed, lines = 0, {}, {}
    local function bind(key, action)
      if SetBinding(key, action) then bound = bound + 1 else failed[#failed + 1] = key end
    end
    for _, key in ipairs(L.clear or {}) do SetBinding(key) end -- no action = unbound
    for key, action in pairs(plan) do bind(key, action) end

    -- Displaced game actions: move them to their new key, or say they're free now.
    local movedTo = {}
    for oldKey, newKey in pairs(L.moved or {}) do
      local action = before[oldKey]
      if action and plan[oldKey] ~= action then
        if SetBinding(newKey, action) then
          movedTo[action] = newKey
          lines[#lines + 1] = string.format("%s %s -> %s", keyText(oldKey), actionText(action), keyText(newKey))
        else
          failed[#failed + 1] = newKey
        end
      end
    end
    for key, action in pairs(before) do
      if not movedTo[action] and GetBindingAction(key) ~= action then
        lines[#lines + 1] = string.format("%s %s -> unbound", keyText(key), actionText(action))
      end
    end
    table.sort(lines)

    SaveBindings(1) -- account-wide
    report:Done(bound .. " keys bound" .. (#lines > 0 and ("; game keys changed:") or ""), lines)
    if #failed > 0 then report:Warn("couldn't bind: " .. table.concat(failed, ", ")) end
  end,
})
