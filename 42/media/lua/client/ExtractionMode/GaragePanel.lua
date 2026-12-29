-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/GaragePanel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/GaragePanel.lua", {
    {
        id = "panel_con_mando",
        group = "garage",
        count = 1,
        find = [=[
local Panel = ISPanel:derive("ExtractionModeGaragePanel")
]=],
        repl = [=[
require "ISUI/ISPanelJoypad"
require "ExtractionMode/TextLayout"
local Panel = ISPanelJoypad:derive("ExtractionModeGaragePanel")

-- Medidas para el viewport del jugador. Con 800 o mas de ancho son las del original;
-- en media pantalla las columnas se angostan y los botones van uno por fila.
local function lxemLayout(playerNum)
    local _, _, viewWidth, viewHeight = LXEM.viewport(playerNum)
    local wide = viewWidth >= 800
    local L = { wide = wide }
    L.width = wide and 780 or math.max(480, viewWidth - 20)
    L.height = math.max(560, math.min(706, viewHeight - 16))
    L.leftW = wide and 286 or math.floor((L.width - 48) * 0.38)
    L.rightX = 32 + L.leftW
    L.rightW = L.width - L.rightX - 16
    L.closeY = L.height - 46
    L.liftsY = L.closeY - 28
    L.activeY = L.liftsY - 20
    L.trailerH = L.height >= 690 and 159 or 110
    L.trailerY = L.activeY - 5 - L.trailerH
    L.vehicleH = L.trailerY - 27 - 91
    L.vehicleTallH = L.activeY - 167
    local rows = wide and 4 or 6
    L.step = wide and 40 or 34
    L.buttonH = wide and 34 or 30
    L.buttonsY = L.closeY - rows * L.step - 6
    L.half = wide and 214 or L.rightW
    L.secondX = wide and L.rightX + 222 or L.rightX
    L.secondW = wide and L.rightW - 222 or L.rightW
    L.sceneH = L.buttonsY - 124 - 91
    L.sceneX, L.sceneY = L.rightX + L.rightW / 2, 91 + L.sceneH / 2
    L.infoY = 91 + L.sceneH
    L.infoX = L.rightX + math.floor(L.rightW * 0.475)
    function L.row(wideRow, narrowRow)
        return L.buttonsY + ((wide and wideRow or narrowRow) - 1) * L.step
    end
    return L
end
]=],
    },
    {
        id = "cerrar_suelta_el_foco",
        group = "registro",
        needs = "garage",
        count = 1,
        find = [=[
    if ExtractionMode.GaragePanelInstance == self then ExtractionMode.GaragePanelInstance = nil end
]=],
        repl = [=[
    LXEM.releaseFocus(self.controlPlayerNum, self)
    LXEM.dropPanel("garage", self.controlPlayerNum, self)
]=],
    },
    {
        id = "alto_de_la_lista",
        needs = "garage",
        count = 1,
        find = [=[
self.vehicleList:setHeight(trailersEnabled and 330 or 445)]=],
        repl = [=[
self.vehicleList:setHeight(trailersEnabled and self.lxemL.vehicleH or self.lxemL.vehicleTallH)]=],
    },
    {
        id = "ancho_de_borrar",
        needs = "garage",
        count = 1,
        find = [=[
self.deleteButton:setWidth(trailersEnabled and 214 or 446)]=],
        repl = [=[
self.deleteButton:setWidth(trailersEnabled and self.lxemL.half or self.lxemL.rightW)]=],
    },
    {
        id = "no_pisar_el_nombre",
        count = 1,
        find = [=[
    self.nameEntry:setText(record and recordLabel(record) or "")
]=],
        repl = [=[
    -- Cada refresco forzado reescribia el campo y borraba lo que se estaba tipeando.
    local nameKey = tostring(garageId) .. ":" .. (record and recordLabel(record) or "")
    if nameKey ~= self.lxemNameKey then
        self.lxemNameKey = nameKey
        self.nameEntry:setText(record and recordLabel(record) or "")
    end
]=],
    },
    {
        id = "dialogo_en_su_mitad_a",
        count = 1,
        find = [=[
self, Panel.onDeleteConfirmed, nil, record.id)]=],
        repl = [=[
self, Panel.onDeleteConfirmed, self.controlPlayerNum, record.id)]=],
    },
    {
        id = "dialogo_en_su_mitad_a2",
        count = 1,
        find = [=[
self, Panel.onTrailerDeleteConfirmed, nil, record.id)]=],
        repl = [=[
self, Panel.onTrailerDeleteConfirmed, self.controlPlayerNum, record.id)]=],
    },
    {
        id = "dialogo_en_su_mitad_b",
        count = 1,
        find = [=[
self, Panel.onTransferConfirmed, nil, active.driverUsername)]=],
        repl = [=[
self, Panel.onTransferConfirmed, self.controlPlayerNum, active.driverUsername)]=],
    },
    {
        id = "dialogo_en_su_mitad_c",
        count = 1,
        find = [=[
        self, Panel.onEmergencyClearConfirmed)
]=],
        repl = [=[
        self, Panel.onEmergencyClearConfirmed, self.controlPlayerNum)
]=],
    },
    {
        id = "dialogo_no_bloquea_al_otro",
        group = "dialogos",
        needs = "garage",
        count = "*",
        find = [=[
    modal:setCapture(true)
]=],
        repl = [=[
    modal:setCapture(not LXEM.hasPad(self.controlPlayerNum))
]=],
    },
    {
        id = "dialogo_con_mando",
        group = "dialogos",
        needs = "garage",
        count = "*",
        find = [=[
    ExtractionMode.UIVisibility.track(modal, self.controlPlayerNum, ISModalDialog.destroy)
]=],
        repl = [=[
    LXEM.openModal(modal, self.controlPlayerNum, self)
    ExtractionMode.UIVisibility.track(modal, self.controlPlayerNum, LXEM.dismissModal)
]=],
    },
    {
        id = "medidas",
        group = "garage",
        count = 1,
        find = [=[
function Panel:createChildren()
    ISPanel.createChildren(self)
]=],
        repl = [=[
function Panel:createChildren()
    ISPanelJoypad.createChildren(self)
    local L = self.lxemL
]=],
    },
    {
        id = "lista_vehiculos",
        needs = "garage",
        count = 1,
        find = [=[
self.vehicleList = ISScrollingListBox:new(16, 91, 286, 330)]=],
        repl = [=[
self.vehicleList = ISScrollingListBox:new(16, 91, L.leftW, L.vehicleH)]=],
    },
    {
        id = "lista_remolques",
        needs = "garage",
        count = 1,
        find = [=[
self.trailerList = ISScrollingListBox:new(16, 448, 286, 159)]=],
        repl = [=[
self.trailerList = ISScrollingListBox:new(16, L.trailerY, L.leftW, L.trailerH)]=],
    },
    {
        id = "vista_previa",
        needs = "garage",
        count = 1,
        find = [=[
self.vehicleScene = ISUI3DScene:new(318, 91, 446, 279)]=],
        repl = [=[
self.vehicleScene = ISUI3DScene:new(L.rightX, 91, L.rightW, L.sceneH)]=],
    },
    {
        id = "campo_nombre",
        needs = "garage",
        count = 1,
        find = [=[
self.nameEntry = ISTextEntryBox:new("", 318, 408, 326, 30)]=],
        repl = [=[
self.nameEntry = ISTextEntryBox:new("", L.rightX, L.infoY + 38, L.rightW - 120, 30)]=],
    },
    {
        id = "guardar_nombre",
        needs = "garage",
        count = 1,
        find = [=[
self.saveNameButton = ISButton:new(652, 408, 112, 30,]=],
        repl = [=[
self.saveNameButton = ISButton:new(L.rightX + L.rightW - 112, L.infoY + 38, 112, 30,]=],
    },
    {
        id = "boton_sacar",
        needs = "garage",
        count = 1,
        find = [=[
self.deployButton = ISButton:new(318, 494, 214, 34,]=],
        repl = [=[
self.deployButton = ISButton:new(L.rightX, L.row(1, 1), L.half, L.buttonH,]=],
    },
    {
        id = "boton_guardar",
        needs = "garage",
        count = 1,
        find = [=[
self.storeButton = ISButton:new(540, 494, 224, 34,]=],
        repl = [=[
self.storeButton = ISButton:new(L.secondX, L.row(1, 2), L.secondW, L.buttonH,]=],
    },
    {
        id = "boton_borrar",
        needs = "garage",
        count = 1,
        find = [=[
self.deleteButton = ISButton:new(318, 534, 214, 34,]=],
        repl = [=[
self.deleteButton = ISButton:new(L.rightX, L.row(2, 3), L.half, L.buttonH,]=],
    },
    {
        id = "boton_remolque",
        needs = "garage",
        count = 1,
        find = [=[
self.trailerStoreButton = ISButton:new(540, 534, 224, 34,]=],
        repl = [=[
self.trailerStoreButton = ISButton:new(L.secondX, L.row(2, 4), L.secondW, L.buttonH,]=],
    },
    {
        id = "boton_transferir",
        needs = "garage",
        count = 1,
        find = [=[
self.transferButton = ISButton:new(318, 574, 446, 34,]=],
        repl = [=[
self.transferButton = ISButton:new(L.rightX, L.row(3, 5), L.rightW, L.buttonH,]=],
    },
    {
        id = "boton_emergencia",
        needs = "garage",
        count = 1,
        find = [=[
self.emergencyButton = ISButton:new(318, 614, 446, 34,]=],
        repl = [=[
self.emergencyButton = ISButton:new(L.rightX, L.row(4, 6), L.rightW, L.buttonH,]=],
    },
    {
        id = "boton_elevadores",
        needs = "garage",
        count = 1,
        find = [=[
self.liftsButton = ISButton:new(16, 632, 286, 24,]=],
        repl = [=[
self.liftsButton = ISButton:new(16, L.liftsY, L.leftW, 24,]=],
    },
    {
        id = "boton_cerrar",
        needs = "garage",
        count = 1,
        find = [=[
self.closeButton = ISButton:new(16, 660, 748, 30,]=],
        repl = [=[
self.closeButton = ISButton:new(16, L.closeY, L.width - 32, 30,]=],
    },
    {
        id = "listas_con_mando",
        needs = "garage",
        count = 1,
        find = [=[
    self:addChild(self.closeButton)

    self:refreshList(true)
]=],
        repl = [=[
    self:addChild(self.closeButton)

    LXEM.bindList(self, self.vehicleList)
    LXEM.bindList(self, self.trailerList)
    self:refreshList(true)
]=],
    },
    {
        id = "refresco_limitado",
        needs = "garage",
        count = 1,
        find = [=[
    self:refreshList(false)
    self:refreshSelection(false)
    ISPanel.prerender(self)
]=],
        repl = [=[
    if LXEM.due(self, "garage", state(self), 250, self.selectionKind) then
        self:refreshList(false)
        self:refreshSelection(false)
        ExtractionMode.TextLayout.buttons(self)
    end
    self:stayOnSplitScreen(self.controlPlayerNum)
    ISPanelJoypad.prerender(self)
]=],
    },
    {
        id = "medidas_al_dibujar",
        group = "garage",
        count = 1,
        find = [=[
    ISPanel.render(self)
    local preview]=],
        repl = [=[
    ISPanelJoypad.render(self)
    local L = self.lxemL
    local preview]=],
    },
    {
        id = "dib_fondo",
        needs = "garage",
        count = 1,
        find = [=[
self:drawRect(318, 91, 446, 279, 1,]=],
        repl = [=[
self:drawRect(L.rightX, 91, L.rightW, L.sceneH, 1,]=],
    },
    {
        id = "dib_escala",
        needs = "garage",
        count = 1,
        find = [=[
math.min(426 / math.max(1, texture:getWidth()),
                259 / math.max(1, texture:getHeight()))]=],
        repl = [=[
math.min((L.rightW - 20) / math.max(1, texture:getWidth()),
                (L.sceneH - 20) / math.max(1, texture:getHeight()))]=],
    },
    {
        id = "dib_textura",
        needs = "garage",
        count = 1,
        find = [=[
self:drawTextureScaled(texture, 541 - width / 2, 230 - height / 2]=],
        repl = [=[
self:drawTextureScaled(texture, L.sceneX - width / 2, L.sceneY - height / 2]=],
    },
    {
        id = "dib_sin_vista",
        needs = "garage",
        count = 1,
        find = [=[
"Vehicle preview unavailable"), 541, 214,]=],
        repl = [=[
"Vehicle preview unavailable"), L.sceneX, L.sceneY - 16,]=],
    },
    {
        id = "dib_sin_vehiculos",
        needs = "garage",
        count = 1,
        find = [=[
"No vehicles saved"),
            541, 214, 0.85]=],
        repl = [=[
"No vehicles saved"),
            L.sceneX, L.sceneY - 16, 0.85]=],
    },
    {
        id = "dib_remolques",
        needs = "garage",
        count = 1,
        find = [=[
"SAVED TRAILERS"),
            16, 428,]=],
        repl = [=[
"SAVED TRAILERS"),
            16, L.trailerY - 20,]=],
    },
    {
        id = "dib_remolque_activo",
        needs = "garage",
        count = 1,
        find = [=[
"Unknown"))),
                16, 612,]=],
        repl = [=[
"Unknown"))),
                16, L.activeY,]=],
    },
    {
        id = "dib_sin_remolque",
        needs = "garage",
        count = 1,
        find = [=[
"ACTIVE TRAILER: None"), 16, 612,]=],
        repl = [=[
"ACTIVE TRAILER: None"), 16, L.activeY,]=],
    },
    {
        id = "dib_titulo",
        needs = "garage",
        count = "*",
        find = [=[
            318, 386, 0.96, 0.72, 0.18,]=],
        repl = [=[
            L.rightX, L.infoY + 16, 0.96, 0.72, 0.18,]=],
    },
    {
        id = "dib_nombre_remolque",
        needs = "garage",
        count = 1,
        find = [=[
recordLabel(trailerRecord), 318, 410,]=],
        repl = [=[
recordLabel(trailerRecord), L.rightX, L.infoY + 40,]=],
    },
    {
        id = "dib_modelo",
        needs = "garage",
        count = 1,
        find = [=[
modelLabel(record)),
        318, 448,]=],
        repl = [=[
modelLabel(record)),
        L.rightX, L.infoY + 78,]=],
    },
    {
        id = "dib_bateria_remolque",
        needs = "garage",
        count = 1,
        find = [=[
self:drawText(batteryText, 318, 469,]=],
        repl = [=[
self:drawText(batteryText, L.rightX, L.infoY + 99,]=],
    },
    {
        id = "dib_combustible",
        needs = "garage",
        count = 1,
        find = [=[
self:drawText(fuelText, 318, 469,]=],
        repl = [=[
self:drawText(fuelText, L.rightX, L.infoY + 99,]=],
    },
    {
        id = "dib_bateria",
        needs = "garage",
        count = 1,
        find = [=[
self:drawText(batteryText, 530, 448,]=],
        repl = [=[
self:drawText(batteryText, L.infoX, L.infoY + 78,]=],
    },
    {
        id = "dib_motor",
        needs = "garage",
        count = 1,
        find = [=[
tonumber(record.engineCondition) or 0))),
        530, 469,]=],
        repl = [=[
tonumber(record.engineCondition) or 0))),
        L.infoX, L.infoY + 99,]=],
    },
    {
        id = "recortar_subtitulo",
        needs = "garage",
        count = 1,
        find = [=[
    self:drawTextCentre(Localization.get("IGUI_ExtractionMode_GarageSubtitle",
        "Stored vehicles are personal. Only one vehicle may be active in the hideout."),
]=],
        repl = [=[
    self:drawTextCentre(ExtractionMode.TextLayout.fit(Localization.get("IGUI_ExtractionMode_GarageSubtitle",
        "Stored vehicles are personal. Only one vehicle may be active in the hideout."),
        UIFont.Small, self.width - 24),
]=],
    },
    {
        id = "constructor_por_jugador",
        group = "garage",
        count = 1,
        find = [=[
function Panel:new()
    local width, height = 780, 706
    local x = math.floor((getCore():getScreenWidth() - width) / 2)
    local y = math.max(8, math.floor((getCore():getScreenHeight() - height) / 2))
    local object = ISPanel:new(x, y, width, height)
]=],
        repl = [=[
function Panel:new(playerNum)
    playerNum = LXEM.num(playerNum)
    local L = lxemLayout(playerNum)
    local width, height = L.width, L.height
    local x, y = LXEM.centre(playerNum, width, height)
    local object = ISPanelJoypad:new(x, y, width, height)
    object.lxemL = L
    object.controlPlayerNum = playerNum
]=],
    },
    {
        id = "uno_por_jugador",
        group = "registro",
        needs = "garage",
        count = 1,
        find = [=[
    if ExtractionMode.GaragePanelInstance then ExtractionMode.GaragePanelInstance:close() end
    local panel = Panel:new()
    local playerNum = 0
    pcall(function() playerNum = player and player:getPlayerNum() or 0 end)
]=],
        repl = [=[
    local playerNum = LXEM.num(player)
    local previous = LXEM.panel("garage", playerNum)
    if previous then previous:close() end
    local panel = Panel:new(playerNum)
]=],
    },
    {
        id = "uno_por_jugador_alta",
        group = "registro",
        needs = "garage",
        count = 1,
        find = [=[
    ExtractionMode.GaragePanelInstance = panel
    ExtractionMode.UIVisibility.track(panel, playerNum)
]=],
        repl = [=[
    LXEM.setPanel("garage", playerNum, panel)
    LXEM.ready(panel, playerNum, panel.closeButton)
    ExtractionMode.UIVisibility.track(panel, playerNum)
]=],
    },
})
