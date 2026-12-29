--[[
    LX_Extraction_mode_Splitscreen_gamepad - irse en el helicoptero termina la partida.

      - Quien sube espera arriba, a oscuras, hasta que el helicoptero despega: cuando subieron todos o
        cuando se acaba el tiempo. Recien ahi se decide. Los que subieron ganan; de los que no, se avisa.
      - Si lo derriban antes, los que estaban arriba vuelven a la zona y ese dia no viene otro: hay que
        volver al refugio a mano.
      - Con una mordida el piloto no deja subir, salvo que se lleven 2 antibioticos encima.

    La partida no se borra ni se bloquea: el cartel deja salir al menu o seguir jugando.
    Solo sin servidor.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final
LXEM.escape = LXEM.escape or {}
local E = LXEM.escape

E.ANTIBIOTICS = 2

function E.on()
    return LXEM.rule("heliWins") ~= false and LXEM.offline() and LXEM.patched("Authority", "escape_espera_arriba")
end

-- =====================================================================
-- Mordidas
-- =====================================================================

function E.antibiotics(player)
    local inventory = player:getInventory()
    local loose = tonumber(inventory:getCountTypeRecurse("Base.Antibiotics")) or 0
    local boxes = tonumber(inventory:getCountTypeRecurse("Base.AntibioticsBox")) or 0
    return loose + boxes * E.ANTIBIOTICS -- una caja trae de sobra
end

-- true si el piloto no lo deja subir.
function E.refused(player)
    if LXEM.rule("biteCheck") == false or not LXEM.offline() or player == nil then return false end
    if (tonumber(player:getBodyDamage():getNumPartsBitten()) or 0) <= 0 then return false end
    return E.antibiotics(player) < E.ANTIBIOTICS
end

-- =====================================================================
-- Embarque (autoridad)
-- =====================================================================

-- Lo llama la autoridad antes de completar los embarques. true = todavia no despega.
function E.hold(data, online, protections)
    local config, now = ExtractionMode.Config, ExtractionMode.Util.timerNowMs()
    if not E.on() or data.state ~= config.STATE_BOARDING then return false end
    if data.transportBoardings then for _ in pairs(data.transportBoardings) do return false end end
    local aboard, climbing, below = 0, 0, 0
    for username, player in pairs(online) do
        if data.participants[username] == true and not player:isDead() then
            local deadline = tonumber((data.boardingPending or {})[username])
            if deadline == nil then
                below = below + 1
            elseif now < deadline then
                climbing = climbing + 1
            else
                aboard = aboard + 1
                -- El original suelta la proteccion a los 15 s por si algo se traba.
                if protections[username] then protections[username].failsafeAt = now + 15000 end
            end
        end
    end
    if aboard == 0 then return false end
    return climbing > 0 or below > 0 and now < (tonumber(data.boardingEndMs) or 0)
end

function E.name(player)
    local name
    pcall(function()
        local descriptor = player:getDescriptor()
        name = descriptor:getForename() .. " " .. descriptor:getSurname()
    end)
    return name or player:getDisplayName()
end

local function row(player)
    return { num = player:getPlayerNum(), name = E.name(player),
        days = math.floor((tonumber(player:getHoursSurvived()) or 0) / 24), kills = tonumber(player:getZombieKills()) or 0 }
end

-- Despego: los que subieron ganaron.
function E.finish(data, completed)
    if #completed == 0 or not E.on() or data.state ~= ExtractionMode.Config.STATE_BOARDING then return end
    local escaped, result = {}, { escaped = {}, left = {} }
    for _, entry in ipairs(completed) do
        if entry.provider then return end
        escaped[entry.player] = true
        result.escaped[#result.escaped + 1] = row(entry.player)
    end
    for _, entry in ipairs(LXEM.locals()) do
        if not escaped[entry.player] then result.left[#result.left + 1] = row(entry.player) end
    end
    if E.show then E.show(result) end
end

-- =====================================================================
-- Avisos en el HUD de cada jugador
-- =====================================================================

function E.hint(n, data)
    local config = ExtractionMode.Config
    if data.isParticipant ~= true then return nil end
    if data.boardingPendingSelf == true and data.state == config.STATE_BOARDING and E.on() then
        return LXEM.text("UI_LXEM_escape_aboard", "ABOARD. TAKING OFF IN %1 s AT MOST", data.boardingSeconds or 0)
    end
    if (data.state == config.STATE_EXTRACTING or data.state == config.STATE_BOARDING) and E.refused(LXEM.player(n)) then
        return LXEM.text("UI_LXEM_escape_bitten", "BITTEN: YOU NEED %1 ANTIBIOTICS TO BOARD", E.ANTIBIOTICS)
    end
    return nil
end

return E
