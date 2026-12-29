-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/AdminPanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/AdminPanel.lua", {
    {
        id = "paneles_con_mando",
        group = "admin",
        count = 1,
        find = [=[
local Panel = ISPanel:derive("ExtractionModeAdminPanel")
local Actions = ISPanel:derive("ExtractionModeAdminPlayerActions")
local HideoutBrowser = ISPanel:derive("ExtractionModeAdminHideouts")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
local Panel = ISPanelJoypad:derive("ExtractionModeAdminPanel")
local Actions = ISPanelJoypad:derive("ExtractionModeAdminPlayerActions")
local HideoutBrowser = ISPanelJoypad:derive("ExtractionModeAdminHideouts")
-- LXEM.adminNum: jugador de la ventana que se esta procesando.
]=],
    },
    {
        id = "jugador_del_panel",
        group = "admin",
        count = 1,
        find = [=[
local function player() return getSpecificPlayer and getSpecificPlayer(0) or getPlayer() end
]=],
        repl = [=[
local function player() return LXEM.player(LXEM.adminNum) end
]=],
    },
    {
        id = "ventana_en_su_mitad",
        group = "admin",
        count = 1,
        find = [=[
    width = math.min(width, getCore():getScreenWidth() - 30)
    height = math.min(height, getCore():getScreenHeight() - 30)
    local object = ISPanel:new(math.max(10, math.floor((getCore():getScreenWidth() - width) / 2)),
        math.max(10, math.floor((getCore():getScreenHeight() - height) / 2)), width, height)
]=],
        repl = [=[
    local x, y
    x, y, width, height = LXEM.window(LXEM.adminNum, width, height)
    local object = ISPanelJoypad:new(x, y, width, height)
]=],
    },
    {
        id = "cerrar_suelta_el_foco",
        group = "admin",
        count = 1,
        find = [=[
    if self.confirmation then self.confirmation:destroy(); self.confirmation = nil end
    self:setVisible(false); self:removeFromUIManager()
    if ExtractionMode.AdminPanelInstance == self then ExtractionMode.AdminPanelInstance = nil end
]=],
        repl = [=[
    if self.confirmation then
        LXEM.releaseFocus(self.lxemNum, self.confirmation)
        LXEM.dismissModal(self.confirmation); self.confirmation = nil
    end
    LXEM.releaseFocus(self.lxemNum, self)
    self:setVisible(false); self:removeFromUIManager()
    LXEM.dropPanel("admin", self.lxemNum, self)
]=],
    },
    {
        id = "dialogo_en_su_mitad",
        group = "dialogo",
        needs = "admin",
        count = 1,
        find = [=[
    local modal = ISModalDialog:new(10, 10, 620, 165, text, true, self, Panel.onConfirm,
]=],
        repl = [=[
    local lxemX, lxemY, lxemW, lxemH = LXEM.window(self.lxemNum, 620, 165)
    local modal = ISModalDialog:new(lxemX, lxemY, lxemW, lxemH, text, true, self, Panel.onConfirm,
]=],
    },
    {
        id = "dialogo_en_su_mitad_pos",
        group = "dialogo",
        needs = "admin",
        count = 1,
        find = [=[
    modal:setX(math.max(10, (getCore():getScreenWidth() - modal.width) / 2))
    modal:setY(math.max(10, (getCore():getScreenHeight() - modal.height) / 2))
    modal:initialise(); modal:addToUIManager(); modal:setAlwaysOnTop(true)
]=],
        repl = [=[
    modal:initialise(); modal:addToUIManager(); modal:setAlwaysOnTop(true)
    LXEM.recentre(modal, self.lxemNum)
    LXEM.openModal(modal, self.lxemNum, getJoypadFocus(self.lxemNum))
]=],
    },
    {
        id = "no_perder_la_fila",
        count = 1,
        find = [=[
    self.roster:clear()
    for _, row in ipairs(data.players or {}) do self.roster:addItem(row.target, row) end
]=],
        repl = [=[
    local lxemRow = self.roster.selected or 1
    self.roster:clear()
    for _, row in ipairs(data.players or {}) do self.roster:addItem(row.target, row) end
    self.roster.selected = math.max(1, math.min(lxemRow, #self.roster.items))
]=],
    },
    {
        id = "acciones_con_foco",
        needs = "admin",
        count = 1,
        find = [=[
panel:setAlwaysOnTop(true)
    self.actions = panel
]=],
        repl = [=[
panel:setAlwaysOnTop(true)
    self.actions = panel
    LXEM.ready(panel, self.lxemNum, panel.closeButton)
]=],
    },
    {
        id = "editores_piden_raton",
        needs = "admin",
        count = 1,
        find = [=[
    self.locationEditorButton:setTooltip("Open raid location, quest, barter and contact editors for this world.")
]=],
        repl = [=[
    self.locationEditorButton:setTooltip(LXEM.hasPad(self.lxemNum)
        and LXEM.text("UI_LXEM_mouse_only", "The world editors need a mouse and keyboard.")
        or "Open raid location, quest, barter and contact editors for this world.")
]=],
    },
    {
        id = "fila_elegida_con_mando",
        needs = "admin",
        count = 1,
        find = [=[
        local hovered = list.mouseoverselected == item.index and list:isMouseOver()
            and not list:isMouseOverScrollBar()
]=],
        repl = [=[
        local hovered = LXEM.rowFocused(list, item.index) or list.mouseoverselected == item.index and list:isMouseOver()
            and not list:isMouseOverScrollBar()
]=],
    },
    {
        id = "lista_con_mando",
        needs = "admin",
        count = 1,
        find = [=[
    self:addChild(self.roster)
    button(self, 16, self.height - 42, self.width - 32, 28, "CLOSE", Panel.close)
]=],
        repl = [=[
    self:addChild(self.roster)
    LXEM.bindList(self, self.roster, Panel.onSelect)
    self.closeButton = button(self, 16, self.height - 42, self.width - 32, 28, "CLOSE", Panel.close)
    ExtractionMode.TextLayout.buttons(self)
]=],
    },
    {
        id = "editores_piden_raton_boton",
        needs = "admin",
        count = 1,
        find = [=[
function Panel:prerender()
    if not visible() then self:close(); return end
]=],
        repl = [=[
function Panel:prerender()
    if not visible() then self:close(); return end
    self.locationEditorButton.enable = not LXEM.hasPad(self.lxemNum)
]=],
    },
    {
        id = "subtitulo_que_entra",
        count = 1,
        find = [=[
    self:drawTextCentre("Server-wide recovery and player controls. Independent of Debug Logging.", self.width / 2,]=],
        repl = [=[
    self:drawTextCentre(fit("Server-wide recovery and player controls. Independent of Debug Logging.", self.width - 24), self.width / 2,]=],
    },
    {
        id = "acciones_cerrar",
        needs = "admin",
        count = 1,
        find = [=[
function Actions:close()
    self:setVisible(false); self:removeFromUIManager()
]=],
        repl = [=[
function Actions:close()
    LXEM.closeChild(self)
    self:setVisible(false); self:removeFromUIManager()
]=],
    },
    {
        id = "acciones_siguen_el_foco",
        needs = "admin",
        count = 1,
        find = [=[
function Actions:prerender()
    if not visible() then self:close(); return end
]=],
        repl = [=[
function Actions:prerender()
    if not visible() then self:close(); return end
    LXEM.followFocus(self, self.contents)
]=],
    },
    {
        id = "refugios_con_foco",
        needs = "admin",
        count = 1,
        find = [=[
    self.hideoutBrowser = panel
    panel:receive(self.data)
]=],
        repl = [=[
    self.hideoutBrowser = panel
    LXEM.ready(panel, self.lxemNum, panel.closeButton)
    panel:receive(self.data)
]=],
    },
    {
        id = "refugios_cerrar",
        needs = "admin",
        count = 1,
        find = [=[
function HideoutBrowser:close()
    self:setVisible(false); self:removeFromUIManager()
]=],
        repl = [=[
function HideoutBrowser:close()
    LXEM.closeChild(self)
    self:setVisible(false); self:removeFromUIManager()
]=],
    },
    {
        id = "refugios_lista",
        needs = "admin",
        count = 1,
        find = [=[
    self:addChild(self.list)
    self.reassignButton = ]=],
        repl = [=[
    self:addChild(self.list)
    LXEM.bindList(self, self.list)
    self.reassignButton = ]=],
    },
    {
        id = "refugios_boton",
        needs = "admin",
        count = 1,
        find = [=[
    button(self, 16, self.height - 42, self.width - 32, 28, "CLOSE", HideoutBrowser.close)
]=],
        repl = [=[
    self.closeButton = button(self, 16, self.height - 42, self.width - 32, 28, "CLOSE", HideoutBrowser.close)
]=],
    },
    {
        id = "de_quien_es_cada_metodo",
        group = "admin",
        count = 1,
        find = [=[
ExtractionMode.AdminPanel = Panel
return Panel
]=],
        repl = [=[
for _, class in ipairs({ Panel, Actions, HideoutBrowser }) do LXEM.own(class, "adminNum") end
ExtractionMode.AdminPanel = Panel
return Panel
]=],
    },
    {
        id = "abrir_por_jugador",
        group = "admin",
        count = 1,
        find = [=[
function ExtractionMode.openAdminPanel()
    if not ExtractionMode.UIVisibility.canOpen(0) then return end
]=],
        repl = [=[
function ExtractionMode.openAdminPanel(playerNum)
    playerNum = LXEM.num(playerNum)
    LXEM.adminNum = playerNum
    if not ExtractionMode.UIVisibility.canOpen(playerNum) then return end
]=],
    },
    {
        id = "abrir_por_jugador_unico",
        group = "admin",
        count = 1,
        find = [=[
    if ExtractionMode.AdminPanelInstance then ExtractionMode.AdminPanelInstance:close() end
]=],
        repl = [=[
    local previous = LXEM.panel("admin", playerNum)
    if previous then previous:close() end
]=],
    },
    {
        id = "abrir_por_jugador_alta",
        group = "admin",
        count = 1,
        find = [=[
    panel:initialise(); panel:addToUIManager(); panel:setAlwaysOnTop(true)
    ExtractionMode.AdminPanelInstance = panel
    ExtractionMode.UIVisibility.track(panel, 0)
]=],
        repl = [=[
    panel.lxemNum = playerNum
    panel:initialise(); panel:addToUIManager(); panel:setAlwaysOnTop(true)
    LXEM.setPanel("admin", playerNum, panel)
    LXEM.ready(panel, playerNum, panel.closeButton)
    ExtractionMode.UIVisibility.track(panel, playerNum)
]=],
    },
})
