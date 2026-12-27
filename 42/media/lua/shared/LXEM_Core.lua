--[[
    LX_Extraction_mode_Splitscreen_gamepad - nucleo (global LXEM)

    1) Cargador de parches: cada archivo de este mod que vive en la MISMA ruta que uno
       de Extraction Mode lee el ORIGINAL instalado, aplica reemplazos literales
       verificados y ejecuta el resultado en memoria. Nada del autor se redistribuye ni
       se pisa en disco. Si Extraction Mode cambia y un parche no encaja, ese parche se
       omite, se avisa en console.txt y el resto sigue andando.
    2) Ayudas de pantalla dividida y mando que usan esos parches: viewport por jugador,
       un panel por jugador, foco de mando, listas y dialogos navegables.

    Los helpers van en esta tabla y no como "local" nuevos en los archivos parcheados:
    Authority.lua ya esta en el limite de 200 locales de Lua.
]]

LXEM = LXEM or {}
LXEM.TARGET_MOD = "ExtractionMode"
LXEM.TARGET_VERSION = "0.9.86"
LXEM.VERSION = "1.1.1"
LXEM.report = LXEM.report or {}
-- Valores por defecto; LXEM_Options.lua los pisa con lo que elija el jugador.
LXEM.options = LXEM.options or { compactHud = true, couchRejoin = true, contextMenu = true,
    raidBandits = true, banditsHeli = true, mapHideout = true, heliWins = true, biteCheck = true, raidMode = 1 }

local function log(text)
    print("[LXEM] " .. tostring(text))
end
LXEM.log = log

-- =====================================================================
-- Cargador de parches de texto
-- =====================================================================

