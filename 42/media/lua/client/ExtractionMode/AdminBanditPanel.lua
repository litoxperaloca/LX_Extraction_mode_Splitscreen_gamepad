-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/AdminBanditPanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/AdminBanditPanel.lua", {
    {
        id = "panel_con_mando",
        group = "admin",
        count = 1,
        find = [=[
local Panel=ISPanel:derive("ExtractionModeAdminBandits")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Panel=ISPanelJoypad:derive("ExtractionModeAdminBandits")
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
    button(self,16,self.height-42,self.width-32,"CLOSE",self,Panel.close)
]=],
        repl = [=[
    self.closeButton=button(self,16,self.height-42,self.width-32,"CLOSE",self,Panel.close)
]=],
    },
    {
        id = "no_refrescar_con_lista_abierta",
        group = "admin",
        count = 1,
        find = [=[
    self.data=snapshot.bandits
]=],
        repl = [=[
    if self.data and LXEM.comboOpen({self.targets,self.sizes,self.behaviors,self.clans,self.events}) then return end
    self.data=snapshot.bandits
]=],
    },
    {
        id = "seguir_el_foco",
        group = "admin",
        count = 1,
        find = [=[
    ISPanel.prerender(self)
    self:drawTextCentre("BANDIT ATTACK"]=],
        repl = [=[
    LXEM.followFocus(self,self.contents)
    ISPanel.prerender(self)
    self:drawTextCentre("BANDIT ATTACK"]=],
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
    local width,height=math.min(760,core:getScreenWidth()-30),math.min(670,core:getScreenHeight()-30)
    local panel=Panel:new((core:getScreenWidth()-width)/2,(core:getScreenHeight()-height)/2,width,height)
]=],
        repl = [=[
    local panel=Panel:new(LXEM.window(playerNum,760,670))
]=],
    },
    {
        id = "foco_al_abrir",
        group = "admin",
        count = 1,
        find = [=[
    ExtractionMode.UIVisibility.track(panel,0)
]=],
        repl = [=[
    LXEM.ready(panel,playerNum,panel.closeButton)
    ExtractionMode.UIVisibility.track(panel,playerNum)
]=],
    },
})
