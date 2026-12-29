--[[
    LX_Extraction_mode_Splitscreen_gamepad - refugio real.

    El refugio del original es una celda dibujada fuera del mapa: nadie puede llegar ni atacarla. Con esto la
    partida se muda al edificio que ya usamos como puerta, el deposito de la constructora de Fallas Lake:
      - El refugio es el edificio. Se entra y se sale caminando, y afuera se anda libre sin estar de incursion.
      - Mejoras, combustible, misiones y entregas se mudan. Las cosas guardadas y los autos del garage no: quedan
        en el refugio de antes, y se recuperan volviendo atras (se puede cambiar cuantas veces se quiera).
      - La luz y el agua son las del pueblo mientras duren; despues, las del generador del refugio.
      - No hay limpieza de zombis ni paredes indestructibles: se puede tapiar, y tambien lo pueden romper.

    Para el original es un refugio mas, registrado en su propia lista: aca solo cambian sus limites (el edificio
    y no la celda entera del mapa) y se apaga lo que depende del plano del otro (garage, decorado, cascara).
    Se elige por partida. Solo sin servidor y con refugio compartido.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final
LXEM.base = LXEM.base or {}
local B = LXEM.base

B.POINT = { x = 7475, y = 8383, z = 0, radius = 20 }
B.CELL_X, B.CELL_Y = 29, 32
B.KEY = "29:32"
B.minX, B.minY, B.maxX, B.maxY = 7462, 8377, 7489, 8391 -- maximos sin incluir
B.NEAR = 60 -- a esta distancia el edificio esta cargado y se puede atacar

-- Lo que pertenece a un lugar y no se muda (el resto de los campos del refugio si).
local STAYS = {}
for _, key in ipairs({ "deliveryLockerPoint", "hideoutSupplyDiscoveredRooms", "activeHideoutVehicle", "activeHideoutTrailer",
    "garageDoorUnlocked", "garageLiftsHidden", "garageLiftTiles", "hideoutClutterVersion", "hideoutClutterSpawned",
    "hideoutCandleVersion", "hideoutCandlesSpawned", "hideoutCandleSpawnAnchor", "hideoutStarterCabinet" }) do STAYS[key] = true end

local active, powered = false, false
local lived = false -- alguna vez se vivio ahi: lo guardado se cuida aunque hoy el refugio sea el otro

function B.on() return active end

function B.is(point)
    return active and type(point) == "table" and (point.cellKey or point.key) == B.KEY
end

function B.inside(x, y)
    return x ~= nil and y ~= nil and x >= B.minX and x < B.maxX and y >= B.minY and y < B.maxY
end

-- Limites para el original, o nil si ese refugio no es este.
function B.bounds(point)
    if not B.is(point) then return nil end
    return { minX = B.minX, minY = B.minY, maxXExclusive = B.maxX, maxYExclusive = B.maxY }
end

-- true si esa posicion cae en la celda del edificio pero afuera de el.
function B.outside(record, x, y)
    return active and record ~= nil and record.key == B.KEY and not B.inside(tonumber(x), tonumber(y))
end

function B.record()
    local root = ExtractionMode.RaidRuntime and ExtractionMode.RaidRuntime.getRootStore()
    return active and root and root.hideouts[B.KEY] or nil
end

-- La renovacion de pueblos del original repone cajones y puertas: en el refugio borraria lo de los jugadores.
function B.protects(square)
    if not lived or square == nil then return false end
    local x, y = square:getX(), square:getY()
    return x >= B.minX - 3 and x < B.maxX + 3 and y >= B.minY - 3 and y < B.maxY + 3
end

-- Con el refugio real nadie es devuelto por estar afuera. Un personaje nuevo si va primero al refugio.
function B.free(player)
    return active and player ~= nil and player:getModData().LXEM_base == true
end

-- El garage del original vive en el otro refugio.
function LXEM.awayFromGarage(player)
    return active or player ~= nil and not LXEM.nearHideout(player:getX(), player:getY())
end

-- true = que mande el pueblo (o la oscuridad). Al apagarse el generador hace falta una pasada para desconectar.
function B.townPower(now)
    if not active then return false end
    local before = powered
    powered = now == true
    return not powered and not before
end

-- =====================================================================
-- Mudanza
-- =====================================================================

local function outside(root)
    for _, raid in pairs(root.raids or {}) do
        if raid.state ~= ExtractionMode.Config.STATE_HIDEOUT then return true end
    end
    return false
end

local function repoint(keys, from, to)
    for account, key in pairs(LXEM.snapshot(keys)) do if key == from then keys[account] = to end end
end

-- Deja la partida en el refugio pedido. Devuelve true si se mudo.
function B.settle(root, real)
    local hideouts = ExtractionMode.Hideouts
    local fromKey = root.legacyHideoutKey
    if (fromKey == B.KEY) == (real == true) then
        active = fromKey == B.KEY
        return false
    end
    local toKey = real and B.KEY or root.lxemOldHideoutKey
    local from, to = root.hideouts[fromKey], toKey and root.hideouts[toKey]
    if real and to == nil then
        to = hideouts.register(root, B.CELL_X, B.CELL_Y, from.owner, B.POINT)
        if to == nil then return false end
        -- El decorado y el armario de arranque tienen lugares fijos del otro plano.
        to.hideoutClutterVersion, to.hideoutCandleVersion, to.hideoutStarterCabinet = 1000, 1000, { done = true }
        to.legacySharedAccess = true
    end
    if to == nil then return false end
    for _, key in ipairs(hideouts.fields) do
        if not STAYS[key] then to[key], from[key] = from[key], nil end
    end
    -- El original espera encontrar siempre estos en cada refugio.
    from.upgrades, from.generatorFuel, from.generatorRunning = {}, 0, false
    from.pendingDeliveries, from.pendingEquipmentDeliveries = {}, {}
    from.generatorLastWorldHour = ExtractionMode.Util.worldHours()
    root.lxemOldHideoutKey = real and fromKey or nil
    root.legacyHideoutKey = toKey
    repoint(root.playerHideoutKeys, fromKey, toKey)
    repoint(root.playerHomeHideoutKeys, fromKey, toKey)
    for _, raid in pairs(root.raids or {}) do raid.hideoutKey = toKey end
    from.isBaseCell = nil
    hideouts.bind(root)
    active, powered, lived = toKey == B.KEY, false, true
    return true
end

-- Orden del menu. La autoridad vuelve a validar.
function B.move(player, real, runtime)
    local root = runtime.getRootStore()
    if not LXEM.offline() or not ExtractionMode.Hideouts.isShared() or not B.supported() then
        runtime.deliverLocalized(player, "Error", "UI_LXEM_err_base", "This save cannot use the real hideout.")
        return false
    elseif outside(root) then
        runtime.deliverLocalized(player, "Error", "UI_LXEM_err_supply_out", "Someone is already out. Wait until they come back.")
        return false
    end
    if not B.settle(root, real) then return false end
    LXEM.setRule("realHideout", real == true)
    for index, entry in ipairs(LXEM.locals()) do
        if not entry.player:isDead() then
            runtime.teleport(entry.player, ExtractionMode.Hideouts.point(ExtractionMode.Hideouts.home(entry.player)), index, false, true)
        end
    end
    runtime.broadcastState()
    runtime.announceLocalized(real and "UI_LXEM_msg_base_on" or "UI_LXEM_msg_base_off",
        real and "Your hideout is now the depot in Fallas Lake. Whatever you had stored stays in the old one."
            or "You are back in the old hideout. Whatever you stored in Fallas Lake stays there.", {}, {})
    return true
end

-- Todos los parches que lo sostienen quedaron puestos?
function B.supported()
    return LXEM.patched("Authority", "comandos_propios") and LXEM.patched("Config", "refugio_real_limites") and LXEM.patched("Hideouts", "refugio_real_celda")
        and LXEM.patched("Authority", "refugio_real_libre") and LXEM.patched("RaidThreatAuthority", "refugio_real_sin_limpieza")
        and LXEM.patched("GarageDoorAuthority", "refugio_real_sin_garage") and LXEM.patched("HideoutStructure", "refugio_real_sin_cascara")
end

-- =====================================================================
-- Lo necesario para empezar
-- =====================================================================

-- Dos camas en el galpon: { x, y, tile } de los pies y la cabecera.
local BEDS = {
    { { 7464, 8385, "furniture_bedding_01_56" }, { 7464, 8384, "furniture_bedding_01_57" } },
    { { 7466, 8385, "furniture_bedding_01_56" }, { 7466, 8384, "furniture_bedding_01_57" } },
}
local COLD = { { "Base.WaterBottle", 4 } }
-- Un cajon para cada cosa, en este orden: construir y tapiar; comer y curarse; herramientas y electronica.
local GOODS = {
    { { "Base.Hammer", 1 }, { "Base.Saw", 1 }, { "Base.NailsBox", 3 }, { "Base.Plank", 12 }, { "Base.Sheet", 6 }, { "Base.Rope", 2 } },
    { { "Base.TinnedBeans", 6 }, { "Base.CannedTomato2", 4 }, { "Base.TinOpener", 1 }, { "Base.Pot", 1 }, { "Base.Bandage", 8 },
        { "Base.Disinfectant", 1 }, { "Base.Antibiotics", 1 }, { "Base.Needle", 1 }, { "Base.Thread", 2 }, { "Base.Matches", 2 } },
    -- Los cables y las radios venian en el armario del otro refugio, para las primeras mejoras.
    { { "Base.Screwdriver", 1 }, { "Base.Crowbar", 1 }, { "Base.Axe", 1 }, { "Base.DuctTape", 2 }, { "Base.HandTorch", 2 }, { "Base.Battery", 4 },
        { "Base.PetrolCan", 1 }, { "Base.Garbagebag", 4 }, { "Base.ElectricWire", 5 }, { "Base.RadioTransmitter", 1 }, { "Base.RadioReceiver", 1 } },
}

local function put(container, goods)
    for _, entry in ipairs(goods) do
        for _ = 1, entry[2] do container:AddItem(entry[1]) end
    end
    container:setExplored(true)
end

-- Al mudarse, adentro no queda nadie y la alarma del edificio no suena.
local function clear(cell)
    local square = cell:getGridSquare(B.POINT.x, B.POINT.y, B.POINT.z)
    local building = square and square:getBuilding()
    if building and building:getDef() then building:getDef():setAlarmed(false) end
    local list, inside = cell:getZombieList(), {}
    for index = 0, list and list:size() - 1 or -1 do
        local zombie = list:get(index)
        if B.inside(zombie:getX(), zombie:getY()) and not zombie:getVariableBoolean("Bandit") then inside[#inside + 1] = zombie end
    end
    for _, zombie in ipairs(inside) do
        zombie:removeFromWorld()
        zombie:removeFromSquare()
    end
end

-- Una sola vez, cuando el edificio esta cargado. No toca lo que ya hay: agrega.
function B.equip(record)
    if record.lxemEquipped then return false end
    local cell = getCell and getCell()
    if cell == nil or cell:getGridSquare(B.minX, B.minY, 0) == nil or cell:getGridSquare(B.maxX - 1, B.maxY - 1, 0) == nil then return false end
    for _, bed in ipairs(BEDS) do
        local feet, head = cell:getGridSquare(bed[1][1], bed[1][2], 0), cell:getGridSquare(bed[2][1], bed[2][2], 0)
        if feet and head and feet:isFree(false) and head:isFree(false) then
            for _, part in ipairs(bed) do
                local square = cell:getGridSquare(part[1], part[2], 0)
                square:AddTileObject(IsoObject.new(square, part[3], ""))
            end
        end
    end
    local fridge, any, crates = nil, nil, {}
    for x = B.minX, B.maxX - 1 do
        for y = B.minY, B.maxY - 1 do
            local square = cell:getGridSquare(x, y, 0)
            local objects = square and square:getObjects()
            for index = 0, objects and objects:size() - 1 or -1 do
                local container = objects:get(index):getContainer()
                local kind = container and tostring(container:getType()) or ""
                if kind == "fridge" then fridge = fridge or container
                elseif kind == "crate" then crates[#crates + 1] = container
                elseif container then any = any or container end
            end
        end
    end
    if #crates == 0 then crates[1] = any end
    if #crates == 0 then return false end
    clear(cell)
    for index, goods in ipairs(GOODS) do put(crates[math.min(index, #crates)], goods) end
    put(fridge or crates[1], COLD)
    record.lxemEquipped = true
    ExtractionMode.RaidRuntime.announceLocalized("UI_LXEM_msg_base_ready",
        "The hideout has two beds, and supplies in the wooden crates and the fridge. Barricade it.", {}, {})
    return true
end

-- =====================================================================
-- Vida del refugio, una vez por segundo
-- =====================================================================

-- Jugadores locales vivos a menos de `radius` casillas del edificio.
function B.defenders(radius)
    local found = 0
    for _, entry in ipairs(LXEM.locals()) do
        if not entry.player:isDead() and math.abs(entry.player:getX() - B.POINT.x) <= radius
            and math.abs(entry.player:getY() - B.POINT.y) <= radius then found = found + 1 end
    end
    return found
end

function B.tick()
    if not active or not LXEM.every("base", 1000) then return end
    for _, entry in ipairs(LXEM.locals()) do
        if B.inside(entry.player:getX(), entry.player:getY()) then entry.player:getModData().LXEM_base = true end
    end
    local record = B.record()
    if record == nil then return end
    if B.defenders(B.NEAR) > 0 then B.equip(record) end
    if LXEM.siege then LXEM.siege.tick(record) end
end

-- La partida ya dice en cual esta. En una nueva manda la opcion del mod.
local function onLoad()
    local data = ModData and ModData.exists(ExtractionMode.Config.DATA_KEY) and ModData.get(ExtractionMode.Config.DATA_KEY) or nil
    active, powered = LXEM.offline() and data ~= nil and data.legacyHideoutKey == B.KEY, false
    lived = LXEM.offline() and data ~= nil and type(data.hideouts) == "table" and data.hideouts[B.KEY] ~= nil
end

local function onStart()
    if not LXEM.offline() or active or not LXEM.options.realHideout or LXEM.ruleIsOwn("realHideout") then return end
    if ExtractionMode.Util.worldHours() < 1 and ExtractionMode.Hideouts.isShared() and B.supported()
        and B.settle(ExtractionMode.RaidRuntime.getRootStore(), true) then LXEM.setRule("realHideout", true) end
end

if Events and not B.registered and not (isServer and isServer()) then
    B.registered = true
    Events.OnInitGlobalModData.Add(onLoad)
    Events.OnGameStart.Add(onStart)
    Events.OnTick.Add(B.tick)
    Events.OnMainMenuEnter.Add(function() active, powered, lived = false, false, false end)
end

return B
