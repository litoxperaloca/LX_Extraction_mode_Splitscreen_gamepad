--[[
    LX_Extraction_mode_Splitscreen_gamepad - opciones
    (Menu principal -> Opciones -> MODS -> "LX Extraction Mode Split-Screen").
    Las correcciones no se configuran: estan siempre. Aca solo va lo que es gusto.
]]

if not PZAPI or not PZAPI.ModOptions then return end
require "LXEM_Core"

local opts = PZAPI.ModOptions:create("LXExtractionModeSplit", getText("UI_LXEM_name"))
opts:addDescription(getText("UI_LXEM_desc"))
opts:addSeparator()

local tCompact = opts:addTickBox("COMPACT_HUD", getText("UI_LXEM_compact"), true, getText("UI_LXEM_compact_tip"))
local tRejoin = opts:addTickBox("COUCH_REJOIN", getText("UI_LXEM_rejoin"), true, getText("UI_LXEM_rejoin_tip"))
local tMenu = opts:addTickBox("CONTEXT_MENU", getText("UI_LXEM_menu_opt"), true, getText("UI_LXEM_menu_opt_tip"))
local tPartner = opts:addTickBox("PARTNER_ARROW", getText("UI_LXEM_partner_opt"), true, getText("UI_LXEM_partner_opt_tip"))
opts:addSeparator()
opts:addDescription(getText("UI_LXEM_rules_note"))
local tBandits = opts:addTickBox("RAID_BANDITS", getText("UI_LXEM_bandits"), true, getText("UI_LXEM_bandits_tip"))
local tHeli = opts:addTickBox("BANDITS_HELI", getText("UI_LXEM_heli"), true, getText("UI_LXEM_heli_tip"))
opts:addSeparator()
local cMode = opts:addComboBox("RAID_MODE", getText("UI_LXEM_mode"), getText("UI_LXEM_mode_tip"))
cMode:addItem("UI_LXEM_mode_save", true)
cMode:addItem("UI_LXEM_mode_normal")
cMode:addItem("UI_LXEM_mode_roam")
local tRoad = opts:addTickBox("MAP_HIDEOUT", getText("UI_LXEM_road"), true, getText("UI_LXEM_road_tip"))
local tWin = opts:addTickBox("HELI_WINS", getText("UI_LXEM_win"), true, getText("UI_LXEM_win_tip"))
local tBite = opts:addTickBox("BITE_CHECK", getText("UI_LXEM_bite"), true, getText("UI_LXEM_bite_tip"))
local tDeath = opts:addTickBox("DEATH_CLOSES", getText("UI_LXEM_deathcloses"), false, getText("UI_LXEM_deathcloses_tip"))
local tReal = opts:addTickBox("REAL_HIDEOUT", getText("UI_LXEM_real"), false, getText("UI_LXEM_real_tip"))
local tSieges = opts:addTickBox("SIEGES", getText("UI_LXEM_sieges"), true, getText("UI_LXEM_sieges_tip"))
local tCivil = opts:addTickBox("CIVILIANS", getText("UI_LXEM_civilians"), true, getText("UI_LXEM_civilians_tip"))

opts.apply = function(self)
    LXEM.options.compactHud = (tCompact:getValue() == true)
    LXEM.options.couchRejoin = (tRejoin:getValue() == true)
    LXEM.options.contextMenu = (tMenu:getValue() == true)
    LXEM.options.raidBandits = (tBandits:getValue() == true)
    LXEM.options.banditsHeli = (tHeli:getValue() == true)
    LXEM.options.raidMode = tonumber(cMode:getValue()) or 1
    LXEM.options.mapHideout = (tRoad:getValue() == true)
    LXEM.options.heliWins = (tWin:getValue() == true)
    LXEM.options.biteCheck = (tBite:getValue() == true)
    LXEM.options.deathCloses = (tDeath:getValue() == true)
    LXEM.options.realHideout = (tReal:getValue() == true)
    LXEM.options.sieges = (tSieges:getValue() == true)
    LXEM.options.civilians = (tCivil:getValue() == true)
    LXEM.options.partnerArrow = (tPartner:getValue() == true)
end

-- apply() lo llama el menu al aceptar; al arrancar hay que llamarlo nosotros.
if Events ~= nil and Events.OnGameStart ~= nil then
    Events.OnGameStart.Add(function() pcall(opts.apply, opts) end)
end
