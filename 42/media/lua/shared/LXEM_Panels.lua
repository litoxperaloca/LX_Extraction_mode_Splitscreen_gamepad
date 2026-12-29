--[[
    LX_Extraction_mode_Splitscreen_gamepad - una ventana por jugador y por tipo: registro, posicion en su mitad y dialogos.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

LXEM.panels = LXEM.panels or {}

-- Donde guarda el original su unica ventana de cada tipo.
local SINGLE = { town = "TownPickerInstance", upgrade = "UpgradePanelInstance", quest = "QuestPanelInstance",
    garage = "GaragePanelInstance", admin = "AdminPanelInstance", debug = "DebugPanelInstance" }

function LXEM.panel(kind, n)
    n = LXEM.num(n)
    local byPlayer = LXEM.panels[kind]
    local panel = byPlayer and byPlayer[n]
    if panel then return panel end
    -- Si los parches de esa ventana no encajaron, sigue siendo la unica del original.
    panel = ExtractionMode[SINGLE[kind]]
    if panel and (panel.playerNum or panel.controlPlayerNum or 0) == n then return panel end
    return nil
end

function LXEM.setPanel(kind, n, panel)
    LXEM.panels[kind] = LXEM.panels[kind] or {}
    LXEM.panels[kind][LXEM.num(n)] = panel
end

-- Olvida ese panel solo si sigue siendo el registrado (no el que lo reemplazo).
function LXEM.dropPanel(kind, n, panel)
    if LXEM.panel(kind, n) == panel then LXEM.setPanel(kind, n, nil) end
end

function LXEM.closePanels(kind)
    for n = 0, 3 do
        local panel = LXEM.panel(kind, n)
        if panel then panel:close() end
    end
end

-- Los archivos del HUD, la administracion y la depuracion preguntan "que jugador es" con funciones locales
-- sin argumentos. Cada metodo de la ventana anota antes de quien es en LXEM[slot], que es lo que esas
-- funciones leen ya parcheadas. Un solo parche por archivo, y vale para los metodos que agregue el autor.
function LXEM.own(class, slot)
    for name, method in pairs(LXEM.snapshot(class)) do
        if type(method) == "function" and name ~= "new" then
            class[name] = function(self, a, b, c, d, e)
                LXEM[slot] = self.playerNum or LXEM.panelNum(self)
                return method(self, a, b, c, d, e)
            end
        end
    end
end

-- =====================================================================
-- Posicion en la mitad de cada jugador
-- =====================================================================

function LXEM.recentre(panel, n)
    local x, y = LXEM.centre(n, panel:getWidth(), panel:getHeight())
    panel:setX(x)
    panel:setY(y)
end

-- true si el viewport del jugador cambio desde la ultima vez que se pregunto con ese panel (por
-- ejemplo, entro el jugador 2 y la pantalla se partio). El HUD lo pregunta en cada cuadro.
function LXEM.viewportChanged(panel, n)
    local left, top, width, height = LXEM.viewport(n)
    local seen = panel.lxemViewport
    if seen == nil then
        panel.lxemViewport = { left, top, width, height }
        return false
    end
    if seen[1] == left and seen[2] == top and seen[3] == width and seen[4] == height then return false end
    seen[1], seen[2], seen[3], seen[4] = left, top, width, height
    return true
end

-- Jugador dueno de una ventana, o de la ventana que la abrio (`owner`).
function LXEM.panelNum(panel)
    while panel do
        if panel.lxemNum ~= nil then return panel.lxemNum end
        panel = panel.owner
    end
    return 0
end

-- Posicion y tamano de una ventana centrada en la mitad de ese jugador.
function LXEM.window(n, width, height)
    local _, _, viewWidth, viewHeight = LXEM.viewport(n)
    width, height = math.min(width, viewWidth - 20), math.min(height, viewHeight - 20)
    local x, y = LXEM.centre(n, width, height)
    return x, y, width, height
end

-- =====================================================================
-- Ventanas abiertas, ventanas hijas y dialogos
-- =====================================================================

-- Al cerrar una ventana hija el mando vuelve a la que la abrio.
function LXEM.closeChild(panel)
    local n = LXEM.panelNum(panel)
    if isJoypadFocusOnElementOrDescendant and isJoypadFocusOnElementOrDescendant(n, panel) then
        LXEM.touchFocus(n)
        local owner = panel.owner
        setJoypadFocus(n, owner and owner:isVisible() and owner or nil)
    end
    panel.joyfocus = nil
end

-- Ventanas abiertas, revisadas 4 veces por segundo:
--   * Una ventana visible sin el mando de su dueno no se podia ni cerrar. Pasa si se abrio antes de
--     activar el mando, o si el juego suelta el foco al terminar de cargar. Se lo vuelve a dar, salvo
--     que el jugador 1 este usando el raton.
--   * Si la pantalla se parte (o se vuelve a unir), se recentran en su mitad; las que ya no entran se
--     cierran, y al abrirlas de nuevo salen del tamano correcto.
local seats = { [0] = {}, {}, {}, {} } -- el viewport de cada jugador en la revision anterior
function LXEM.tendWindows(windows, dismiss)
    if not LXEM.every("tendWindows", 250) then return end
    local changed, newest = {}, {}
    for _, entry in ipairs(LXEM.locals()) do
        changed[entry.num] = LXEM.viewportChanged(seats[entry.num], entry.num)
    end
    for panel, entry in pairs(LXEM.snapshot(windows)) do
        local n = entry.playerNum
        local keep = true
        if changed[n] then
            local _, _, width, height = LXEM.viewport(n)
            if panel:getWidth() > width or panel:getHeight() > height then
                keep = false
                dismiss(panel, entry)
            else
                LXEM.recentre(panel, n)
            end
        end
        if keep and panel:isVisible() and (newest[n] == nil or (entry.lxemAt or 0) >= newest[n].at) then
            newest[n] = { panel = panel, at = entry.lxemAt or 0 }
        end
    end
    for n, top in pairs(newest) do
        if LXEM.hasPad(n) and getJoypadFocus(n) == nil and top.panel.onGainJoypadFocus
            and not (n == 0 and wasMouseActiveMoreRecentlyThanJoypad and wasMouseActiveMoreRecentlyThanJoypad()) then
            LXEM.focus(n, top.panel)
        end
    end
end

-- Dialogo si/no con mando que al cerrarse devuelve el foco a `owner`.
function LXEM.openModal(modal, n, owner)
    modal.prevFocus = owner
    modal.destroy = function(self)
        ExtractionMode.UIVisibility.untrack(self)
        -- El panel pudo cerrarse mientras el dialogo estaba abierto.
        if self.prevFocus and not self.prevFocus:isVisible() then self.prevFocus = nil end
        LXEM.touchFocus(n)
        ISModalDialog.destroy(self)
    end
    LXEM.focus(n, modal)
end

-- Cierre forzado (pausa o muerte): ISModalDialog.destroy repone el foco anterior y se
-- lo quitaria al menu de pausa, que ya lo tomo.
function LXEM.dismissModal(modal)
    modal.player = nil
    modal.prevFocus = nil
    modal.joyfocus = nil
    ISModalDialog.destroy(modal)
end

return LXEM
