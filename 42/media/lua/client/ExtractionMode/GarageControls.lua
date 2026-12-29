-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/GarageControls.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/GarageControls.lua", {
    {
        id = "a_no_reabre_el_panel",
        count = 1,
        find = [=[
            if interactDown and not interactHeldByPlayer[playerNum]
                and onControlTile then
]=],
        repl = [=[
            -- Con un panel abierto la A es de ese panel: sin esto cada A lo reabria.
            local padFree = LXEM.padFree(playerNum)
            if interactDown and not interactHeldByPlayer[playerNum]
                and onControlTile and padFree then
]=],
    },
    {
        id = "cerrar_por_jugador",
        count = 1,
        find = [=[
    local panel = ExtractionMode.GaragePanelInstance
    if panel ~= nil and panel.requiresControlTile ~= false then
        local controllingPlayer = getSpecificPlayer
            and getSpecificPlayer(tonumber(panel.controlPlayerNum) or 0) or nil
        if not playerCanUseControls(controllingPlayer) then panel:close() end
    end
]=],
        repl = [=[
    for lxemNum = 0, 3 do
        local panel = LXEM.panel("garage", lxemNum)
        if panel ~= nil and panel.requiresControlTile ~= false
            and not playerCanUseControls(LXEM.player(panel.controlPlayerNum)) then
            panel:close()
        end
    end
]=],
    },
    {
        id = "limpiar_todos",
        count = 1,
        find = [=[
    if ExtractionMode.GaragePanelInstance ~= nil then
        ExtractionMode.GaragePanelInstance:close()
    end
]=],
        repl = [=[
    LXEM.closePanels("garage")
]=],
    },
    {
        id = "lejos_del_garage",
        count = 1,
        find = [=[
local function playerOnControlTile(player)
    local point = controlPoint(player)
]=],
        repl = [=[
local function playerOnControlTile(player)
    if player ~= nil and not LXEM.nearHideout(player:getX(), player:getY()) then return false end
    local point = controlPoint(player)
]=],
    },
})
