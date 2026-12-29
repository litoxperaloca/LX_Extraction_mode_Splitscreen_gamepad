-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/QuestPanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/QuestPanel.lua", {
    {
        id = "estado_del_dueno",
        count = "*",
        find = [=[
clientState()]=],
        repl = [=[
clientState(self and self.playerNum)]=],
    },
    {
        id = "sin_singleton",
        group = "porjugador",
        count = 1,
        find = [=[
    if playerNum == nil and ExtractionMode.QuestPanelInstance then
]=],
        repl = [=[
    if playerNum == nil and LXEM.panel("quest", 0) then
]=],
    },
    {
        id = "sin_singleton_b",
        group = "porjugador",
        count = 1,
        find = [=[
        playerNum = ExtractionMode.QuestPanelInstance.playerNum
]=],
        repl = [=[
        playerNum = 0
]=],
    },
    {
        id = "refresco_limitado",
        count = 1,
        find = [=[
    self:refreshServiceOptions(inHideout)
    local acquired]=],
        repl = [=[
    -- Firma, titulos y tooltips de cada mision y trueque se rehacian en cada cuadro.
    local token = tostring(self.expandedQuestId) .. ":" .. tostring(self.activeTab) .. ":"
        .. tostring(self.lastCountRefresh) .. ":" .. tostring(self.lastLayoutKey ~= nil) .. ":"
        .. tostring(self.serviceOptionsRevision) .. ":" .. tostring(inHideout)
    if not LXEM.due(self, "quest", state, 200, token) then
        ISPanel.prerender(self)
        return
    end
    self:refreshServiceOptions(inHideout)
    local acquired]=],
    },
    {
        id = "uno_por_jugador",
        group = "porjugador",
        count = 1,
        find = [=[
    local panel = ExtractionMode.QuestPanelInstance
    if panel ~= nil and (panel.layoutVersion ~= LAYOUT_VERSION or panel.playerNum ~= playerNum
]=],
        repl = [=[
    local panel = LXEM.panel("quest", playerNum)
    if panel ~= nil and (panel.layoutVersion ~= LAYOUT_VERSION or LXEM.viewportChanged(panel, playerNum)
]=],
    },
    {
        id = "uno_por_jugador_baja",
        group = "porjugador",
        count = 1,
        find = [=[
        panel:removeFromUIManager()
        ExtractionMode.QuestPanelInstance = nil
]=],
        repl = [=[
        panel:removeFromUIManager()
        LXEM.setPanel("quest", playerNum, nil)
]=],
    },
    {
        id = "uno_por_jugador_alta",
        group = "porjugador",
        count = 1,
        find = [=[
        panel:setAlwaysOnTop(true)
        ExtractionMode.QuestPanelInstance = panel
]=],
        repl = [=[
        panel:setAlwaysOnTop(true)
        LXEM.setPanel("quest", playerNum, panel)
        LXEM.viewportChanged(panel, playerNum)
]=],
    },
    {
        id = "uno_por_jugador_toggle",
        group = "porjugador",
        count = 1,
        find = [=[
    local panel = ExtractionMode.QuestPanelInstance
    if panel ~= nil and panel:isVisible() then
]=],
        repl = [=[
    local panel = LXEM.panel("quest", playerNum)
    if panel ~= nil and panel:isVisible() then
]=],
    },
    {
        id = "b_siempre_cierra",
        count = 1,
        find = [=[
    panel:clearISButtonB()
    if panel.returnToController then panel:setISButtonForB(panel.closeButton) end
]=],
        repl = [=[
    LXEM.wireB(panel, playerNum, panel.closeButton)
]=],
    },
})
