-- Modules/Keybinds/Keybinds.lua: applies the keybinds of the layout in use (ns.Layout.binds, in
-- Layouts/<V>/Layout.lua) for this character.
-- Runs after the bars are filled. A key whose button is empty in every form gets the game's own action
-- back, so Lazy only takes the keys it uses on this character; if you
-- bound something of your own to such a key, it stays. That makes keybinds per character: they're
-- saved as this character's set ("Character Specific Keybindings").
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

-- Action bar buttons and bar paging: Lazy's business. Their old keys aren't worth listing, and an empty
-- key never gets one back (the game's 5 presses main bar button 5, which is your G spell now).
local BAR_ACTIONS = { "^ACTIONBUTTON", "^MULTIACTIONBAR", "^BONUSACTIONBUTTON", "^SHAPESHIFTBUTTON",
                      "^ACTIONPAGE", "^NEXTACTIONPAGE", "^PREVIOUSACTIONPAGE", "^EXTRAACTIONBUTTON" }
local function isBarButton(action)
  for _, pattern in ipairs(BAR_ACTIONS) do
    if action:find(pattern) then return true end
  end
  return false
end

-- Movement: E S D F move you. An empty A or Q doesn't get the game's turn/strafe back.
local MOVEMENT = { MOVEFORWARD = true, MOVEBACKWARD = true, STRAFELEFT = true, STRAFERIGHT = true,
                   TURNLEFT = true, TURNRIGHT = true, JUMP = true, TOGGLEAUTORUN = true, MOVEANDSTEER = true,
                   PITCHUP = true, PITCHDOWN = true, TOGGLERUN = true }

-- The game's default action on each key: load the default set for a moment, read, load yours back.
-- Nothing is lost: what's loaded back is what's saved, and nothing has changed the bindings yet.
local function gameDefaults(keys)
  local out = {}
  if #keys == 0 or not (LoadBindings and GetCurrentBindingSet and Enum and Enum.BindingSet) then return out end
  local set = GetCurrentBindingSet()
  LoadBindings(Enum.BindingSet.Default)
  for _, key in ipairs(keys) do out[key] = GetBindingAction(key) end
  LoadBindings(set)
  return out
end

ns.RegisterModule({
  name = "binds",
  order = 25, -- after the bars: an empty button decides what its key does
  description = "keybinds (this character)",
  apply = function(report)
    local layout = ns.Layout
    local L = {}
    for k, v in pairs(layout.binds) do L[k] = v end
    -- Each bar's { [button] = key }, from its grid: the key's spot on screen.
    L.bars = {}
    for i, bar in ipairs(layout.binds.bars) do
      L.bars[i] = { binding = bar.binding, yours = bar.yours,
                    keys = ns.KeyOrder.Keys(layout.grids[bar.kind], bar.prefix, bar.frame) }
    end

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

    -- Keys with nothing on them in any form on this character (your item keys never count as empty).
    local empty, emptyKeys = {}, {}
    for _, bar in ipairs(L.bars) do
      if not bar.yours then
        for i, key in pairs(bar.keys) do
          if not (L.yours or {})[key] and not ns.ActionSlot.BindingHasAction(bar.binding .. i) then
            empty[key] = true
            emptyKeys[#emptyKeys + 1] = key
          end
        end
      end
    end
    -- Keys older versions bound that are the game's again (Layout.released, Layout.unmoved).
    local lookup = {}
    for _, key in ipairs(emptyKeys) do lookup[#lookup + 1] = key end
    for key in pairs(L.released or {}) do lookup[#lookup + 1] = key end
    for newKey in pairs(L.unmoved or {}) do lookup[#lookup + 1] = newKey end
    local defaults = gameDefaults(lookup)

    -- What the game has on the keys Lazy will change, before changing them.
    local before = {}
    local function look(key)
      local action = GetBindingAction(key)
      if action and action ~= "" and not ours[action] and not isBarButton(action) then before[key] = action end
    end
    for key in pairs(plan) do look(key) end
    for _, key in ipairs(L.clear or {}) do look(key) end
    for _, newKey in pairs(L.moved or {}) do look(newKey) end

    local bound, failed, lines, given, unbound, kept = 0, {}, {}, {}, {}, {}
    local function bind(key, action)
      if SetBinding(key, action) then bound = bound + 1 else failed[#failed + 1] = key end
    end
    -- The clear keys lose only what would press a bar button (the game's 6-0, Shift+wheel paging,
    -- an older Lazy's Alt+1-5); something you bound there yourself stays.
    for _, key in ipairs(L.clear or {}) do
      if isBarButton(GetBindingAction(key) or "") then SetBinding(key) end -- no action = unbound
    end
    for key, action in pairs(plan) do
      local own, default = before[key], defaults[key]
      if empty[key] and own and own ~= default then
        kept[#kept + 1] = keyText(key) .. " " .. actionText(own) -- your own bind on a key Lazy doesn't use
      elseif empty[key] then
        if default and default ~= "" and not isBarButton(default) and not MOVEMENT[default] then
          bind(key, default)
          given[#given + 1] = keyText(key) .. " " .. actionText(default)
        else
          SetBinding(key)
          unbound[#unbound + 1] = keyText(key)
        end
      else
        bind(key, action)
      end
    end

    -- Displaced game actions: move them to their new key, or say they're free now.
    local movedTo = {}
    for oldKey, newKey in pairs(L.moved or {}) do
      local action = before[oldKey]
      if action and GetBindingAction(oldKey) ~= action then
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

    -- Keys Lazy no longer uses get the game's own action back, if they still press what an older Lazy
    -- put there (a bar button or its own extra). Something you bound there yourself stays.
    local back = {}
    for key, old in pairs(L.released or {}) do
      local now, default = GetBindingAction(key) or "", defaults[key] or ""
      if now ~= default and (now == "" or isBarButton(now) or now == old) then
        if default ~= "" then bind(key, default) else SetBinding(key) end
        back[#back + 1] = keyText(key) .. (default ~= "" and (" " .. actionText(default)) or "")
      end
    end
    -- The key an older Lazy moved such an action to is emptied once the action is home again.
    for newKey, oldKey in pairs(L.unmoved or {}) do
      local now, moved = GetBindingAction(newKey) or "", defaults[oldKey] or ""
      if now ~= "" and now == moved and now ~= (defaults[newKey] or "") and GetBindingAction(oldKey) == moved then
        if (defaults[newKey] or "") ~= "" then bind(newKey, defaults[newKey]) else SetBinding(newKey) end
        back[#back + 1] = keyText(newKey) .. " freed"
      end
    end
    table.sort(lines)
    table.sort(given)
    table.sort(unbound)
    table.sort(kept)
    table.sort(back)
    if #kept > 0 then lines[#lines + 1] = "nothing on them here, your own bind kept: " .. table.concat(kept, ", ") end
    if #given > 0 then lines[#lines + 1] = "nothing on them here, game's own key again: " .. table.concat(given, ", ") end
    if #unbound > 0 then lines[#lines + 1] = "nothing on them here, unbound: " .. table.concat(unbound, ", ") end
    if #back > 0 then lines[#lines + 1] = "the game's again: " .. table.concat(back, ", ") end

    SaveBindings(Enum and Enum.BindingSet and Enum.BindingSet.Character or 2) -- this character's set
    report:Done(bound .. " keys bound" .. (#lines > 0 and "; changes:" or ""), lines)
    if #failed > 0 then report:Warn("couldn't bind: " .. table.concat(failed, ", ")) end
  end,
})