local function readModFile(modId, rel)
    local ok, reader = pcall(getModFileReader, modId, rel, false)
    if not ok or not reader then return nil end
    local lines = {}
    local line = reader:readLine()
    while line ~= nil do
        lines[#lines + 1] = line
        line = reader:readLine()
    end
    reader:close()
    return table.concat(lines, "\n") .. "\n"
end

local function escapePattern(s)
    return (string.gsub(s, "[%^%$%(%)%%%.%[%]%*%+%-%?]", function(c) return "%" .. c end))
end

-- Reemplazo literal (sin patrones). Devuelve texto nuevo y cantidad de reemplazos.
local function plainReplace(src, find, repl)
    local pat = escapePattern(find)
    local parts, pos, count = {}, 1, 0
    while true do
        local s, e = string.find(src, pat, pos)
        if not s then break end
        parts[#parts + 1] = string.sub(src, pos, s - 1)
        parts[#parts + 1] = repl
        pos = e + 1
        count = count + 1
    end
    parts[#parts + 1] = string.sub(src, pos)
    return table.concat(parts), count
end

-- Aplica la lista. Los parches con el mismo `group` dependen entre si: entran todos o
-- ninguno, para no dejar un archivo a medio convertir si el original cambia.
local function applyPatches(src, patches)
    local text, applied, skipped = src, {}, {}
    local done = {}
    for index, p in ipairs(patches) do
        if not done[index] then
            local batch = { index }
            if p.group then
                for other = index + 1, #patches do
                    if patches[other].group == p.group then batch[#batch + 1] = other end
                end
            end
            local trial, problem = text, nil
            for _, i in ipairs(batch) do
                local q = patches[i]
                local changed, n = plainReplace(trial, q.find, q.repl)
                if n ~= (q.count or 1) then
                    problem = q.id .. " (encontrado " .. n .. ", esperado " .. (q.count or 1) .. ")"
                    break
                end
                trial = changed
            end
            for _, i in ipairs(batch) do
                done[i] = true
                if problem == nil then applied[#applied + 1] = patches[i].id end
            end
            if problem == nil then
                text = trial
            else
                skipped[#skipped + 1] = (p.group and ("grupo " .. p.group .. ": ") or "") .. problem
            end
        end
    end
    return text, applied, skipped
end

LXEM._plainReplace = plainReplace -- expuestos para las pruebas
LXEM._applyPatches = applyPatches

-- rel: ruta dentro de Extraction Mode ("media/lua/client/ExtractionMode/HUD.lua").
-- Devuelve lo mismo que devolveria el original: sus modulos se cargan con require().
function LXEM.Load(rel, patches)
    local src = readModFile(LXEM.TARGET_MOD, rel)
    if not src then
        log("ERROR: no pude leer " .. rel .. " de " .. LXEM.TARGET_MOD
            .. ". Extraction Mode activo? (archivo NO cargado)")
        return nil
    end
    local patched, applied, skipped = applyPatches(src, patches)
    local chunk, err = loadstring(patched, "@ExtractionMode/" .. rel)
    if not chunk then
        log("ERROR compilando " .. rel .. " parcheado: " .. tostring(err)
            .. " -> uso el ORIGINAL sin parches")
        applied = {}
        chunk, err = loadstring(src, "@ExtractionMode/" .. rel)
        if not chunk then
            log("ERROR compilando el original " .. rel .. ": " .. tostring(err))
            return nil
        end
    end
    LXEM.report[rel] = { applied = applied, skipped = skipped, total = #patches }
    if #skipped > 0 then
        log(rel .. ": " .. #applied .. "/" .. #patches .. " parches OK, OMITIDOS: "
            .. table.concat(skipped, "; "))
    else
        log(rel .. ": " .. #applied .. "/" .. #patches .. " parches OK")
    end
    if LXEM.DRY_RUN then return nil end -- solo lo usan las pruebas offline
    return chunk()
end

-- =====================================================================
-- Jugadores y viewports
-- =====================================================================

function LXEM.now()
    return getTimestampMs and tonumber(getTimestampMs()) or 0
end

function LXEM.offline()
    return not (isClient and isClient()) and not (isServer and isServer())
end

function LXEM.split()
    local count = 0
    pcall(function() count = tonumber(getNumActivePlayers()) or 0 end)
    return count > 1
end

-- Acepta numero, IsoPlayer o nil (= jugador 1).
function LXEM.num(playerOrNumber)
    if type(playerOrNumber) == "number" then return playerOrNumber end
    local number = 0
    if playerOrNumber ~= nil then
        pcall(function() number = tonumber(playerOrNumber:getPlayerNum()) or 0 end)
    end
    return math.max(0, number)
end

function LXEM.player(n)
    n = LXEM.num(n)
    if getSpecificPlayer then return getSpecificPlayer(n) end
    return n == 0 and getPlayer and getPlayer() or nil
end

-- Lista { num =, player = } de los jugadores de esta maquina (vivos o no).
function LXEM.locals()
    local result = {}
    for n = 0, 3 do
        local player = LXEM.player(n)
        if player ~= nil then result[#result + 1] = { num = n, player = player } end
    end
    return result
end

function LXEM.state(playerOrNumber)
    local client = ExtractionMode and ExtractionMode.Client
    if client and client.stateFor then return client.stateFor(LXEM.num(playerOrNumber)) end
    return ExtractionMode and ExtractionMode.ClientState or {}
end

function LXEM.inRaid(data)
    local config = ExtractionMode.Config
    return data.state == config.STATE_RAID or data.state == config.STATE_EXTRACTING
        or data.state == config.STATE_BOARDING
end

function LXEM.viewport(n)
    n = LXEM.num(n)
    local left, top, width, height = 0, 0, nil, nil
    pcall(function()
        left, top = getPlayerScreenLeft(n), getPlayerScreenTop(n)
        width, height = getPlayerScreenWidth(n), getPlayerScreenHeight(n)
    end)
    if not width or width <= 0 or not height or height <= 0 then
        left, top = 0, 0
        width, height = getCore():getScreenWidth(), getCore():getScreenHeight()
    end
    return left, top, width, height
end

-- Esquina para centrar un rectangulo en la mitad de ese jugador, sin salirse.
function LXEM.centre(n, width, height)
    local left, top, sw, sh = LXEM.viewport(n)
    local x = math.floor(left + (sw - width) / 2)
    local y = math.floor(top + (sh - height) / 2)
    return math.max(left, x), math.max(top, y)
end

function LXEM.recentre(panel, n)
    local x, y = LXEM.centre(n, panel:getWidth(), panel:getHeight())
    panel:setX(x)
    panel:setY(y)
end

-- true si el viewport del jugador cambio desde la ultima vez que se pregunto con ese
-- panel (por ejemplo, entro el jugador 2 y la pantalla se partio).
function LXEM.viewportChanged(panel, n)
    local left, top, width, height = LXEM.viewport(n)
    local key = left .. ":" .. top .. ":" .. width .. ":" .. height
    local before = panel.lxemViewport
    panel.lxemViewport = key
    return before ~= nil and before ~= key
end

-- =====================================================================
-- Un panel por jugador y por tipo
-- =====================================================================

LXEM.panels = LXEM.panels or {}

function LXEM.panel(kind, n)
    local byPlayer = LXEM.panels[kind]
    return byPlayer and byPlayer[LXEM.num(n)] or nil
end

function LXEM.setPanel(kind, n, panel)
    LXEM.panels[kind] = LXEM.panels[kind] or {}
    LXEM.panels[kind][LXEM.num(n)] = panel
end

-- Olvida ese panel solo si sigue siendo el registrado (no el que lo reemplazo).
function LXEM.dropPanel(kind, n, panel)
    if LXEM.panel(kind, n) == panel then LXEM.setPanel(kind, n, nil) end
end

function LXEM.eachPanel(kind, callback)
    for _, panel in pairs(LXEM.snapshot(LXEM.panels[kind])) do callback(panel) end
end

-- Copia superficial: permite borrar de la tabla original mientras se recorre.
function LXEM.snapshot(source)
    local copy = {}
    for key, value in pairs(source or {}) do copy[key] = value end
    return copy
end

-- =====================================================================
-- Limitadores de frecuencia
-- =====================================================================

local lastRun = {}
function LXEM.every(key, ms)
    local now = LXEM.now()
    local last = lastRun[key]
    if last ~= nil and now >= last and now - last < ms then return false end
    lastRun[key] = now
    return true
end

-- true si ese panel tiene que recalcularse: llego estado nuevo, cambio `token` o
-- pasaron `ms`. Evita rearmar textos y tooltips en cada cuadro.
function LXEM.due(panel, key, data, ms, token)
    local now = LXEM.now()
    panel.lxemDue = panel.lxemDue or {}
    local last = panel.lxemDue[key]
    local revision = data and data._hudRevision or 0
    if last and last.data == data and last.revision == revision and last.token == token
        and now >= last.at and now - last.at < ms then return false end
    panel.lxemDue[key] = { at = now, data = data, revision = revision, token = token }
    return true
end

-- =====================================================================
-- Mando: foco, boton B, listas y dialogos
-- =====================================================================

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
local lastViewport = {}
function LXEM.tendWindows(windows, dismiss)
    if not LXEM.every("tendWindows", 250) then return end
    local changed, newest = {}, {}
    for _, entry in ipairs(LXEM.locals()) do
        local left, top, width, height = LXEM.viewport(entry.num)
        local key = left .. ":" .. top .. ":" .. width .. ":" .. height
        changed[entry.num] = lastViewport[entry.num] ~= nil and lastViewport[entry.num] ~= key
        lastViewport[entry.num] = key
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

-- =====================================================================
-- HUD: uno por jugador
-- =====================================================================

LXEM.hudNum = LXEM.hudNum or 0         -- jugador del HUD que se esta procesando
LXEM.hudMinimized = LXEM.hudMinimized or {}

-- Con mando los botones del HUD no se pueden apretar (ni el de achicarlo): se ocultan y el HUD
-- queda chico, tambien jugando solo. Todo se maneja desde el menu contextual o el de la cruceta.
function LXEM.hudCompact(n)
    return LXEM.options.compactHud ~= false and LXEM.hasPad(n)
end

-- Menu contextual propio: en pantalla dividida o con mando. Solo con raton queda el original.
function LXEM.menuWanted(n)
    return LXEM.options.contextMenu ~= false and (LXEM.split() or LXEM.hasPad(n))
end

-- El HUD achicado queda asi la proxima vez que se cargue la partida.
function LXEM.saveHud(n, minimized)
    n = LXEM.num(n)
    LXEM.hudMinimized[n] = minimized == true
    local player = LXEM.player(n)
    if player then player:getModData().LXEM_hudMinimized = minimized == true or nil end
end

local function loadHud(n)
    local player = LXEM.player(n)
    if player and LXEM.hudMinimized[n] == nil then
        LXEM.hudMinimized[n] = player:getModData().LXEM_hudMinimized == true
    end
end

function LXEM.hudWidth(n, expanded)
    return LXEM.hudCompact(n) and math.min(400, expanded) or expanded
end

function LXEM.hudHint(n, data, line)
    local config = ExtractionMode.Config
    local health = tonumber(data.lxemHeli)
    if health and health < 100 and data.isParticipant == true
        and (data.state == config.STATE_EXTRACTING or data.state == config.STATE_BOARDING) then
        return LXEM.text("UI_LXEM_hud_heli", "HELICOPTER UNDER FIRE: %1", health .. "%")
    end
    local own = LXEM.escape.hint(n, data) or line == "" and LXEM.road.hint(n)
    if own then return own end
    if line ~= "" or not LXEM.hudCompact(n) then return line end
    if data.state ~= config.STATE_HIDEOUT and data.state ~= config.STATE_COUNTDOWN then return line end
    return LXEM.text("UI_LXEM_hud_hint", "X OR D-PAD RIGHT: EXTRACTION MODE MENU")
end

function LXEM.hudPosition(n, miniMap, width, height, gap, inset, fallback, margin)
    local left, top, sw, sh = LXEM.viewport(n)
    local x, y
    if miniMap then
        x = miniMap:getX() - width - gap
        y = miniMap:getBottom() - height - inset
        if x < left and LXEM.split() then
            -- No entra al costado en media pantalla: va arriba del minimapa.
            x = left + sw - width - margin
            y = miniMap:getY() - height - margin
        end
    else
        x = left + sw - width - fallback - gap - margin
        y = top + sh - height - inset - margin
        if x < left and LXEM.split() then
            -- Reserva el lugar del minimapa, o el de la barra rapida si no hay minimapa.
            local allowed = ISMiniMap and ISMiniMap.IsAllowed and ISMiniMap.IsAllowed()
            x = left + sw - width - margin
            y = top + sh - height - margin - (allowed and fallback or 90)
        end
    end
    x = math.max(left, math.min(left + math.max(0, sw - width), math.floor(x)))
    y = math.max(top, math.min(top + math.max(0, sh - height), math.floor(y)))
    return x, y
end

-- Si la pantalla se dividio (o volvio a ser una) reubica el HUD; si no, solo lo
-- mantiene dentro de la mitad de su jugador.
function LXEM.hudSettle(hud, place)
    local n = hud.playerNum or 0
    if LXEM.viewportChanged(hud, n) then
        local data = getPlayerData and getPlayerData(n)
        local x, y = place(data and data.miniMap, hud.width, hud.height)
        hud:setX(x)
        hud:setY(y)
    end
    hud:stayOnSplitScreen(n)
end

-- Crea los HUD que falten. HUDInstance sigue siendo el del jugador 1, por si otro mod
-- lo consulta.
function LXEM.ensureHuds(create)
    ExtractionMode.HUDInstances = ExtractionMode.HUDInstances or {}
    local huds = ExtractionMode.HUDInstances
    if huds[0] == nil then
        loadHud(0)
        huds[0] = create(0)
    end
    for _, entry in ipairs(LXEM.locals()) do
        if huds[entry.num] == nil then
            loadHud(entry.num)
            huds[entry.num] = create(entry.num)
        end
    end
    ExtractionMode.HUDInstance = huds[0]
    ExtractionMode.UIVisibility.updateHUD()
    return huds[0]
end

function LXEM.updateHuds(canOpen)
    local allowed = not ISUIHandler or ISUIHandler.allUIVisible ~= false
    for n, hud in pairs(ExtractionMode.HUDInstances or {}) do
        local visible = allowed and canOpen(n) == true
        if hud:isVisible() ~= visible then hud:setVisible(visible) end
    end
end

function LXEM.toggleHud(n)
    local hud = ExtractionMode.HUDInstances and ExtractionMode.HUDInstances[LXEM.num(n)]
    if hud then hud:onToggleMinimized() end
end

-- =====================================================================
-- Sonido: hay una sola salida de audio para los dos
-- =====================================================================

-- Estado del primer jugador local que esta en la raid. El original miraba siempre al 1:
-- si el 1 ya habia salido, el otro se quedaba sin el sonido ni la sombra del helicoptero.
function LXEM.raidState()
    for _, entry in ipairs(LXEM.locals()) do
        local data = LXEM.state(entry.num)
        if data.isParticipant == true and not entry.player:isDead() then return data end
    end
    return ExtractionMode.ClientState or {}
end

-- Otro jugador local que sigue en plena extraccion y tiene que seguir oyendo la musica.
function LXEM.musicHeir(player)
    local config = ExtractionMode.Config
    for _, entry in ipairs(LXEM.locals()) do
        local data = LXEM.state(entry.num)
        if entry.player ~= player and not entry.player:isDead() and data.isParticipant == true
            and (data.state == config.STATE_EXTRACTING or data.state == config.STATE_BOARDING) then
            return entry.player
        end
    end
    return nil
end

-- Volumen segun el jugador local mas cercano a la zona, no segun quien recibio el aviso.
function LXEM.musicFactor(audio, factor)
    local best = factor(audio)
    for _, entry in ipairs(LXEM.locals()) do
        if entry.player ~= audio.player and LXEM.state(entry.num).isParticipant == true then
            best = math.max(best, factor({ player = entry.player, site = audio.site }))
        end
    end
    return best
end

-- =====================================================================
-- Volver a la raid en curso (coop de sillon)
-- =====================================================================

-- Lado autoridad. Offline toda la pareja comparte una sola raid, asi que quien salio
-- antes, murio y fue rescatado o entro tarde quedaba encerrado en el refugio, sin
-- poder hacer nada, hasta que el otro terminara. Usa la misma insercion tardia que el
-- original ya ofrece a las facciones en un servidor.
function LXEM.rejoinOpen(data, username, player, runtime, threats)
    if LXEM.options.couchRejoin == false or not LXEM.offline() or not LXEM.split() then return false end
    if player == nil or player:isDead() or not runtime.isJoinableRaid(data) then return false end
    if data.participants[username] == true then return false end
    if (data.lateJoinPending or {})[username] ~= nil then return false end
    if (data.deathRescuePending or {})[username] ~= nil then return false end
    if (data.returnPending or {})[username] ~= nil then return false end
    if player:getVehicle() ~= nil then return false end
    return threats.playerInsideHideoutCell(player) == true
end

-- Lado autoridad: otra bengala para quien se quedo sin una cargada. No regala nada nuevo (cada zona
-- ya tiene una en el centro), solo ahorra el viaje.
function LXEM.requestFlare(data, player, username, flares, runtime)
    if data.state ~= ExtractionMode.Config.STATE_RAID or data.participants[username] ~= true
        or player:isDead() or LXEM.noPickup(data) then return false end
    flares.giveFlare(player)
    runtime.deliverLocalized(player, "Announcement", "UI_LXEM_msg_flare", "You have a loaded flare gun.")
    return true
end

-- Por que no va a venir un helicoptero, o nil: clave y texto del aviso.
function LXEM.noPickup(data)
    if data.lxemGrounded == true then
        return "UI_LXEM_msg_no_heli", "No other helicopter is coming today. Go back to the hideout."
    elseif LXEM.road.supplying(data) then
        return "UI_LXEM_msg_supply_heli", "No helicopter comes to a supply run. Walk or drive back to the hideout."
    end
    return nil
end

-- Lado interfaz: lo que la autoridad publico en el estado de ese jugador.
function LXEM.canRejoin(data)
    return data.lxemCanRejoin == true and data.lateJoinPendingSelf ~= true
end

-- =====================================================================
-- Textos
-- =====================================================================

-- El juego reemplaza %1, %2... con los argumentos y registra un error si faltan: siempre se pasan.
function LXEM.text(key, fallback, ...)
    local values = { ... }
    for index = 1, #values do values[index] = tostring(values[index]) end
    local translated = getTextOrNull and getTextOrNull(key, unpack(values)) or nil
    if translated then return translated end
    for index, value in ipairs(values) do
        fallback = string.gsub(fallback, "%%" .. index, function() return value end)
    end
    return fallback
end

-- Rumbo en el mapa: x crece al este, y crece al sur. Devuelve la clave del texto y su reemplazo.
local COMPASS = { { "e", "east" }, { "se", "southeast" }, { "s", "south" }, { "sw", "southwest" },
    { "w", "west" }, { "nw", "northwest" }, { "n", "north" }, { "ne", "northeast" } }
function LXEM.heading(dx, dy)
    local sector = math.floor(math.atan2(dy, dx) / (math.pi / 4) + 0.5)
    local entry = COMPASS[(sector + 8) % 8 + 1]
    return "UI_LXEM_dir_" .. entry[1], entry[2]
end

require "LXEM_War"
require "LXEM_Road"
require "LXEM_Escape"

return LXEM
