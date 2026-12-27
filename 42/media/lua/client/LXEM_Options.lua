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

opts.apply = function(self)
    LXEM.options.compactHud = (tCompact:getValue() == true)
    LXEM.options.couchRejoin = (tRejoin:getValue() == true)
end

-- apply() lo llama el menu al aceptar; al arrancar hay que llamarlo nosotros.
if Events ~= nil and Events.OnGameStart ~= nil then
    Events.OnGameStart.Add(function() pcall(opts.apply, opts) end)
end
