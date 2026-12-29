--[[
    LX_Extraction_mode_Splitscreen_gamepad - bandidos en cada incursion y pelea por el helicoptero.

    Extraction Mode ya sabe crear grupos del mod Bandits, darles ordenes y borrarlos al cerrar la
    incursion, pero casi todo depende de tiradas bajas (20 % por hora, 5 % por zona, 10 % al pedir el
    helicoptero): se puede jugar varias incursiones sin ver a nadie. Aca no se crea un sistema nuevo,
    se usan sus mismos grupos:

      - Un grupo hostil asegurado al principio de cada incursion.
      - Al pedir el helicoptero siempre aparece competencia, con uno de dos planes:
          "evac"      quieren irse: esperan en la zona y suben por la soga. Si suben, apuran la salida.
          "antiair"   quieren derribarlo: le disparan mientras llega y espera. Si lo logran cae lejos,
                      y ese dia no viene otro: hay que volver al refugio a mano.
      - Los grupos que ya andaban cerca se suman al plan en vez de seguir de largo.

    Para defenderlo: matar, espantar o distraer a los tiradores corta el dano, porque el combate del
    mod Bandits tiene prioridad sobre estas ordenes.

    Solo sin servidor (un jugador o pantalla dividida): en un servidor mandan las opciones de su dueno.
    Requiere que Extraction Mode use Bandits; con A-Life queda todo como en el original.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final
LXEM.war = LXEM.war or {}
local W = LXEM.war

W.HP = 120            -- aguante del helicoptero
W.HIT_CHANCE = 35     -- % de cada disparo
W.HIT_DAMAGE = 4
W.RING = 14           -- a cuantas casillas de la zona se paran a disparar
W.RANGE = 20          -- hasta donde llega el disparo
W.RECRUIT = 150       -- a que distancia se suma un grupo que ya estaba en la incursion
W.SITE_CHANCE = 30    -- % de que ya haya bandidos pidiendo su helicoptero al llegar a una zona
W.HURRY_SECONDS = 25  -- lo que queda de espera cuando suben bandidos

local records = {}

local function usesBandits()
    local alife = ExtractionMode.ALifeIntegration
    return not (alife and alife.isSelected())
end

function W.raidBandits()
    return LXEM.rule("raidBandits") ~= false and LXEM.offline() and usesBandits()
        and LXEM.patched("BanditsIntegration", "grupo_asegurado")
end

function W.fights()
    return LXEM.rule("banditsHeli") ~= false and LXEM.offline() and usesBandits()
        and LXEM.patched("Authority", "helicoptero_derribado") and LXEM.patched("BanditMetaEvents", "respuesta_al_pedido")
end

-- Memoria de la incursion en curso. No se guarda: al recargar una partida el helicoptero vuelve a
-- estar entero, que es a favor del jugador.
function W.raid(raidId)
    raidId = tostring(raidId)
    if records[raidId] == nil then
        records = { [raidId] = {} } -- offline hay una sola incursion a la vez
    end
    return records[raidId]
end

local function point(site)
    return { x = math.floor(site.x), y = math.floor(site.y), z = math.floor(tonumber(site.z) or 0) }
end

local function count(values)
    local total = 0
    for _ in pairs(values or {}) do total = total + 1 end
    return total
end

-- =====================================================================
-- Un grupo por incursion
-- =====================================================================

function W.begin(data)
    if not W.raidBandits() or data.banditEncounterState ~= "SCHEDULED" then return end
    local record = W.raid(data.raidId)
    if record.begun then return end
    record.begun, record.owed = true, true
    data.banditEncounterAtHour = ExtractionMode.Util.worldHours() + (15 + ZombRand(31)) / 60
end

function W.owed(data)
    return W.raidBandits() and W.raid(data.raidId).owed == true
end

function W.paid(data)
    W.raid(data.raidId).owed = false
end

function W.siteChance(percent)
    return W.fights() and math.max(percent, W.SITE_CHANCE) or percent
end

-- =====================================================================
-- Planes de los grupos
-- =====================================================================

function W.assign(group, role, site)
    local old = group.meta or {}
    if role == "evac" then
        group.meta = { kind = "extraction", stage = "WAIT", eventId = old.eventId, site = site, anchor = point(site) }
    else
        group.meta = { kind = "raiders", stage = "ACTIVE", eventId = old.eventId, site = site,
            anchor = old.anchor or point(site), destination = point(site), participants = old.participants }
    end
    group.meta.lxemRole, group.meta.lxemHome = role, point(site)
    group.meta.lxemDirty = true -- el original reparte las ordenes nuevas en su proxima pasada
    group.phase = "META"
end

-- Grupos comunes de esta incursion que estan cerca: dejan lo que hacian y van por el helicoptero.
function W.recruit(data, site, role)
    local joined = 0
    for _, group in pairs(LXEM.snapshot(data.banditRaidGroups)) do
        local at = group.target
        if (group.phase == "APPROACH" or group.phase == "CROSS") and at
            and (at.x - site.x) ^ 2 + (at.y - site.y) ^ 2 <= W.RECRUIT ^ 2 then
            W.assign(group, role, site)
            group.crossingExit = nil
            group.bornHour = ExtractionMode.Util.worldHours()
            joined = joined + count(group.ids)
        end
    end
    return joined
end

-- Reemplaza la tirada del 10 % al pedir el helicoptero. Devuelve true si hay bandidos en camino:
-- el original entonces no agrega su horda chica y avisa que se acercan saqueadores.
function W.respond(data, players, player, site, trigger)
    local record = W.raid(data.raidId)
    local role = record.lastRole == "antiair" and "evac" or record.lastRole == "evac" and "antiair"
        or ZombRand(2) == 0 and "antiair" or "evac"
    record.lastRole, record.boarded = role, nil
    local joined = W.recruit(data, site, role)
    if joined >= 3 then return true end
    local ok, result = trigger(data, players, player, "raiders", false, site)
    if not ok then
        ExtractionMode.Util.log("LXEM: no extra bandits for the pickup: " .. tostring(result))
        return joined > 0
    end
    for _, group in pairs(data.banditRaidGroups or {}) do
        if group.meta and group.meta.eventId == result.eventId then W.assign(group, role, site) end
    end
    return true
end

-- Subieron bandidos: el piloto no espera hasta el final.
function W.boarded(data, removed)
    local amount = count(removed)
    if amount == 0 or not W.fights() then return end
    local record = W.raid(data.raidId)
    record.boarded = (record.boarded or 0) + amount
    local limit = ExtractionMode.Util.timerNowMs() + W.HURRY_SECONDS * 1000
    if (tonumber(data.boardingEndMs) or 0) > limit then
        data.boardingEndMs = limit
        ExtractionMode.RaidRuntime.announceLocalized("UI_LXEM_msg_bandits_boarded",
            "Bandits climbed into the helicopter. It leaves in " .. W.HURRY_SECONDS .. " seconds!",
            { tostring(W.HURRY_SECONDS) }, { participantsOnly = true })
    end
end

-- =====================================================================
-- El helicoptero
-- =====================================================================

local function activeSite(data)
    for _, site in ipairs(data.extractionSites or {}) do
        if tonumber(site.id) == tonumber(data.activeExtraction) then return site end
    end
    return nil
end

-- Lo llama la autoridad en cada pasada de la incursion. true = cayo ahora.
function W.tick(data)
    if not W.fights() then return false end
    local config, record = ExtractionMode.Config, W.raid(data.raidId)
    local site = activeSite(data)
    local present = site ~= nil and (data.state == config.STATE_BOARDING
        or data.state == config.STATE_EXTRACTING and data.extractionHelicopterStarted == true)
    if not present then
        record.heli = nil
        return false
    end
    if record.heli == nil then
        record.hp = W.HP
        record.heli = point(site)
    end
    -- Si subir devuelve al refugio, con alguien subiendo se espera: ya estaba a salvo.
    if record.hp > 0 or (not LXEM.escape.on() and count(data.boardingPending) > 0) then return false end
    record.heli = nil
    data.lxemGrounded = true
    W.crash(site)
    return true
end

function W.percent(data)
    local record = records[tostring(data.raidId)]
    if record == nil or record.heli == nil or not W.fights() then return nil end
    return math.max(0, math.ceil(100 * record.hp / W.HP))
end

-- Cae lejos de la zona: estruendo que atrae zombis y humo. Sin fuego, que podria quemar el pueblo.
function W.crash(site)
    local angle = ZombRand(360) * math.pi / 180
    local x, y = math.floor(site.x + math.cos(angle) * 30), math.floor(site.y + math.sin(angle) * 30)
    pcall(function()
        local emitter = getWorld():getFreeEmitter(x, y, 0)
        emitter:playSound("PipeBombExplode")
        emitter:playSound("VehicleCrash")
    end)
    pcall(function() addSound(nil, x, y, 0, 90, 90) end)
    pcall(function()
        local square = getCell():getGridSquare(x, y, 0)
        if square then IsoFireManager.StartSmoke(getCell(), square, true, 60, 0) end
    end)
end

function W.announceDown()
    ExtractionMode.RaidRuntime.announceLocalized("UI_LXEM_msg_heli_down",
        "The bandits shot the helicopter down! No other one is coming today: go back to the hideout.",
        {}, { participantsOnly = true })
end

function W.shot(raidId)
    local record = records[tostring(raidId)]
    if record and record.heli and ZombRand(100) < W.HIT_CHANCE then
        record.hp = math.max(0, record.hp - W.HIT_DAMAGE)
    end
end

-- =====================================================================
-- Ordenes para la IA de Bandits
-- =====================================================================

local function loadedSlot(brain)
    for _, slot in ipairs({ "primary", "secondary" }) do
        local weapon = brain.weapons and brain.weapons[slot]
        if weapon and weapon.name and (tonumber(weapon.bulletsLeft) or 0) > 0 then
            return slot, weapon
        end
    end
    return nil
end

-- Tareas de un bandido con el plan "antiair", o nil si le toca comportarse como un saqueador comun:
-- no hay helicoptero a la vista o se quedo sin balas.
function W.antiAir(zombie, order, brain)
    local record = records[tostring(order.raidId)]
    local heli = record and record.heli
    if heli == nil then return nil end
    local slot, weapon = loadedSlot(brain)
    if slot == nil then return nil end
    local dx, dy = zombie:getX() - heli.x, zombie:getY() - heli.y
    local distance = math.sqrt(dx * dx + dy * dy)
    local square = zombie:getSquare()
    if distance > W.RANGE or square == nil or not square:isOutside() then
        -- Techado, o lejos: se acerca hasta el borde de la zona, por su lado.
        local reach = distance > W.RANGE and W.RING / distance or 0
        local x, y = math.floor(heli.x + dx * reach), math.floor(heli.y + dy * reach)
        return { BanditUtils.GetMoveTask(0, x, y, heli.z, "Run", distance, false) }
    end
    if not zombie:isPrimaryEquipped(weapon.name) then
        return BanditPrograms.Weapon.Switch(zombie, weapon.name)
    end
    if weapon.racked == false then
        -- Bandits amartilla solo el arma que ya tiene en la mano, en su proxima vuelta.
        return { { action = "Time", anim = "ShiftWeight", time = 20 } }
    end
    return { { action = "LXEMAntiAir", slot = slot, raidId = order.raidId, x = heli.x, y = heli.y, time = 200 } }
end

ZombieActions = ZombieActions or {}
ZombieActions.LXEMAntiAir = {
    onStart = function(zombie, task)
        local brain = BanditBrain.Get(zombie)
        local weapon = brain and brain.weapons and brain.weapons[task.slot]
        if weapon == nil then
            task.cancelled = true
            return true
        end
        local item = BanditUtils.ModifyWeapon(BanditCompatibility.InstanceItem(weapon.name), brain)
        local delay = tonumber(item:getRecoilDelay()) or 20
        if task.slot == "primary" then
            task.pose = delay >= 28 and "AttackRifleUp45" or "AttackRifleSmallUp45"
        else
            task.pose = delay >= 15 and "AttackHandgunUp45" or "AttackHandgunSmallUp45"
        end
        task.shotSound, task.tick = item:getSwingSound(), 0
        task.rack = item:isRackAfterShoot()
        task.pause = math.max(35, math.min(90, delay * 2))
        zombie:faceLocationF(task.x, task.y)
        zombie:setBumpType(task.pose)
        return true
    end,
    onWorking = function(zombie, task)
        if task.cancelled then return true end
        task.tick = task.tick + 1
        zombie:faceLocationF(task.x, task.y)
        if task.tick == 8 then
            local brain = BanditBrain.Get(zombie)
            local weapon = brain and brain.weapons and brain.weapons[task.slot]
            if weapon == nil or (tonumber(weapon.bulletsLeft) or 0) <= 0 then return true end
            weapon.bulletsLeft = weapon.bulletsLeft - 1
            if task.rack then weapon.racked = false end
            getWorld():getFreeEmitter(zombie:getX(), zombie:getY(), zombie:getZ()):playSound(task.shotSound)
            BanditCompatibility.StartMuzzleFlash(zombie)
            W.shot(task.raidId)
        end
        return task.tick >= task.pause
    end,
    onComplete = function() return true end,
}

return W
