-- Modules/EditMode/Layout.lua: your saved Edit Mode layout (bar and frame positions). Edit this.
--
-- How to fill it:
--   1. Arrange your UI in Edit Mode (Esc -> Edit Mode) and save it as a custom layout.
--   2. Type /lazy export editmode, copy the string from the popup.
--   3. Paste it between the [[ ]] below, commit, release. Every computer gets it.
local _, ns = ...

ns.EditMode = {
  -- Name the layout gets in Edit Mode on every character. Replaced each time /lazy runs.
  name = "LazyBars",

  -- Paste the export string here. Leave nil until you have one.
  layout = nil,
  -- layout = [[ paste here ]],
}
