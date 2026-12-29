--[[
    LX_Extraction_mode_Splitscreen_gamepad - un HUD por jugador, en su mitad.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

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

-- El HUD de ese jugador. Si los parches del HUD no encajaron queda el unico del original, del jugador 1.
function LXEM.hud(n)
    n = LXEM.num(n)
    local huds = ExtractionMode.HUDInstances
    if huds then return huds[n] end
    return n == 0 and ExtractionMode.HUDInstance or nil
end

function LXEM.updateHuds(canOpen)
    local allowed = not ISUIHandler or ISUIHandler.allUIVisible ~= false
    for n = 0, 3 do
        local hud = LXEM.hud(n)
        local visible = hud ~= nil and allowed and canOpen(n) == true
        if hud and hud:isVisible() ~= visible then hud:setVisible(visible) end
    end
end

function LXEM.toggleHud(n)
    local hud = LXEM.hud(n)
    if hud then hud:onToggleMinimized() end
end

return LXEM
