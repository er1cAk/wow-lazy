-- Modules/RaidFrames/Options.lua: Blizzard party/raid frame options. Edit this.
-- Goal: native frames instead of VuhDo/HealBot. Unknown CVars are skipped and listed in chat.
local _, ns = ...

ns.RaidFrames = {
  cvars = {
    -- Party frames as raid-style frames is an Edit Mode setting in Forever (no CVar), so it's in the layout.
    raidFramesDisplayClassColor = "1",           -- class-coloured health bars
    raidFramesDisplayPowerBars = "1",            -- mana/energy bars, to see healers' mana
    raidFramesDisplayAggroHighlight = "1",       -- red border on whoever has aggro
    raidFramesDisplayDebuffs = "1",              -- show debuffs
    raidFramesDisplayOnlyDispellableDebuffs = "1", -- only ones you can remove
    raidOptionDisplayPets = "0",                 -- no pet frames
    raidOptionDisplayMainTankAndAssist = "1",    -- tank frames
  },

  -- Click casting: one file per class in ClickCasting/<Class>.lua, keyed by class token.
  clickCasting = {},
}
