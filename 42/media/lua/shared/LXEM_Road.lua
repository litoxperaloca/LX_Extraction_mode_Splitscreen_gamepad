--[[
    LX_Extraction_mode_Splitscreen_gamepad - refugio con puerta en el mapa y viaje a mano.

    El interior del refugio es una celda dibujada fuera del mapa de Knox y no se puede mudar sin
    romper el garage. Lo que se agrega es su EDIFICIO: el deposito de la constructora de Fallas
    Lake, el pueblo mas centrico, sobre Lakehead Dr. Tiene portones y puerta a la calle.

      - Salir es aparecer frente a ese edificio, a pie o en auto, y viajar hasta el pueblo elegido.
      - Se vuelve a mano: entrando al edificio (o parado en su puerta; en auto, frente al porton).
        Salir de la zona de incursion no devuelve a nadie. Morir si, con la regla de siempre.
      - No se cobra la nafta fija del original: se gasta manejando.

    Free Roam: se recorre el mapa entero desde el edificio, con o sin destino elegido. Las hordas
    periodicas corren desde que se sale. No hay helicoptero en Fallas Lake (quedaria en la puerta).

    Incursiones normales: mientras se viaja la incursion "no empezo", la horda y los bandidos
    arrancan cuando alguien entra al pueblo y volver sin haber llegado no cuenta. "Salir a
    abastecer" es salir sin destino: sin horda, sin bandidos y sin helicoptero.

    Todo lo demas (participantes, garage, cierre, guardado) es el circuito del original.
    Solo sin servidor y con refugio compartido.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final
LXEM.road = LXEM.road or {}
local R = LXEM.road

-- Posiciones verificadas contra las casillas del mapa del juego (asfalto libre).
R.DOOR = { x = 7484, y = 8374, z = 0 }                 -- frente al porton (7483-7485, 8377)
R.CAR = { x = 7472, y = 8371, z = 0, angleY = -90 }    -- sobre la calle, mirando al centro del pueblo
R.BUILDING = { minX = 7462, minY = 8377, maxX = 7488, maxY = 8391 }
R.FOOT_RADIUS = 4
R.CAR_RADIUS = 10
-- Cuanto hay que alejarse antes de que el edificio sirva para volver (el auto sale a 12 de la puerta).
R.FOOT_AWAY = 8
R.CAR_AWAY = 20

R.SUPPLY = "lxem_supply" -- destino ficticio para salir sin elegir pueblo
R.HOME_TOWN = "fallas_lake"

local function config() return ExtractionMode.Config end

local function near(position, radius)
    local x, y = position and tonumber(position.x), position and tonumber(position.y)
    if x == nil or y == nil then return false end
    local dx, dy = x - R.DOOR.x, y - R.DOOR.y
    return dx * dx + dy * dy <= radius * radius
end

local function inBuilding(position)
    local x, y, b = position and tonumber(position.x), position and tonumber(position.y), R.BUILDING
    return x ~= nil and y ~= nil and x >= b.minX and x < b.maxX and y >= b.minY and y < b.maxY
end

local function atHome(position)
    return near(position, R.FOOT_RADIUS) or inBuilding(position)
end

-- =====================================================================
-- Estado
-- =====================================================================

-- Vale para la proxima salida; la salida en curso recuerda con que regla empezo.
function R.wanted()
    if LXEM.base.on() then return true end -- el refugio real es ese edificio
    if LXEM.rule("mapHideout") == false or not LXEM.offline() or not LXEM.patched("Authority", "camino_salida")
        or not LXEM.patched("Config", "viajando_todo_el_mapa_vale") then return false end
    local hideouts = ExtractionMode.Hideouts
    return not (hideouts and hideouts.isShared and not hideouts.isShared())
end

-- Modo de incursion: el de la partida, o el que se elija en las reglas para no tener que empezar otra.
function R.raidMode(saved)
    local chosen = tonumber(LXEM.rule("raidMode")) or 1
    if chosen == 1 or not LXEM.offline() then return saved end
    return chosen - 1
end

function R.on(data)
    return type(data) == "table" and type(data.lxemRoad) == "table"
end

function R.travelling(data)
    return R.on(data) and data.lxemRoad.arrived ~= true
end

-- Salio sin elegir pueblo.
function R.aimless(data)
    return type(data) == "table" and data.selectedTownKey == R.SUPPLY
end

-- Sin pueblo y en modo normal: no hay incursion, solo juntar cosas.
function R.supplying(data)
    return R.aimless(data) and not config().isFreeRoam(data)
end

-- =====================================================================
-- Salir sin destino
-- =====================================================================

-- Se puede salir sin elegir pueblo?
function R.supplyOpen()
    return R.wanted() and LXEM.patched("Authority", "comandos_propios") and LXEM.patched("Config", "destino_abastecer")
        and LXEM.patched("Logistics", "abastecer_siempre_disponible")
end

-- El circuito del original necesita un pueblo elegido. Este usa los puntos de Fallas Lake pero con
-- clave propia: no gasta el destino, no cuenta para misiones ni para el refresco de botin.
function R.supplyTown()
    local base = config().defaultTown(R.HOME_TOWN)
    if base == nil then return nil end
    if R.supply == nil then
        R.supply = {}
        for key, value in pairs(base) do R.supply[key] = value end
        R.supply.key, R.supply.customName = R.SUPPLY, true
    end
    R.supply.name = config().isFreeRoam() and LXEM.text("UI_LXEM_roam_name", "Free Roam")
        or LXEM.text("UI_LXEM_supply_name", "Supply run")
    return R.supply
end

function R.townAvailable(key)
    return key == R.SUPPLY and R.wanted()
end

-- El menu no ofrece salir cuando no se puede, pero entre que se abre y se elige cambian las cosas (el
-- otro jugador salio, se apago la regla): siempre se dice por que no.
function R.startSupply(data, player, username, runtime)
    if not R.wanted() then
        runtime.deliverLocalized(player, "Error", "UI_LXEM_err_supply_off",
            "The hideout on the map is off in this save.")
        return false
    elseif data.state == config().STATE_COUNTDOWN then
        runtime.deliverLocalized(player, "Error", "IGUI_ExtractionMode_Error_DestinationLocked",
            "The destination cannot be changed after deployment begins.")
        return false
    elseif data.state ~= config().STATE_HIDEOUT then
        runtime.deliverLocalized(player, "Error", "UI_LXEM_err_supply_out",
            "Someone is already out. Wait until they come back.")
        return false
    end
    -- De aca en mas los rechazos los avisa el original (fuera del refugio, camino cortado, auto sin chofer...).
    runtime.handleSelectTownCommand(data, player, username, { townKey = R.SUPPLY })
    if data.selectedTownKey ~= R.SUPPLY then return false end
    runtime.handleSetReadyCommand(data, player, username, { ready = true })
    return true
end

-- En Free Roam hay un helicoptero por pueblo principal. El de Fallas Lake queda a la vuelta del
-- refugio: la partida se ganaria sin salir del barrio.
function R.skipSite(key)
    return key == R.HOME_TOWN and R.wanted()
end

-- Lo que se muestra: sin incursion no hay limite ni helicoptero, y tras un derribo no viene otro.
function R.shownBounds(data, bounds)
    if R.supplying(data) then return nil end
    return bounds
end

function R.shownSites(data, sites)
    if R.supplying(data) or data.lxemGrounded == true then return {} end
    return sites
end

-- =====================================================================
-- Salida
-- =====================================================================

function R.start(byCar)
    local from = byCar and R.CAR or R.DOOR
    -- landValidated: el original correria el punto hasta 48 casillas para buscar un claro.
    return { x = from.x, y = from.y, z = from.z, angleY = from.angleY, landValidated = true,
        dedicatedVehicleInsertion = byCar == true }
end

function R.depart(data, spawn, byCar, admin)
    data.lxemRoad, data.lxemGrounded = nil, nil
    if admin or data.transportDeployment ~= nil or not R.wanted() then return spawn end
    -- En Free Roam no hay "llegada": todo corre desde que se sale.
    data.lxemRoad = { arrived = config().isFreeRoam(), away = {}, entered = {} }
    return R.start(byCar)
end

-- Quien vuelve a entrar a una incursion en curso tambien sale por la puerta.
function R.lateStart(data, byCar)
    return R.on(data) and R.start(byCar) or nil
end

-- Un camino cortado impide sacar el auto del refugio, pero el que llego manejando hasta la puerta entra.
function R.rules(data)
    if R.on(data) then data.vehiclesBlocked = false end
end

function R.fuel(required)
    return R.wanted() and 0 or required
end

function R.returnFuel(data, stored)
    if R.on(data) then return 0 end
    return stored
end

-- Distancia al limite del pueblo (0 si esta adentro) y direccion a su centro.
function R.toTown(key, x, y)
    local bounds = config().raidBounds(key)
    if bounds == nil then return nil end
    local ex = math.max(bounds.minX - x, 0, x - bounds.maxX)
    local ey = math.max(bounds.minY - y, 0, y - bounds.maxY)
    local cx, cy = (bounds.minX + bounds.maxX) / 2, (bounds.minY + bounds.maxY) / 2
    return math.floor(math.sqrt(ex * ex + ey * ey)), cx - x, cy - y, math.floor(cx), math.floor(cy)
end

-- Reemplaza al "empezo la incursion" del original, que se da al llegar.
function R.announce(data)
    if not R.on(data) then return false end
    local runtime, options = ExtractionMode.RaidRuntime, { participantsOnly = true, extendedHalo = true }
    if config().isFreeRoam(data) then
        options.audioCue = "raid_start"
        local hours = tonumber(data.freeRoamHordeIntervalHours)
        if hours then
            runtime.announceLocalized("UI_LXEM_road_free",
                "Go wherever you want. A major horde comes every " .. hours .. " in-game hours. To return, get into this building.",
                { tostring(hours) }, options)
        else
            runtime.announceLocalized("UI_LXEM_road_free_calm",
                "Go wherever you want. To return, get into this building.", {}, options)
        end
        return true
    end
    if not R.travelling(data) then return false end
    if R.supplying(data) then
        runtime.announceLocalized("UI_LXEM_road_supply",
            "Supply run: bring what you find back into this building.", {}, options)
        return true
    end
    local town = config().town(data.selectedTownKey) or {}
    local distance, dx, dy = R.toTown(data.selectedTownKey, R.DOOR.x, R.DOOR.y)
    if (distance or 0) == 0 then return true end -- la incursion es en el mismo pueblo: arranca enseguida
    local heading, fallback = LXEM.heading(dx, dy)
    runtime.announceLocalized("UI_LXEM_road_depart",
        "You left the hideout. " .. tostring(town.name) .. " is " .. distance .. " m " .. fallback .. ".",
        { { key = "IGUI_ExtractionMode_Town_" .. tostring(data.selectedTownKey), fallback = tostring(town.name) },
            tostring(distance), { key = heading, fallback = fallback } }, options)
    return true
end

-- =====================================================================
-- Viaje y regreso (autoridad, una vez por segundo)
-- =====================================================================

function R.tick(data, online)
    if not R.on(data) then return false end
    local road, threats = data.lxemRoad, ExtractionMode.RaidThreatAuthority
    local arriving, aimless, reached = data.lateJoinPending or {}, R.aimless(data), false
    for username, player in pairs(online) do
        if data.participants[username] ~= true then
            road.away[username], road.entered[username] = nil, nil
        elseif arriving[username] == nil and not player:isDead() and not threats.playerInsideHideoutCell(player) then
            local position = ExtractionMode.ModCompatibility.playerPosition(player)
            local limit = player:getVehicle() and R.CAR_AWAY or R.FOOT_AWAY
            if position and not near(position, limit) then road.away[username] = true end
            if position and not aimless and config().pointInsideRaidBounds(data.selectedTownKey, position) then
                road.entered[username], reached = true, true
            end
        end
    end
    if road.arrived == true or not reached then return false end
    road.arrived = true
    local runtime = ExtractionMode.RaidRuntime
    if runtime.lxemAnnounceRaid == nil then return true end -- sin esos parches la incursion ya empezo al salir
    ExtractionMode.LocationRefresh.started(data)
    runtime.initializeRaidThreatSchedule(data)
    runtime.lxemAnnounceRaid(data)
    return true
end

-- Ese jugador, a pie, esta donde termina su salida?
function R.leaves(data, username, position)
    if not R.on(data) then return not config().pointInsideRaidBounds(data.selectedTownKey, position) end
    return data.lxemRoad.away[username] == true and atHome(position)
end

function R.carLeaves(data, vehicle, position)
    if R.on(data) and LXEM.base.on() then return false end -- el auto queda en la calle y se entra caminando
    if not R.on(data) then return not config().pointInsideRaidBounds(data.selectedTownKey, position) end
    if not near(position, R.CAR_RADIUS) and not inBuilding(position) then return false end
    local seated = false
    for _, player in ipairs(ExtractionMode.Util.players()) do
        local username = ExtractionMode.Util.username(player)
        if data.participants[username] == true and player:getVehicle() == vehicle then
            if data.lxemRoad.away[username] == true then return true end
            seated = true
        end
    end
    return not seated -- sin nadie adentro es el auto de un regreso que ya esta en marcha
end

-- Irse sin haber pisado el pueblo no cumple las misiones de visitarlo y volver.
function R.visited(data, player)
    return not R.on(data) or data.lxemRoad.entered[ExtractionMode.Util.username(player)] == true
end

function R.doorPayload(data, payload)
    if not R.on(data) then return nil end
    return payload("UI_LXEM_road_door", "Going into the hideout: stay here 5 s", {})
end

function R.backKey(data)
    return R.on(data) and "UI_LXEM_road_back" or nil
end

function R.snapshot(data, username)
    if not R.on(data) then return nil end
    return { x = R.DOOR.x, y = R.DOOR.y, z = R.DOOR.z, entered = data.lxemRoad.entered[username] == true,
        travelling = R.travelling(data), supply = R.supplying(data), aimless = R.aimless(data) }
end

-- =====================================================================
-- Interfaz: distancia en el HUD, marca en los mapas y flecha por jugador
-- =====================================================================

R.guide = R.guide or {} -- quien pidio la flecha para volver

local function traveller(n)
    local data = LXEM.state(n)
    if data.isParticipant == true and type(data.lxemRoad) == "table" and LXEM.inRaid(data) then return data end
    return nil
end

function R.toDoor(player)
    local dx, dy = R.DOOR.x - player:getX(), R.DOOR.y - player:getY()
    return math.floor(math.sqrt(dx * dx + dy * dy)), dx, dy
end

-- Ese jugador solo puede volver (abastecimiento o helicoptero derribado) o pidio que lo guien.
function R.homeward(n, data)
    return data.lxemGrounded == true or data.lxemRoad.supply == true or R.guide[n] == true
end

-- Titulo del HUD mientras no hay incursion: el original pondria "horda sin horario".
function R.title(data)
    local road = data.lxemRoad
    if type(road) ~= "table" or not road.travelling then return nil end
    return road.supply and LXEM.text("UI_LXEM_road_title_supply", "OUT FOR SUPPLIES")
        or LXEM.text("UI_LXEM_road_title", "TRAVELLING")
end

-- Texto del viaje para ese jugador, o nil si ya llego.
function R.hint(n)
    local data, player = traveller(n), LXEM.player(n)
    if data == nil or player == nil then return nil end
    if R.homeward(n, data) or data.lxemRoad.aimless then
        local distance, dx, dy = R.toDoor(player)
        local key, fallback = LXEM.heading(dx, dy)
        return LXEM.text("UI_LXEM_road_hint_home", "HIDEOUT: %1 m %2", distance, LXEM.text(key, fallback))
    end
    if data.lxemRoad.entered then return nil end
    local distance, dx, dy = R.toTown(data.selectedTownKey, player:getX(), player:getY())
    if distance == nil then return nil end
    local key, fallback = LXEM.heading(dx, dy)
    return LXEM.text("UI_LXEM_road_hint", "ON THE ROAD: %1, %2 m %3",
        config().townDisplayName(data.selectedTownKey, data.selectedTownName), distance, LXEM.text(key, fallback))
end

function R.drawMap(overlay, data)
    local door = data.lxemRoad
    if type(door) ~= "table" then return end
    local x = overlay.map.mapAPI:worldToUIX(door.x, door.y)
    local y = overlay.map.mapAPI:worldToUIY(door.x, door.y)
    local half = overlay.isMiniMap == true and 12 or 16
    if overlay.isMiniMap == true and (x < -half or x > overlay.width + half
        or y < -half or y > overlay.height + half) then return end
    overlay:drawRect(x - half, y - half, half * 2, half * 2, 0.94, 0.02, 0.02, 0.02)
    overlay:drawRectBorder(x - half - 1, y - half - 1, half * 2 + 2, half * 2 + 2, 1, 0.3, 0.9, 0.4)
    overlay:drawTextCentre(LXEM.text("UI_LXEM_road_badge", "H"), x, y - 7, 0.6, 1, 0.65, 1, UIFont.Small)
end

local arrows, circle = {}, nil

local function dropArrow(n)
    local arrow = arrows[n]
    arrows[n] = nil
    if arrow then pcall(function() arrow.marker:remove() end) end
end

local function dropCircle()
    local marker = circle
    circle = nil
    if marker then pcall(function() marker:remove() end) end
end

function R.clearMarkers()
    for n in pairs(LXEM.snapshot(arrows)) do dropArrow(n) end
    dropCircle()
    R.guide = {}
end

-- A donde apunta la flecha de ese jugador: al pueblo hasta que llega, o a la puerta si le toca volver.
function R.arrowTarget(n)
    local data, player = traveller(n), LXEM.player(n)
    if data == nil or player == nil or player:isDead() then return nil end
    if R.homeward(n, data) then
        if R.toDoor(player) > 15 then return R.DOOR.x, R.DOOR.y end
        return nil
    end
    if data.lxemRoad.entered or data.lxemRoad.aimless then return nil end
    local _, _, _, x, y = R.toTown(data.selectedTownKey, player:getX(), player:getY())
    return x, y
end

function R.updateMarkers()
    if not LXEM.every("roadMarkers", 250) then return end
    local onRoad, seen = false, {}
    for _, entry in ipairs(LXEM.locals()) do
        local n = entry.num
        seen[n] = true
        if traveller(n) then onRoad = true else R.guide[n] = nil end
        local x, y = R.arrowTarget(n)
        local current = arrows[n]
        if current and (current.x ~= x or current.y ~= y or current.player ~= entry.player) then
            dropArrow(n)
            current = nil
        end
        if x and current == nil then
            local ok, marker = pcall(function()
                return getWorldMarkers():addDirectionArrow(entry.player, x, y, 0, nil, 0.3, 0.9, 0.4, 1.0)
            end)
            if ok and marker then arrows[n] = { marker = marker, x = x, y = y, player = entry.player } end
        end
    end
    for n in pairs(LXEM.snapshot(arrows)) do if not seen[n] then dropArrow(n) end end
    local square = onRoad and getCell() and getCell():getGridSquare(R.DOOR.x, R.DOOR.y, R.DOOR.z) or nil
    if square == nil then
        dropCircle()
    elseif circle == nil then
        local ok, marker = pcall(function()
            local made = getWorldMarkers():addGridSquareMarker(square, 0.3, 0.9, 0.4, true, R.FOOT_RADIUS)
            made:setScaleCircleTexture(true)
            return made
        end)
        if ok then circle = marker end
    end
end

if Events and not R.registered and not (isServer and isServer()) then
    R.registered = true
    Events.OnTick.Add(R.updateMarkers)
    Events.OnMainMenuEnter.Add(R.clearMarkers)
end

return R
