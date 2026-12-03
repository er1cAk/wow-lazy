-- Lib/Reload.lua: after /lazy sets something up, it asks for a reload.
-- While /lazy runs, the game's own bar, settings and Edit Mode code reacts to Lazy's changes inside
-- Lazy's addon code, which taints those frames until the UI reloads. In combat Forever keeps cooldowns
-- secret from tainted code, so a tainted action button throws "Secret values are only allowed during
-- untainted execution" on every ability. Everything Lazy sets is saved by the game; a reload keeps it.
local _, ns = ...

ns.Reload = {}

StaticPopupDialogs["LAZY_RELOAD"] = {
  text = "Lazy is done. Reload the UI to finish?\n\nUntil you reload, your action bars can throw errors in combat.",
  button1 = "Reload",
  button2 = "Later",
  OnAccept = function() ReloadUI() end,
  timeout = 0,
  whileDead = true,
  hideOnEscape = true,
}

function ns.Reload.Ask()
  ns.Log.Print("|cffffd100/reload|r to finish: until then your action bars can throw errors in combat.")
  StaticPopup_Show("LAZY_RELOAD")
end
