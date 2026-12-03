-- Modules/EditMode/EditMode.lua: applies the Edit Mode layout of the layout in use (ns.Layout.editMode,
-- in Layouts/<V>/Layout.lua), and exports the current one.
-- Uses the modern C_EditMode API. If the client has no Edit Mode, the module does nothing.
local _, ns = ...

local function available()
  return C_EditMode and C_EditMode.GetLayouts and C_EditMode.ConvertStringToLayoutInfo
end

-- Preset layouts (Modern, Classic) come before custom ones in the active-layout index.
local function numPresets()
  if EditModePresetLayoutManager and EditModePresetLayoutManager.GetCopyOfPresetLayouts then
    return #EditModePresetLayoutManager:GetCopyOfPresetLayouts()
  end
  return 2
end

ns.RegisterModule({
  name = "editmode",
  order = 30,
  description = "Edit Mode layout (bar and frame positions)",

  apply = function(report)
    local EM = ns.Layout.editMode
    if not available() then report:Skip("Edit Mode isn't available in this client") return end
    if not EM.layout or EM.layout == "" then
      report:Skip("no layout saved yet; arrange your UI, then /lazy export editmode")
      return
    end

    local info = C_EditMode.ConvertStringToLayoutInfo(strtrim(EM.layout))
    if not info then report:Fail("the saved Edit Mode string couldn't be read") return end
    info.layoutName = EM.name
    info.layoutType = Enum.EditModeLayoutType.Account

    local data = C_EditMode.GetLayouts()
    local index
    for i, l in ipairs(data.layouts) do
      if l.layoutName == EM.name then index = i break end
    end
    if index then data.layouts[index] = info else
      data.layouts[#data.layouts + 1] = info
      index = #data.layouts
    end

    C_EditMode.SaveLayouts(data)
    C_EditMode.SetActiveLayout(index + numPresets())
    report:Done("layout '" .. EM.name .. "' active")
  end,

  export = function(report)
    if not available() then report:Skip("Edit Mode isn't available in this client") return end
    local data = C_EditMode.GetLayouts()
    local custom = data.activeLayout - numPresets()
    local layout = data.layouts[custom]
    if not layout then
      report:Warn("your active layout is a preset; copy it to a custom layout in Edit Mode first")
      return
    end
    ns.Copy.Show("Edit Mode layout: paste into editMode.layout in Layouts/" .. ns.Layout.name:upper() .. "/Layout.lua",
      C_EditMode.ConvertLayoutInfoToString(layout))
  end,
})
