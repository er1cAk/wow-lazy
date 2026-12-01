-- Lib/Copy.lua: a popup with a selected text box, so long strings can be copied with Ctrl+C.
local _, ns = ...

ns.Copy = {}

StaticPopupDialogs["LAZYBARS_COPY"] = {
  text = "%s",
  button1 = OKAY,
  hasEditBox = true,
  editBoxWidth = 350,
  maxLetters = 0,
  timeout = 0,
  whileDead = true,
  hideOnEscape = true,
  OnShow = function(self, data)
    local box = self.editBox or self.EditBox
    box:SetText(data or "")
    box:HighlightText()
    box:SetFocus()
  end,
  EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
}

function ns.Copy.Show(title, text)
  StaticPopup_Show("LAZYBARS_COPY", title .. "\n(Ctrl+C to copy)", nil, text)
end
