-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/HUD.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/HUD.lua", {
    {
        id = "estado_del_dueno",
        group = "hud",
        count = 1,
        find = [=[
local function state()
    return ExtractionMode.ClientState or {}
end]=],
        repl = [=[
local function state()
    return LXEM.state(LXEM.hudNum)
end]=],
    },
    {
        id = "jugador_del_hud",
        group = "hud",
        count = 1,
        find = [=[
    return getSpecificPlayer and getSpecificPlayer(0) or (getPlayer and getPlayer())
]=],
        repl = [=[
    return LXEM.player(LXEM.hudNum)
]=],
    },
    {
        id = "de_quien_es_cada_metodo",
        group = "hud",
        count = 1,
        find = [=[
ExtractionMode.HUD = HUD
return HUD
]=],
        repl = [=[
LXEM.own(HUD, "hudNum")
ExtractionMode.HUD = HUD
return HUD
]=],
    },
    {
        id = "admin_solo_con_raton",
        count = 1,
        find = [=[
local function adminVisible()
    return state().adminEnabled == true and]=],
        repl = [=[
local function adminVisible()
    return (LXEM.hudNum or 0) == 0 and not LXEM.hudCompact(0) and state().adminEnabled == true and]=],
    },
    {
        id = "debug_solo_con_raton",
        count = 1,
        find = [=[
self.debugButton:setVisible(data.debugEnabled == true)]=],
        repl = [=[
self.debugButton:setVisible((self.playerNum or 0) == 0 and not LXEM.hudCompact(0)
        and data.debugEnabled == true)]=],
    },
    {
        id = "posicion_en_su_mitad",
        count = 1,
        find = [=[
local function positionLeftOfMiniMap(miniMap, width, height, screenWidth, screenHeight)
]=],
        repl = [=[
local function positionLeftOfMiniMap(miniMap, width, height, screenWidth, screenHeight)
    if LXEM.split() then
        return LXEM.hudPosition(LXEM.hudNum, miniMap, width, height,
            MINIMAP_GAP, MINIMAP_BOTTOM_INSET, FALLBACK_MINIMAP_SIZE, SCREEN_MARGIN)
    end
]=],
    },
    {
        id = "volver_a_la_raid",
        group = "volver",
        count = 1,
        find = [=[
    local data = state()
    local vehicle = vehicleExtractionStatus(data)
    if vehicle then
]=],
        repl = [=[
    local data = state()
    if LXEM.canRejoin(data) then
        ExtractionMode.Client.sendCommand(player, "JoinFactionRaid", {})
        return
    end
    local vehicle = vehicleExtractionStatus(data)
    if vehicle then
]=],
    },
    {
        id = "destino_del_jugador",
        count = "*",
        find = [=[
        ExtractionMode.openTownPicker()
]=],
        repl = [=[
        ExtractionMode.openTownPicker(self.playerNum)
]=],
    },
    {
        id = "ready_con_ciclo",
        count = 1,
        find = [=[
ExtractionMode.Client.sendCommand(player, "SetReady", { ready = data.selfReady ~= true })]=],
        repl = [=[
ExtractionMode.Client.sendCommand(player, "SetReady",
                { ready = data.selfReady ~= true, cycleId = data.pvpveCycleId })]=],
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
        id = "optout_del_jugador",
        count = 1,
        find = [=[
    if not ExtractionMode.UIVisibility.canOpen(0) then return end
]=],
        repl = [=[
    if not ExtractionMode.UIVisibility.canOpen(self.playerNum or 0) then return end
]=],
    },
    {
        id = "refugio_del_jugador",
        count = "*",
        find = [=[
ExtractionMode.openHideoutSocial(0)]=],
        repl = [=[
ExtractionMode.openHideoutSocial(self.playerNum or 0)]=],
    },
    {
        id = "toggle_destino",
        count = "*",
        find = [=[
ExtractionMode.toggleTownPicker()]=],
        repl = [=[
ExtractionMode.toggleTownPicker(self.playerNum)]=],
    },
    {
        id = "toggle_mejoras",
        count = "*",
        find = [=[
ExtractionMode.toggleUpgradePanel()]=],
        repl = [=[
ExtractionMode.toggleUpgradePanel(self.playerNum)]=],
    },
    {
        id = "toggle_contactos",
        count = "*",
        find = [=[
ExtractionMode.toggleQuestPanel()]=],
        repl = [=[
ExtractionMode.toggleQuestPanel(self.playerNum)]=],
    },
    {
        id = "minimizado_por_jugador",
        needs = "hud",
        count = 1,
        find = [=[
    ExtractionMode.HUDMinimized = self.minimized
]=],
        repl = [=[
    LXEM.saveHud(self.playerNum or 0, self.minimized)
]=],
    },
    {
        id = "medidas_de_su_mitad",
        count = 1,
        find = [=[
getPlayerScreenWidth(0), getPlayerScreenHeight(0)]=],
        repl = [=[
getPlayerScreenWidth(self.playerNum or 0), getPlayerScreenHeight(self.playerNum or 0)]=],
    },
    {
        id = "boton_volver_a_la_raid",
        group = "volver",
        count = 1,
        find = [=[
        if data.lateJoinPendingSelf == true then
            buttonVisible = true
]=],
        repl = [=[
        if LXEM.canRejoin(data) then
            buttonVisible = true
            self.action:setTitle(Localization.get("IGUI_ExtractionMode_JoinRaid", "JOIN RAID"))
            self.action.enable = true
        elseif data.lateJoinPendingSelf == true then
            buttonVisible = true
]=],
    },
    {
        id = "compacto_con_mando",
        count = 1,
        find = [=[
    self.action:setVisible(buttonVisible)
    self.optOutAction:setVisible(optOutVisible)
]=],
        repl = [=[
    if LXEM.hudCompact(self.playerNum) then
        townVisible, upgradeVisible, questVisible = false, false, false
    end
    self.action:setVisible(buttonVisible)
    self.optOutAction:setVisible(optOutVisible)
]=],
    },
    {
        id = "minimapa_del_jugador_a",
        count = 1,
        find = [=[
            local playerData = getPlayerData and getPlayerData(0)
]=],
        repl = [=[
            local playerData = getPlayerData and getPlayerData(self.playerNum or 0)
]=],
    },
    {
        id = "sin_visibilidad_doble",
        count = 1,
        find = [=[
    ExtractionMode.UIVisibility.updateHUD()
    if not self:isVisible() then return end
]=],
        repl = [=[
    if not self:isVisible() then return end
]=],
    },
    {
        id = "pista_de_mando",
        count = 1,
        find = [=[
    -- Retain only the current wrapped text.]=],
        repl = [=[
    line3 = LXEM.hudHint(self.playerNum, data, line3)
    -- Retain only the current wrapped text.]=],
    },
    {
        id = "ancho_compacto",
        count = 1,
        find = [=[
Layout.width(title,titleFont)+2*math.max(leftMargin,rightMargin))) or EXPANDED_WIDTH
]=],
        repl = [=[
Layout.width(title,titleFont)+2*math.max(leftMargin,rightMargin)))
        or LXEM.hudWidth(self.playerNum, EXPANDED_WIDTH)
]=],
    },
    {
        id = "viewport_del_jugador",
        count = 1,
        find = [=[
    local width=Layout.viewport(0,preferred,1000)
]=],
        repl = [=[
    local width=Layout.viewport(self.playerNum or 0,preferred,1000)
]=],
    },
    {
        id = "reubicar_al_dividir",
        count = 1,
        find = [=[
    self:stayOnSplitScreen(0)
]=],
        repl = [=[
    LXEM.hudSettle(self, function(miniMap, w, h)
        return positionLeftOfMiniMap(miniMap, w, h, getCore():getScreenWidth(), getCore():getScreenHeight())
    end)
]=],
    },
    {
        id = "constructor_por_jugador",
        group = "hud",
        count = 1,
        find = [=[
function HUD:new()
    local minimized = ExtractionMode.HUDMinimized == true
]=],
        repl = [=[
function HUD:new(playerNum)
    playerNum = tonumber(playerNum) or 0
    LXEM.hudNum = playerNum
    local minimized = LXEM.hudMinimized[playerNum] == true
]=],
    },
    {
        id = "minimapa_del_jugador_b",
        group = "hud",
        count = 1,
        find = [=[
    local screenHeight = getCore():getScreenHeight()
    local playerData = getPlayerData and getPlayerData(0)
]=],
        repl = [=[
    local screenHeight = getCore():getScreenHeight()
    local playerData = getPlayerData and getPlayerData(playerNum)
]=],
    },
    {
        id = "dueno_del_hud",
        group = "hud",
        count = 1,
        find = [=[
    object.minimized = minimized
]=],
        repl = [=[
    object.minimized = minimized
    object.playerNum = playerNum
]=],
    },
    {
        id = "un_hud_por_jugador",
        group = "hud",
        count = 1,
        find = [=[
    if ExtractionMode.HUDInstance then
        ExtractionMode.UIVisibility.updateHUD()
        return ExtractionMode.HUDInstance
    end
    local hud = HUD:new()
    hud:initialise()
    hud:addToUIManager()
    hud:setAlwaysOnTop(true)
    ExtractionMode.HUDInstance = hud
    ExtractionMode.UIVisibility.updateHUD()
    return hud
]=],
        repl = [=[
    return LXEM.ensureHuds(function(playerNum)
        local hud = HUD:new(playerNum)
        hud:initialise()
        hud:addToUIManager()
        hud:setAlwaysOnTop(true)
        return hud
    end)
]=],
    },
    {
        id = "titulo_del_viaje",
        count = 1,
        find = [=[
local function activeRaidText(data)
    if data.lateRaidHordeEnabled == false then
]=],
        repl = [=[
local function activeRaidText(data)
    local lxemTitle = LXEM.road.title(data)
    if lxemTitle then return lxemTitle end
    if data.lateRaidHordeEnabled == false then
]=],
    },
})
