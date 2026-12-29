-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/ControllerUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/ControllerUI.lua", {
    {
        id = "cerrar_solo_los_propios",
        group = "paneles",
        count = 1,
        find = [=[
local function closeOtherPanels()
    local panels = {
        ExtractionMode.TownPickerInstance,
        ExtractionMode.UpgradePanelInstance,
        ExtractionMode.QuestPanelInstance,
    }
    for _, panel in pairs(panels) do
]=],
        repl = [=[
local function closeOtherPanels(playerNum)
    for _, kind in ipairs({ "town", "upgrade", "quest" }) do
        local panel = LXEM.panel(kind, playerNum)
]=],
    },
    {
        id = "cerrar_solo_los_propios_llamada",
        group = "paneles",
        count = 1,
        find = [=[
    closeOtherPanels()
    local old]=],
        repl = [=[
    closeOtherPanels(playerNum)
    local old]=],
    },
    {
        id = "ready_con_ciclo",
        count = 1,
        find = [=[
{ ready = state(self.playerNum).selfReady ~= true })]=],
        repl = [=[
{
                ready = state(self.playerNum).selfReady ~= true,
                cycleId = state(self.playerNum).pvpveCycleId,
            })]=],
    },
    {
        id = "aviso_vacuna_al_jugador",
        count = 1,
        find = [=[
"Carry the Vaccine Sample onto the helipad before signaling."), true)]=],
        repl = [=[
"Carry the Vaccine Sample onto the helipad before signaling."), true, player)]=],
    },
    {
        id = "aviso_bengala_al_jugador",
        count = 1,
        find = [=[
"Hold Aim, then press Attack to fire the extraction flare."), false)]=],
        repl = [=[
"Hold Aim, then press Attack to fire the extraction flare."), false, player)]=],
    },
    {
        id = "aviso_vehiculo_al_jugador",
        count = 1,
        find = [=[
"Exit the vehicle before boarding the extraction helicopter."), true)]=],
        repl = [=[
"Exit the vehicle before boarding the extraction helicopter."), true, player)]=],
    },
    {
        id = "acciones_que_faltaban",
        group = "extras",
        count = 1,
        find = [=[
function ControllerPanel:createChildren()
]=],
        repl = [=[
function ControllerPanel:lxemCommand(command)
    local player = playerFor(self.playerNum)
    if player and ExtractionMode.Client then ExtractionMode.Client.sendCommand(player, command, {}) end
    self:close()
end

-- Acciones que solo estaban en el HUD (raton) y no se podian hacer con mando.
function ControllerPanel:lxemExtras(y, data)
    if LXEM.canRejoin(data) then
        y = self:addAction(y, Localization.get("IGUI_ExtractionMode_JoinRaid", "Join Raid"),
            function(panel) panel:lxemCommand("JoinFactionRaid") end)
    end
    local vehicle = data.isParticipant == true and tonumber(data.raidMode) == 2
        and LXEM.inRaid(data) and data.vehicleExtraction or nil
    if vehicle and vehicle.canCancel then
        y = self:addAction(y, Localization.get("IGUI_ExtractionMode_CancelVehicleExtraction",
            "Cancel Vehicle Extraction"),
            function(panel) panel:lxemCommand("CancelFreeRoamVehicleExtraction") end)
    elseif vehicle and vehicle.canStart then
        y = self:addAction(y, Localization.get("IGUI_ExtractionMode_ExtractViaVehicle",
            "Extract via Vehicle"),
            function(panel) panel:lxemCommand("StartFreeRoamVehicleExtraction") end)
    end
    if data.pvpveLobby and ExtractionMode.openDeployPanel then
        y = self:addAction(y, Localization.text("DEPLOY", "ui"), function(panel)
            local playerNum = panel.playerNum
            panel:close()
            ExtractionMode.openDeployPanel(playerNum)
        end)
    end
    if data.pvpveMode and data.hideoutSocial and ExtractionMode.openHideoutSocial then
        y = self:addAction(y, Localization.text("HIDEOUT / INVITES", "ui"), function(panel)
            local playerNum = panel.playerNum
            panel:close()
            ExtractionMode.openHideoutSocial(playerNum)
        end)
    end
    if data.adminEnabled == true and ExtractionMode.ClientOptions.showAdminControls()
        and ExtractionMode.openAdminPanel then
        y = self:addAction(y, LXEM.text("UI_LXEM_admin", "Administration..."), function(panel)
            local playerNum = panel.playerNum
            panel:close()
            ExtractionMode.openAdminPanel(playerNum)
        end)
    end
    if data.debugEnabled == true and ExtractionMode.openDebugPanel then
        y = self:addAction(y, LXEM.text("UI_LXEM_debug", "Debug tools..."), function(panel)
            local playerNum = panel.playerNum
            panel:close()
            ExtractionMode.openDebugPanel(playerNum)
        end)
    end
    return self:addAction(y, LXEM.hudMinimized[self.playerNum]
        and LXEM.text("UI_LXEM_hud_expand", "Show raid information")
        or LXEM.text("UI_LXEM_hud_collapse", "Hide raid information"), function(panel)
            LXEM.toggleHud(panel.playerNum)
            panel:close()
        end)
end

function ControllerPanel:createChildren()
]=],
    },
    {
        id = "acciones_que_faltaban_llamada",
        group = "extras",
        count = 1,
        find = [=[
    y = self:addAction(y, data.state == Config.STATE_RAID
        and Localization.get("IGUI_ExtractionMode_UpgradeReference"]=],
        repl = [=[
    y = self:lxemExtras(y, data)
    y = self:addAction(y, LXEM.inRaid(data)
        and Localization.get("IGUI_ExtractionMode_UpgradeReference"]=],
    },
    {
        id = "pvpve_sin_eleccion_de_pueblo",
        needs = "extras",
        count = 1,
        find = [=[
    if data.state == Config.STATE_HIDEOUT then
        y = self:addAction(y, Localization.get("ContextMenu_ExtractionMode_ChooseDestination",
]=],
        repl = [=[
    if data.pvpveMode and data.state == Config.STATE_HIDEOUT then
        -- El destino y el listo se manejan desde Deploy (ver lxemExtras).
    elseif data.state == Config.STATE_HIDEOUT then
        y = self:addAction(y, Localization.get("ContextMenu_ExtractionMode_ChooseDestination",
]=],
    },
    {
        id = "referencia_durante_extraccion",
        count = 1,
        find = [=[
    y = self:addAction(y, data.state == Config.STATE_RAID
        and Localization.get("IGUI_ExtractionMode_QuestReference"]=],
        repl = [=[
    y = self:addAction(y, LXEM.inRaid(data)
        and Localization.get("IGUI_ExtractionMode_QuestReference"]=],
    },
    {
        id = "centrar_con_alto_real",
        count = 1,
        find = [=[
    self:addChild(self.closeButton)
    self:setHeight(y + 52)
]=],
        repl = [=[
    self:addChild(self.closeButton)
    self:setHeight(y + 52)
    LXEM.recentre(self, self.playerNum)
]=],
    },
})
