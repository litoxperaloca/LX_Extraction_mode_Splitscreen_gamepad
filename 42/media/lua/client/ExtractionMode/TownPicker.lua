-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/TownPicker.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/TownPicker.lua", {
    {
        id = "soltar_registro",
        group = "porjugador",
        count = 1,
        find = [=[
    if ExtractionMode.TownPickerInstance == self then ExtractionMode.TownPickerInstance = nil end
]=],
        repl = [=[
    LXEM.touchFocus(playerNum)
    LXEM.dropPanel("town", playerNum, self)
]=],
    },
    {
        id = "filas_que_entran",
        group = "filas",
        count = 1,
        find = [=[
    local startY = BUTTON_START_Y + warningHeight
    self:setHeight(math.max(380, startY + math.ceil(#self.townButtons / 2) * BUTTON_ROW_SPACING + 52))
]=],
        repl = [=[
    local startY = BUTTON_START_Y + warningHeight
    -- Con muchos destinos la ventana pasaba el alto de la pantalla: se juntan las filas.
    local rows = math.max(1, math.ceil(#self.townButtons / 2))
    local _, _, _, viewHeight = LXEM.viewport(self.playerNum)
    local rowSpacing = math.max(28, math.min(BUTTON_ROW_SPACING,
        math.floor((viewHeight - 20 - startY - 52) / rows)))
    self:setHeight(math.max(math.min(380, viewHeight - 20), startY + rows * rowSpacing + 52))
]=],
    },
    {
        id = "filas_que_entran_boton",
        group = "filas",
        count = 1,
        find = [=[
        button:setY(startY + math.floor((index - 1) / 2) * BUTTON_ROW_SPACING)
]=],
        repl = [=[
        button:setY(startY + math.floor((index - 1) / 2) * rowSpacing)
        button:setHeight(math.min(36, rowSpacing - 4))
]=],
    },
    {
        id = "refresco_limitado",
        count = 1,
        find = [=[
    self:refreshRoadConditions(state)
    self:stayOnSplitScreen]=],
        repl = [=[
    if LXEM.due(self, "town", state, 250) then
        -- La lista se armaba solo al abrir: si cambia el dia, se reabre con la nueva.
        local names = {}
        for _, town in ipairs(state.townChoices or {}) do
            names[#names + 1] = tostring(town.key) .. ":" .. tostring(town.activeRaidKey or "")
        end
        local signature = table.concat(names, "|")
        if self.lxemTowns ~= nil and self.lxemTowns ~= signature then
            local playerNum, back = self.playerNum, self.returnToController
            self:close(false)
            ExtractionMode.openTownPicker(playerNum, back)
            return
        end
        self.lxemTowns = signature
        self:refreshRoadConditions(state)
    end
    self:stayOnSplitScreen]=],
    },
    {
        id = "alto_inicial",
        count = 1,
        find = [=[
    local x = math.floor(screenLeft + (screenWidth - width) / 2)
]=],
        repl = [=[
    height = math.min(height, screenHeight - 20)
    local x = math.floor(screenLeft + (screenWidth - width) / 2)
]=],
    },
    {
        id = "uno_por_jugador",
        group = "porjugador",
        count = 1,
        find = [=[
    if ExtractionMode.TownPickerInstance then
        ExtractionMode.TownPickerInstance:close()
    end
]=],
        repl = [=[
    local previous = LXEM.panel("town", playerNum)
    if previous then previous:close() end
]=],
    },
    {
        id = "b_siempre_cierra",
        count = 1,
        find = [=[
    picker:clearISButtonB()
    if picker.returnToController then picker:setISButtonForB(picker.closeButton) end
]=],
        repl = [=[
    LXEM.wireB(picker, playerNum, picker.closeButton)
]=],
    },
    {
        id = "uno_por_jugador_alta",
        group = "porjugador",
        count = 1,
        find = [=[
    ExtractionMode.TownPickerInstance = picker
    ExtractionMode.UIVisibility.track(picker, playerNum)
]=],
        repl = [=[
    LXEM.setPanel("town", playerNum, picker)
    ExtractionMode.UIVisibility.track(picker, playerNum)
]=],
    },
    {
        id = "uno_por_jugador_toggle",
        group = "porjugador",
        count = 1,
        find = [=[
function ExtractionMode.toggleTownPicker(playerNum)
    local picker = ExtractionMode.TownPickerInstance
]=],
        repl = [=[
function ExtractionMode.toggleTownPicker(playerNum)
    local picker = LXEM.panel("town", playerNum)
]=],
    },
})
