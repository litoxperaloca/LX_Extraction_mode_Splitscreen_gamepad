-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/AdminALifePanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/AdminALifePanel.lua", {
    {
        id = "panel_con_mando",
        group = "admin",
        count = 1,
        find = [=[
local Panel=ISPanel:derive("ExtractionModeAdminALife")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Panel=ISPanelJoypad:derive("ExtractionModeAdminALife")
]=],
    },
    {
        id = "cerrar_vuelve_al_panel",
        group = "admin",
        count = 1,
        find = [=[
    ExtractionMode.UIVisibility.untrack(self)
]=],
        repl = [=[
    ExtractionMode.UIVisibility.untrack(self)
    LXEM.closeChild(self)
]=],
    },
    {
        id = "boton_cerrar",
        group = "admin",
        count = 1,
        find = [=[
    close:initialise(); close:instantiate(); self:addChild(close)
]=],
        repl = [=[
    close:initialise(); close:instantiate(); self:addChild(close)
    self.closeButton=close
]=],
    },
    {
        id = "no_refrescar_con_lista_abierta",
        group = "admin",
        count = 1,
        find = [=[
    self.data=data
]=],
        repl = [=[
    if self.data and LXEM.comboOpen(self.combos) then return end
    self.data=data
]=],
    },
    {
        id = "seguir_el_foco",
        group = "admin",
        count = 1,
        find = [=[
    ISPanel.prerender(self)
    self:drawTextCentre("A-LIFE NPC CONTROLS"]=],
        repl = [=[
    LXEM.followFocus(self,self.contents)
    ISPanel.prerender(self)
    self:drawTextCentre("A-LIFE NPC CONTROLS"]=],
    },
    {
        id = "abrir_por_jugador",
        group = "admin",
        count = 1,
        find = [=[
    if not ExtractionMode.UIVisibility.canOpen(0) or not]=],
        repl = [=[
    local playerNum=LXEM.panelNum(owner)
    if not ExtractionMode.UIVisibility.canOpen(playerNum) or not]=],
    },
    {
        id = "en_su_mitad",
        group = "admin",
        count = 1,
        find = [=[
    local core=getCore()
    local w,h=math.min(820,core:getScreenWidth()-30),math.min(760,core:getScreenHeight()-30)
    local panel=Panel:new((core:getScreenWidth()-w)/2,(core:getScreenHeight()-h)/2,w,h)
]=],
        repl = [=[
    local panel=Panel:new(LXEM.window(playerNum,820,760))
]=],
    },
    {
        id = "foco_al_abrir",
        group = "admin",
        count = 1,
        find = [=[
panel:receive(owner.data); ExtractionMode.UIVisibility.track(panel,0)
]=],
        repl = [=[
panel:receive(owner.data)
    LXEM.ready(panel,playerNum,panel.closeButton)
    ExtractionMode.UIVisibility.track(panel,playerNum)
]=],
    },
})
