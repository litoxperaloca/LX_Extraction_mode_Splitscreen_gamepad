-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/AdminOperations.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/AdminOperations.lua", {
    {
        id = "panel_con_mando",
        group = "admin",
        count = 1,
        find = [=[
local Operations = ISPanel:derive("ExtractionModeAdminOperations")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Operations = ISPanelJoypad:derive("ExtractionModeAdminOperations")
]=],
    },
    {
        id = "cerrar_vuelve_al_panel",
        group = "admin",
        count = 1,
        find = [=[
function Operations:close()
]=],
        repl = [=[
function Operations:close()
    LXEM.closeChild(self)
]=],
    },
    {
        id = "lista_mas_angosta",
        group = "columnas",
        count = 1,
        find = [=[
ISScrollingListBox:new(16, 96, 290, self.height - 196)]=],
        repl = [=[
ISScrollingListBox:new(16, 96, math.min(290, math.floor(self.width * 0.42)), self.height - 196)]=],
    },
    {
        id = "detalle_al_lado",
        group = "columnas",
        count = 1,
        find = [=[
ISScrollingListBox:new(318, 96, self.width - 334, self.height - 196)]=],
        repl = [=[
ISScrollingListBox:new(self.list.width + 28, 96, self.width - self.list.width - 44, self.height - 196)]=],
    },
    {
        id = "listas_con_mando",
        needs = "admin",
        count = 1,
        find = [=[
    self:addChild(self.details)
    self.apply = ]=],
        repl = [=[
    self:addChild(self.details)
    LXEM.bindList(self, self.list)
    LXEM.bindList(self, self.details)
    self.apply = ]=],
    },
    {
        id = "boton_cerrar",
        needs = "admin",
        count = 1,
        find = [=[
    self:button(16, self.height - 46, self.width - 32, "Close", function(panel) panel:close() end)
]=],
        repl = [=[
    self.closeButton = self:button(16, self.height - 46, self.width - 32, "Close", function(panel) panel:close() end)
]=],
    },
    {
        id = "abrir_por_jugador",
        group = "admin",
        count = 1,
        find = [=[
    if not ExtractionMode.UIVisibility.canOpen(0) then return end
]=],
        repl = [=[
    local playerNum = LXEM.panelNum(owner)
    if not ExtractionMode.UIVisibility.canOpen(playerNum) then return end
]=],
    },
    {
        id = "en_su_mitad",
        group = "admin",
        count = 1,
        find = [=[
    local core = getCore()
    local width, height = math.min(900, core:getScreenWidth() - 30), math.min(620, core:getScreenHeight() - 30)
    local panel = Operations:new((core:getScreenWidth() - width) / 2, (core:getScreenHeight() - height) / 2, width, height)
]=],
        repl = [=[
    local x, y, width, height = LXEM.window(playerNum, 900, 620)
    local panel = Operations:new(x, y, width, height)
]=],
    },
    {
        id = "foco_al_abrir",
        group = "admin",
        count = 1,
        find = [=[
    owner.operations = panel
    panel:receive(owner.data)
]=],
        repl = [=[
    owner.operations = panel
    panel:receive(owner.data)
    LXEM.ready(panel, playerNum, panel.closeButton)
]=],
    },
})
