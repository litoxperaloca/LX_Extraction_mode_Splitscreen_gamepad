-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/HideoutSocialClient.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/HideoutSocialClient.lua", {
    {
        id = "panel_con_mando",
        group = "mando",
        count = 1,
        find = [=[
local Window = ISPanel:derive("ExtractionModeHideoutWindow")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Window = ISPanelJoypad:derive("ExtractionModeHideoutWindow")
]=],
    },
    {
        id = "cerrar_suelta_el_foco",
        group = "mando",
        count = 1,
        find = [=[
    self:setVisible(false)
    self:removeFromUIManager()
    windows[self.playerNum] = nil
]=],
        repl = [=[
    LXEM.releaseFocus(self.playerNum, self)
    self:setVisible(false)
    self:removeFromUIManager()
    if windows[self.playerNum] == self then windows[self.playerNum] = nil end
]=],
    },
    {
        id = "lista_con_mando",
        needs = "mando",
        count = 1,
        find = [=[
    self:addChild(self.list)
    self.primary = ]=],
        repl = [=[
    self:addChild(self.list)
    LXEM.bindList(self, self.list)
    self.primary = ]=],
    },
    {
        id = "boton_cerrar",
        needs = "mando",
        count = 1,
        find = [=[
    self:button(self.width - 116, self.height - 46, 100, "Close"]=],
        repl = [=[
    self.closeButton = self:button(self.width - 116, self.height - 46, 100, "Close"]=],
    },
    {
        id = "en_su_mitad",
        count = 1,
        find = [=[
    local core = getCore()
    local width, height = math.min(780, core:getScreenWidth()), math.min(540, core:getScreenHeight())
    local panel = Window:new((core:getScreenWidth() - width) / 2, (core:getScreenHeight() - height) / 2, width, height)
]=],
        repl = [=[
    local width, height = Layout.viewport(playerNum, 780, 540)
    local x, y = LXEM.centre(playerNum, width, height)
    local panel = Window:new(x, y, width, height)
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
