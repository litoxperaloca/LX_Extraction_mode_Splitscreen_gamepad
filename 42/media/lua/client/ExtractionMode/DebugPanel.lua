-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/DebugPanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/DebugPanel.lua", {
    {
        id = "panel_con_mando",
        group = "debug",
        count = 1,
        find = [=[
local Panel = ISPanel:derive("ExtractionModeDebugPanel")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Panel = ISPanelJoypad:derive("ExtractionModeDebugPanel")
-- LXEM.debugNum: jugador de la ventana que se esta procesando.
]=],
    },
    {
        id = "estado_del_dueno",
        group = "debug",
        count = 1,
        find = [=[
    return ExtractionMode.ClientState or {}
]=],
        repl = [=[
    return LXEM.state(LXEM.debugNum)
]=],
    },
    {
        id = "jugador_del_panel",
        group = "debug",
        count = 1,
        find = [=[
    return getSpecificPlayer and getSpecificPlayer(0) or (getPlayer and getPlayer())
]=],
        repl = [=[
    return LXEM.player(LXEM.debugNum)
]=],
    },
    {
        id = "cerrar_suelta_el_foco",
        group = "debug",
        count = 1,
        find = [=[
    self:setVisible(false)
    self:removeFromUIManager()
    if ExtractionMode.DebugPanelInstance == self then ExtractionMode.DebugPanelInstance = nil end
]=],
        repl = [=[
    LXEM.releaseFocus(self.lxemNum, self)
    self:setVisible(false)
    self:removeFromUIManager()
    LXEM.dropPanel("debug", self.lxemNum, self)
]=],
    },
    {
        id = "contexto_onExtractionHorde",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onExtractionHorde()
]=],
        repl = [=[
function Panel:onExtractionHorde()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onLateHorde",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onLateHorde()
]=],
        repl = [=[
function Panel:onLateHorde()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onExtractionHere",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onExtractionHere()
]=],
        repl = [=[
function Panel:onExtractionHere()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onExtractAllPlayers",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onExtractAllPlayers()
]=],
        repl = [=[
function Panel:onExtractAllPlayers()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onResetFinalQuest",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onResetFinalQuest()
]=],
        repl = [=[
function Panel:onResetFinalQuest()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onRefreshTownChoices",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onRefreshTownChoices()
]=],
        repl = [=[
function Panel:onRefreshTownChoices()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onDeactivateScans",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onDeactivateScans()
]=],
        repl = [=[
function Panel:onDeactivateScans()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onPerformanceTimings",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onPerformanceTimings()
]=],
        repl = [=[
function Panel:onPerformanceTimings()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onGarage",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onGarage()
]=],
        repl = [=[
function Panel:onGarage()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onBanditRaid",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onBanditRaid()
]=],
        repl = [=[
function Panel:onBanditRaid()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_onBanditMetaEvent",
        group = "debug",
        count = 1,
        find = [=[
function Panel:onBanditMetaEvent()
]=],
        repl = [=[
function Panel:onBanditMetaEvent()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_prerender",
        group = "debug",
        count = 1,
        find = [=[
function Panel:prerender()
]=],
        repl = [=[
function Panel:prerender()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "contexto_render",
        group = "debug",
        count = 1,
        find = [=[
function Panel:render()
]=],
        repl = [=[
function Panel:render()
    LXEM.debugNum = self.lxemNum
]=],
    },
    {
        id = "garage_del_jugador",
        group = "debug",
        count = 1,
        find = [=[
ExtractionMode.openGaragePanel(nil, true)]=],
        repl = [=[
ExtractionMode.openGaragePanel(localPlayer(), true)]=],
    },
    {
        id = "lista_con_mando",
        group = "debug",
        count = 1,
        find = [=[
    self:addChild(self.clanList)
]=],
        repl = [=[
    self:addChild(self.clanList)
    LXEM.bindList(self, self.clanList)
]=],
    },
    {
        id = "en_su_mitad",
        group = "debug",
        count = 1,
        find = [=[
    local x = math.floor((getCore():getScreenWidth() - width) / 2)
    local y = math.max(10, math.floor((getCore():getScreenHeight() - height) / 2))
    local object = ISPanel:new(x, y, width, height)
]=],
        repl = [=[
    local x, y = LXEM.centre(LXEM.debugNum, width, height)
    local object = ISPanelJoypad:new(x, y, width, height)
]=],
    },
    {
        id = "abrir_por_jugador",
        group = "debug",
        count = 1,
        find = [=[
function ExtractionMode.openDebugPanel()
    if not ExtractionMode.UIVisibility.canOpen(0) then return end
]=],
        repl = [=[
function ExtractionMode.openDebugPanel(playerNum)
    playerNum = LXEM.num(playerNum)
    LXEM.debugNum = playerNum
    if not ExtractionMode.UIVisibility.canOpen(playerNum) then return end
]=],
    },
    {
        id = "abrir_por_jugador_unico",
        group = "debug",
        count = 1,
        find = [=[
    if ExtractionMode.DebugPanelInstance then ExtractionMode.DebugPanelInstance:close() end
    local panel = Panel:new()
]=],
        repl = [=[
    local previous = LXEM.panel("debug", playerNum)
    if previous then previous:close() end
    local panel = Panel:new()
    panel.lxemNum = playerNum
]=],
    },
    {
        id = "abrir_por_jugador_alta",
        group = "debug",
        count = 1,
        find = [=[
    ExtractionMode.DebugPanelInstance = panel
    ExtractionMode.UIVisibility.track(panel, 0)
]=],
        repl = [=[
    LXEM.setPanel("debug", playerNum, panel)
    LXEM.ready(panel, playerNum, panel.closeButton)
    ExtractionMode.UIVisibility.track(panel, playerNum)
]=],
    },
})
