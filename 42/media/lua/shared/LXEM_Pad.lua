--[[
    LX_Extraction_mode_Splitscreen_gamepad - mando: foco, boton B y listas navegables.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

function LXEM.hasPad(n)
    return getJoypadData ~= nil and getJoypadData(LXEM.num(n)) ~= nil
end

local lastFocusAt = {}
function LXEM.touchFocus(n)
    lastFocusAt[LXEM.num(n)] = LXEM.now()
end

-- true si el jugador no esta usando ningun panel con el mando ni lo cerro recien. Sin
-- esto, la A que activa un boton dispara ademas la accion de la baldosa de abajo.
function LXEM.padFree(n)
    n = LXEM.num(n)
    if getJoypadFocus and getJoypadFocus(n) ~= nil then
        lastFocusAt[n] = LXEM.now()
        return false
    end
    local last = lastFocusAt[n]
    return last == nil or LXEM.now() < last or LXEM.now() - last > 300
end

function LXEM.focus(n, panel)
    n = LXEM.num(n)
    if LXEM.hasPad(n) then
        LXEM.touchFocus(n)
        setJoypadFocus(n, panel)
    end
end

-- Suelta el foco solo si lo tiene ese panel (o un hijo suyo, como una lista).
function LXEM.releaseFocus(n, panel)
    n = LXEM.num(n)
    if isJoypadFocusOnElementOrDescendant and isJoypadFocusOnElementOrDescendant(n, panel) then
        LXEM.touchFocus(n)
        setJoypadFocus(n, nil)
    end
    panel.joyfocus = nil
end

-- B cierra. Solo si ese jugador usa mando: si no, el boton mostraria un icono de mas.
function LXEM.wireB(panel, n, button)
    panel:clearISButtonB()
    if button and LXEM.hasPad(n) then panel:setISButtonForB(button) end
end

-- Deja un ISPanelJoypad listo para usar con mando.
function LXEM.ready(panel, n, closeButton)
    LXEM.wireB(panel, n, closeButton)
    if type(panel.autoGenerateJoypadButtonsLists) == "function" then
        panel:autoGenerateJoypadButtonsLists()
    end
    LXEM.focus(n, panel)
end

local function leaveList(list, joypadData)
    local panel = list.joypadParent
    list.joypadFocused = false
    joypadData.focus = panel
    updateJoypadFocus(joypadData)
    -- updateJoypadFocus avisa primero al que gana el foco y despues al que lo pierde,
    -- asi que el resaltado de la lista se repone al final.
    if joypadData.focus == panel and panel.getJoypadFocus and panel:getJoypadFocus() == list then
        list.joypadFocused = true
    end
end

-- Lista dentro de un panel: A entra, arriba/abajo elige, A o B vuelve al panel. La
-- lista vanilla roba el foco al pasar por encima y ahi cambia la seleccion sola.
-- Con `pick`, moverse no dispara nada y A ejecuta pick(panel, dato de la fila).
function LXEM.bindList(panel, list, pick)
    list.joypadParent = panel
    list.stealJoypadFocusFromParent = false
    list.setJoypadFocused = function(self, focused)
        self.joypadFocused = focused == true
    end
    list.onJoypadDownInParent = function(self, button, joypadData)
        if button ~= Joypad.AButton then return false end
        if #self.items == 0 then return true end
        joypadData.focus = self
        updateJoypadFocus(joypadData)
        if (tonumber(self.selected) or 0) < 1 then
            self.selected = 1
            if not pick then self:invokeOnMouseDownFunction() end
        end
        return true
    end
    list.onJoypadDown = function(self, button, joypadData)
        if pick and button == Joypad.AButton then
            local item = self.items[self.selected]
            if item then pick(self.joypadParent, item.item) end
        elseif button == Joypad.AButton or button == Joypad.BButton then
            leaveList(self, joypadData)
        else
            ISPanelJoypad.onJoypadDown(self, button, joypadData)
        end
    end
    list.onJoypadDirLeft = function(self, joypadData)
        leaveList(self, joypadData)
        self.joypadParent:onJoypadDirLeft(joypadData)
    end
    list.onJoypadDirRight = function(self, joypadData)
        leaveList(self, joypadData)
        self.joypadParent:onJoypadDirRight(joypadData)
    end
    if pick then
        for _, name in ipairs({ "onJoypadDirUp", "onJoypadDirDown" }) do
            list[name] = function(self)
                local callback = self.onmousedown
                self.onmousedown = nil
                ISScrollingListBox[name](self)
                self.onmousedown = callback
            end
        end
    end
end

-- true si el mando esta dentro de esa lista en la fila `index`.
function LXEM.rowFocused(list, index)
    return list.selected == index and getJoypadFocus ~= nil
        and getJoypadFocus(LXEM.panelNum(list.joypadParent)) == list
end

-- Contenido con scroll dentro de otro panel: ISPanelJoypad solo desplaza el suyo, asi que
-- el control elegido con la cruceta podia quedar fuera de la vista.
function LXEM.followFocus(panel, contents)
    if not panel.joyfocus then return end
    local child = panel:getJoypadFocus()
    if child == nil or child == panel.lxemFollowed or child.parent ~= contents then return end
    panel.lxemFollowed = child
    local top, scroll = child:getY(), contents:getYScroll()
    if top + scroll < 8 then
        scroll = 8 - top
    elseif top + child:getHeight() + scroll > contents:getHeight() - 8 then
        scroll = contents:getHeight() - 8 - top - child:getHeight()
    else
        return
    end
    contents:setYScroll(math.min(0, math.max(contents:getHeight() - contents:getScrollHeight(), scroll)))
end

-- El refresco periodico vacia los desplegables: con uno abierto se perdia lo elegido.
function LXEM.comboOpen(combos)
    for _, combo in ipairs(combos) do if combo.expanded then return true end end
    return false
end

-- Ventanas abiertas, revisadas 4 veces por segundo:
--   * Una ventana visible sin el mando de su dueno no se podia ni cerrar. Pasa si se abrio antes de
--     activar el mando, o si el juego suelta el foco al terminar de cargar. Se lo vuelve a dar, salvo
--     que el jugador 1 este usando el raton.
--   * Si la pantalla se parte (o se vuelve a unir), se recentran en su mitad; las que ya no entran se
--     cierran, y al abrirlas de nuevo salen del tamano correcto.

return LXEM
