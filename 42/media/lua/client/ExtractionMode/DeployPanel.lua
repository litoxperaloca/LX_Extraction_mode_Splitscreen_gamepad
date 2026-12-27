-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/DeployPanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/DeployPanel.lua", {
    {
        id = "panel_con_mando",
        group = "mando",
        count = 1,
        find = [=[
local Panel = ISPanel:derive("ExtractionModeDeployPanel")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Panel = ISPanelJoypad:derive("ExtractionModeDeployPanel")
]=],
    },
    {
        id = "cerrar_suelta_el_foco",
        group = "mando",
        count = 1,
        find = [=[
    self:setVisible(false); self:removeFromUIManager(); windows[self.playerNum] = nil
]=],
        repl = [=[
    LXEM.releaseFocus(self.playerNum, self)
    self:setVisible(false); self:removeFromUIManager()
    if windows[self.playerNum] == self then windows[self.playerNum] = nil end
]=],
    },
    {
        id = "en_su_mitad",
        count = 1,
        find = [=[
    local core = getCore()
    local width, height = math.min(660, core:getScreenWidth() - 20), 488
    local panel = Panel:new((core:getScreenWidth() - width) / 2, (core:getScreenHeight() - height) / 2, width, height)
]=],
        repl = [=[
    local width, height = Layout.viewport(playerNum, 660, 488)
    local x, y = LXEM.centre(playerNum, width, height)
    local panel = Panel:new(x, y, width, height)
]=],
    },
    {
        id = "foco_al_abrir",
        group = "mando",
        count = 1,
        find = [=[
    windows[playerNum] = panel
    ExtractionMode.UIVisibility.track(panel, playerNum)
]=],
        repl = [=[
    windows[playerNum] = panel
    LXEM.ready(panel, playerNum, panel.closeButton)
    ExtractionMode.UIVisibility.track(panel, playerNum)
]=],
    },
})
