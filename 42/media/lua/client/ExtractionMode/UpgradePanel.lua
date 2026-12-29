-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/UpgradePanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/UpgradePanel.lua", {
    {
        id = "estado_del_generador",
        count = 1,
        find = [=[
self.owner:renderGenerator(clientState(),self)]=],
        repl = [=[
self.owner:renderGenerator(clientState(self.owner.playerNum),self)]=],
    },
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
    if playerNum == nil and ExtractionMode.UpgradePanelInstance then
        playerNum = ExtractionMode.UpgradePanelInstance.playerNum
    end
]=],
        repl = [=[
]=],
    },
    {
        id = "uno_por_jugador",
        group = "porjugador",
        count = 1,
        find = [=[
    local panel = ExtractionMode.UpgradePanelInstance
    if panel ~= nil and (panel.layoutVersion ~= LAYOUT_VERSION or panel.playerNum ~= playerNum) then
]=],
        repl = [=[
    local panel = LXEM.panel("upgrade", playerNum)
    if panel ~= nil and (panel.layoutVersion ~= LAYOUT_VERSION
        or LXEM.viewportChanged(panel, playerNum)) then
]=],
    },
    {
        id = "uno_por_jugador_baja",
        group = "porjugador",
        count = 1,
        find = [=[
        panel:removeFromUIManager()
        ExtractionMode.UpgradePanelInstance = nil
]=],
        repl = [=[
        panel:removeFromUIManager()
        LXEM.setPanel("upgrade", playerNum, nil)
]=],
    },
    {
        id = "uno_por_jugador_alta",
        group = "porjugador",
        count = 1,
        find = [=[
        panel:setAlwaysOnTop(true)
        ExtractionMode.UpgradePanelInstance = panel
]=],
        repl = [=[
        panel:setAlwaysOnTop(true)
        LXEM.setPanel("upgrade", playerNum, panel)
        LXEM.viewportChanged(panel, playerNum)
]=],
    },
    {
        id = "uno_por_jugador_toggle",
        group = "porjugador",
        count = 1,
        find = [=[
    local panel = ExtractionMode.UpgradePanelInstance
    if panel ~= nil and panel:isVisible() then
]=],
        repl = [=[
    local panel = LXEM.panel("upgrade", playerNum)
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
