--[[
    LX_Extraction_mode_Splitscreen_gamepad - ataques al refugio real.

    Cada tanto alguien encuentra el edificio: una horda, o un grupo de bandidos si el mod Bandits esta activo.
      - Llegan caminando desde un lado, y se avisa de cual. Los que estan lejos se enteran igual.
      - Solo pasa con alguien cerca: si toca y no hay nadie, espera a que vuelvan.
      - Los zombis siguen el ruido hasta el edificio y golpean lo que se les cruce, como siempre en el juego:
        las puertas, los portones y las ventanas se tapian o se caen.
      - La horda crece con los dias y con la cantidad de jugadores.
    El otro refugio esta fuera del mapa: ahi no puede llegar nadie.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final
LXEM.siege = LXEM.siege or {}
local S = LXEM.siege

S.FIRST_HOURS = 24                 -- la primera, despues de mudarse
S.MIN_HOURS, S.MAX_HOURS = 20, 44  -- entre una y otra
S.RETRY_HOURS = 1 / 6
S.LAST_HOURS = 3                   -- pasado esto se da por terminada
S.BANDIT_CHANCE = 35
S.RING_MIN, S.RING_MAX = 42, 56
S.NOISE_RADIUS = 75

local function hours() return ExtractionMode.Util.worldHours() end

local function between(low, high) return low + ZombRand(math.floor((high - low) * 60) + 1) / 60 end

-- Cuantos zombis: 12 y uno mas por dia sobrevivido hasta 45, por cada jugador que defiende.
function S.size(days, defenders)
    return math.min(90, math.min(45, 12 + math.floor(days)) * math.max(1, defenders))
end

local function banditsReady()
    local integration = ExtractionMode.BanditsIntegration
    local alife = ExtractionMode.ALifeIntegration
    return integration ~= nil and integration.isAvailable() and not (alife and alife.isSelected())
        and BanditServer ~= nil and BanditServer.Spawner ~= nil
end
S.banditsReady = banditsReady

-- Hasta `amount` casillas libres y al aire libre en un arco alrededor de ese rumbo.
function S.places(angle, amount)
    local cell, found, tries = getCell and getCell(), {}, 0
    if cell == nil then return found end
    while #found < amount and tries < amount * 12 do
        tries = tries + 1
        local at = angle + (ZombRand(61) - 30) * math.pi / 180
        local far = S.RING_MIN + ZombRand(S.RING_MAX - S.RING_MIN + 1)
        local x, y = math.floor(LXEM.base.POINT.x + math.cos(at) * far), math.floor(LXEM.base.POINT.y + math.sin(at) * far)
        local square = cell:getGridSquare(x, y, 0)
        if square and square:isFree(false) and ExtractionMode.Util.isSafeOutdoorLandSquare(square) then
            found[#found + 1] = { x = x, y = y, z = 0 }
        end
    end
    return found
end

local function noise()
    local p = LXEM.base.POINT
    addSound(nil, p.x, p.y, p.z, S.NOISE_RADIUS, S.NOISE_RADIUS)
end

local function lead(zombie)
    zombie:pathToLocation(LXEM.base.POINT.x, LXEM.base.POINT.y, 0)
end

local function horde(angle, amount)
    if not ExtractionMode.Util.zombiePopulationEnabled() then return 0 end
    local count = 0
    for _, place in ipairs(S.places(angle, amount)) do
        local made = addZombiesInOutfit(place.x, place.y, place.z, 1, nil, 50)
        for index = 0, made and made:size() - 1 or -1 do
            local zombie = made:get(index)
            zombie:getModData().LXEM_siege = true
            lead(zombie)
            count = count + 1
        end
    end
    if count > 0 then noise() end
    return count
end

-- Un clan hostil acorde a lo avanzado de la partida, el mismo criterio que usa el original en sus incursiones.
local function gang(angle, target)
    local runtime, integration = ExtractionMode.RaidRuntime, ExtractionMode.BanditsIntegration
    local clans = integration.metaCandidates(runtime.dataForPlayer(target), target)
    local clan = ExtractionMode.BanditProgression.pick(clans)
    if clan == nil then return 0 end
    local places = S.places(angle, math.max(2, ExtractionMode.BanditMetaEvents.groupSize(clan)))
    if #places == 0 then return 0 end
    BanditServer.Spawner.Clan(target, { cid = clan.cid, program = "Bandit", hostile = true, hostileP = true, spawnPoints = places, size = #places })
    return #places
end

-- Aviso a cada jugador segun donde este.
local function warn(key, fallback, ...)
    for _, entry in ipairs(LXEM.locals()) do
        if not entry.player:isDead() then
            ExtractionMode.RaidRuntime.deliverLocalized(entry.player, "Announcement", key, fallback, ...)
        end
    end
end

-- Empieza un ataque ahora. kind: "zombies", "bandits" o nil para sortearlo. Devuelve cuantos vienen.
function S.start(state, kind)
    local target
    for _, entry in ipairs(LXEM.locals()) do
        if target == nil and not entry.player:isDead() then target = entry.player end
    end
    if target == nil then return 0 end
    local angle = ZombRand(360) * math.pi / 180
    if kind == nil then kind = banditsReady() and ZombRand(100) < S.BANDIT_CHANCE and "bandits" or "zombies" end
    local count = 0
    if kind == "bandits" then count = gang(angle, target) end
    if count == 0 then
        kind = "zombies"
        count = horde(angle, S.size(hours() / 24, LXEM.base.defenders(LXEM.base.NEAR)))
    end
    if count == 0 then return 0 end
    state.kind, state.startedAt, state.calls = kind, hours(), 0
    local heading, name = LXEM.heading(math.cos(angle), math.sin(angle))
    if kind == "bandits" then
        warn("UI_LXEM_siege_bandits", "Bandits are coming for the hideout from the " .. name .. "!", { key = heading, fallback = name })
    else
        warn("UI_LXEM_siege_zombies", "A horde is coming for the hideout from the " .. name .. "!", { key = heading, fallback = name })
    end
    return count
end

-- Zombis de la horda que siguen vivos cerca del edificio. De paso, a los que se quedaron parados se los vuelve a guiar.
local function besiegers(guide)
    local list, alive = getCell() and getCell():getZombieList(), 0
    for index = 0, list and list:size() - 1 or -1 do
        local zombie = list:get(index)
        if zombie:hasModData() and zombie:getModData().LXEM_siege and not zombie:isDead() then
            alive = alive + 1
            if guide and zombie:getTarget() == nil and not LXEM.base.inside(zombie:getX(), zombie:getY()) then lead(zombie) end
        end
    end
    return alive
end

local function finish(state, won)
    state.startedAt, state.kind = nil, nil
    state.nextAt = hours() + between(S.MIN_HOURS, S.MAX_HOURS)
    if not won then return end
    state.held = (state.held or 0) + 1
    warn("UI_LXEM_siege_held", "The hideout held. Attacks survived: " .. state.held, tostring(state.held))
end

-- Una vez por segundo, con el refugio real activo.
function S.tick(record)
    local state = record.lxemSiege
    if state == nil then
        state = { nextAt = hours() + S.FIRST_HOURS }
        record.lxemSiege = state
    end
    if state.startedAt then
        if hours() - state.startedAt > S.LAST_HOURS then return finish(state, false) end
        if state.kind ~= "zombies" or not LXEM.every("siege", 5000) then
            if state.kind == "bandits" and hours() - state.startedAt > S.LAST_HOURS / 2 then finish(state, false) end
            return
        end
        state.calls = (state.calls or 0) + 1
        if besiegers(state.calls % 3 == 0) == 0 then
            -- Sin nadie cerca el mapa se descarga con la horda adentro: eso no es haber resistido.
            return finish(state, LXEM.base.defenders(LXEM.base.NEAR) > 0)
        end
        if state.calls <= 24 and state.calls % 3 == 0 then noise() end
        return
    end
    if LXEM.rule("sieges") == false or hours() < state.nextAt then return end
    if LXEM.base.defenders(LXEM.base.NEAR) == 0 or S.start(state) == 0 then state.nextAt = hours() + S.RETRY_HOURS end
end

return S
