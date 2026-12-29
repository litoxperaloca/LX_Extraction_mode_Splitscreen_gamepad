--[[
    LX_Extraction_mode_Splitscreen_gamepad - nucleo (global LXEM)

    Los archivos de este mod que viven en la MISMA ruta que uno de Extraction Mode leen el ORIGINAL
    instalado, le aplican reemplazos literales verificados y lo ejecutan en memoria (LXEM_Patch).
    Nada del autor se redistribuye ni se pisa en disco.

    Los helpers van en esta tabla y no como "local" nuevos en los archivos parcheados: Authority.lua
    ya esta en el limite de 200 locales de Lua. Cada tema tiene su archivo:
      LXEM_Rules    reglas de la partida (refugio, bandidos, victoria)
      LXEM_Perf     casillas, zombis y busquedas: menos trabajo repetido
      LXEM_Pad      mando: foco, boton B, listas
      LXEM_Panels   una ventana por jugador: registro, posicion, dialogos
      LXEM_Hud      un HUD por jugador
      LXEM_Sound    musica y helicoptero para quien sigue en la incursion
      LXEM_Couch    volver a la incursion, otra bengala
      LXEM_War / LXEM_Road / LXEM_Escape   bandidos, refugio en el mapa, victoria en helicoptero
      LXEM_Base / LXEM_Siege / LXEM_Civil  refugio real, ataques al refugio, civiles que se unen
    Aca queda lo que usan todos: jugadores, pantalla, limitadores y textos.
]]

LXEM = LXEM or {}
-- Valores por defecto; LXEM_Options.lua los pisa con lo que elija el jugador.
LXEM.options = LXEM.options or { compactHud = true, couchRejoin = true, contextMenu = true, partnerArrow = true,
    raidBandits = true, banditsHeli = true, mapHideout = true, heliWins = true, biteCheck = true, deathCloses = false, sieges = true, civilians = true,
    realHideout = false, raidMode = 1 }

require("LXEM_Patch").install(LXEM, require("LXEM_Target"), "Load")

-- true si ese parche de shared/ExtractionMode/<file>.lua quedo puesto. El refugio en el mapa, la pelea por
-- el helicoptero y la victoria se reparten en varios archivos: si una actualizacion del original deja
-- afuera uno de los que los sostienen, la funcion no se ofrece en vez de andar a medias.
local placed = {}
function LXEM.patched(file, id)
    local set = placed[file]
    if set == nil then
        local report = LXEM.report["media/lua/shared/ExtractionMode/" .. file .. ".lua"]
        if report == nil then return true end -- todavia no se cargo
        set = {}
        for _, name in ipairs(report.applied) do set[name] = true end
        placed[file] = set
    end
    return set[id] == true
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
    return getNumActivePlayers ~= nil and (tonumber(getNumActivePlayers()) or 0) > 1
end

local function playerNum(player) return tonumber(player:getPlayerNum()) or 0 end

-- Acepta numero, IsoPlayer o nil (= jugador 1).
function LXEM.num(playerOrNumber)
    if type(playerOrNumber) == "number" then return playerOrNumber end
    if playerOrNumber == nil then return 0 end
    local ok, number = pcall(playerNum, playerOrNumber)
    return ok and math.max(0, number) or 0
end

function LXEM.player(n)
    n = LXEM.num(n)
    if getSpecificPlayer then return getSpecificPlayer(n) end
    return n == 0 and getPlayer and getPlayer() or nil
end

-- Lista { num =, player = } de los jugadores de esta maquina (vivos o no). Se pide en cada tick, asi
-- que es siempre la misma tabla: sirve para recorrerla en el momento, no para guardarla.
local couch, seats = {}, {}
function LXEM.locals()
    local count = 0
    for n = 0, 3 do
        local player = LXEM.player(n)
        if player ~= nil then
            count = count + 1
            seats[n] = seats[n] or { num = n }
            seats[n].player = player
            couch[count] = seats[n]
        end
    end
    for index = #couch, count + 1, -1 do couch[index] = nil end
    return couch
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

local function readViewport(n)
    return getPlayerScreenLeft(n), getPlayerScreenTop(n), getPlayerScreenWidth(n), getPlayerScreenHeight(n)
end

function LXEM.viewport(n)
    local ok, left, top, width, height = pcall(readViewport, LXEM.num(n))
    if not ok or not width or width <= 0 or not height or height <= 0 then
        return 0, 0, getCore():getScreenWidth(), getCore():getScreenHeight()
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

local function sector(dx, dy)
    return (math.floor(math.atan2(dy, dx) / (math.pi / 4) + 0.5) + 8) % 8 + 1
end

function LXEM.heading(dx, dy)
    local entry = COMPASS[sector(dx, dy)]
    return "UI_LXEM_dir_" .. entry[1], entry[2]
end

-- El mismo rumbo abreviado: "NE". La clave tiene los ocho, en el orden de COMPASS.
function LXEM.headingShort(dx, dy)
    local wanted, index = sector(dx, dy), 0
    for name in string.gmatch(LXEM.text("UI_LXEM_dirs_short", "E SE S SW W NW N NE"), "%S+") do
        index = index + 1
        if index == wanted then return name end
    end
    return ""
end

for _, name in ipairs({ "Rules", "Perf", "Pad", "Panels", "Hud", "Sound", "Couch", "War", "Road", "Escape", "Base", "Siege", "Civil" }) do
    require("LXEM_" .. name)
end

return LXEM
