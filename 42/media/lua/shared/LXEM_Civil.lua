--[[
    LX_Extraction_mode_Splitscreen_gamepad - civiles que piden ayuda. Necesita el mod Bandits.

    Cada tanto un civil se acerca a un jugador que esta en el mundo (viajando, abasteciendo o en el refugio real)
    y pide algo comun: comida, agua, vendas, clavos...
      - Se lo da cualquiera de los dos, desde su menu contextual. El que se lo da pasa a ser su lider: el civil lo
        sigue y pelea a su lado. Es el programa "Companion" de Bandits, sin nada propio.
      - Si nadie se lo da en unos minutos, se va.
      - Con un companero cerca se puede marcar un puesto de guardia: el que este libre se queda ahi.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final
LXEM.civil = LXEM.civil or {}
local V = LXEM.civil

V.CLAN = "ffc9362a-04d6-44c0-a739-f3457dc73ca7" -- "W_00_Civs" de Bandits
V.MIN_HOURS, V.MAX_HOURS = 10, 26
V.PATIENCE_MS = 240000
V.REACH = 4        -- a cuantas casillas se le puede dar
V.TEAM = 4         -- con tantos companeros ya no viene nadie mas
V.ASKS = {
    { "Base.TinnedBeans", 2 }, { "Base.WaterBottle", 1 }, { "Base.Bandage", 3 }, { "Base.NailsBox", 1 },
    { "Base.CannedTomato2", 2 }, { "Base.Sheet", 2 }, { "Base.Matches", 1 }, { "Base.Battery", 2 }, { "Base.Disinfectant", 1 },
}

local asking = nil -- { id, item, amount, untilMs, spokenAt }: de a uno por vez, no se guarda

local function store()
    local root = ExtractionMode.RaidRuntime.getRootStore()
    root.lxemCivil = root.lxemCivil or { nextAt = ExtractionMode.Util.worldHours() + V.MIN_HOURS / 2 }
    return root.lxemCivil
end

local function bodies(visit)
    local list = getCell() and getCell():getZombieList()
    for index = 0, list and list:size() - 1 or -1 do
        local zombie = list:get(index)
        local brain = zombie:hasModData() and BanditBrain.Get(zombie) or nil
        if brain and not zombie:isDead() and visit(zombie, brain) then return zombie, brain end
    end
    return nil
end

local function near(zombie, player, reach)
    return math.floor(zombie:getZ()) == math.floor(player:getZ())
        and (zombie:getX() - player:getX()) ^ 2 + (zombie:getY() - player:getY()) ^ 2 <= reach * reach
end

local function outInTheWorld(player)
    if player:isDead() or player:getVehicle() ~= nil then return false end
    return LXEM.base.on() or not ExtractionMode.Infection.playerInsideHideoutCell(player)
end

function V.team()
    local count = 0
    bodies(function(_, brain)
        local program = brain.program and brain.program.name
        if brain.lxemCivil == "joined" and (program == "Companion" or program == "CompanionGuard") then count = count + 1 end
        return false
    end)
    return count
end

-- Nombre del objeto en el idioma del juego.
function V.itemName(kind)
    local name = getItemNameFromFullType and getItemNameFromFullType(kind)
    return name and name ~= "" and name or string.gsub(kind, "^Base%.", "")
end

function V.say(zombie, key, fallback, ...)
    zombie:addLineChatElement(LXEM.text(key, fallback, ...), 0.75, 0.9, 1)
end

local function program(zombie, brain, name, player)
    if player then brain.master = BanditUtils.GetCharacterID(player) end
    brain.program = { name = name, stage = "Prepare" }
    BanditBrain.Update(zombie, brain)
    Bandit.ForceSyncPart(zombie, { id = brain.id, master = brain.master, program = brain.program, lxemCivil = brain.lxemCivil })
end

-- Hace aparecer uno cerca de ese jugador. Devuelve true si aparecio.
function V.appear(player)
    if getCell() == nil or BanditCustom.ClanGet(V.CLAN) == nil then return false end
    for _ = 1, 24 do
        local at, far = ZombRand(360) * math.pi / 180, 18 + ZombRand(12)
        local x, y = math.floor(player:getX() + math.cos(at) * far), math.floor(player:getY() + math.sin(at) * far)
        local square = getCell():getGridSquare(x, y, 0)
        if square and square:isFree(false) and ExtractionMode.Util.isSafeOutdoorLandSquare(square) then
            local ask = V.ASKS[ZombRand(#V.ASKS) + 1]
            BanditServer.Spawner.Clan(player, { cid = V.CLAN, program = "Companion", hostile = false, hostileP = false,
                spawnPoints = { { x = x, y = y, z = 0, outside = true } }, size = 1 })
            asking = { item = ask[1], amount = ask[2], untilMs = LXEM.now() + V.PATIENCE_MS, x = x, y = y }
            return true
        end
    end
    return false
end

-- El que pide y su cuerpo, o nada. Bandits le pone el cerebro al cuerpo un momento despues de crearlo.
function V.current()
    if asking == nil then return nil end
    local zombie, brain = bodies(function(candidate, mind)
        if asking.id then return mind.id == asking.id end
        return mind.cid == V.CLAN and mind.lxemCivil == nil and (candidate:getX() - asking.x) ^ 2 + (candidate:getY() - asking.y) ^ 2 < 900
    end)
    if zombie and asking.id == nil then
        asking.id, brain.lxemCivil = brain.id, "asking"
    end
    return zombie and asking or nil, zombie, brain
end

function V.carried(player, ask)
    return tonumber(player:getInventory():getCountTypeRecurse(ask.item)) or 0
end

-- Ese jugador le da lo que pide: pasa a ser su lider.
function V.give(player)
    local ask, zombie, brain = V.current()
    if ask == nil or not near(zombie, player, V.REACH) or V.carried(player, ask) < ask.amount then return false end
    local inventory = player:getInventory()
    for _ = 1, ask.amount do
        local item = inventory:getFirstTypeRecurse(ask.item)
        if item == nil then return false end
        if player:isEquipped(item) then player:removeFromHands(item) end
        item:getContainer():Remove(item)
    end
    brain.lxemCivil = "joined"
    program(zombie, brain, "Companion", player)
    asking = nil
    V.say(zombie, "UI_LXEM_civil_thanks", "Thank you! I am with you now.")
    ExtractionMode.RaidRuntime.deliverLocalized(player, "Announcement", "UI_LXEM_msg_civil_joined",
        tostring(brain.fullname) .. " joined you. You are the leader.", tostring(brain.fullname))
    return true
end

local function leave(zombie, brain)
    asking = nil
    if zombie == nil then return end
    brain.lxemCivil, brain.master = "left", nil
    program(zombie, brain, "Looter", nil)
    V.say(zombie, "UI_LXEM_civil_bye", "I understand. Good luck.")
end

-- Puesto de guardia en la casilla del jugador: el companero libre mas cercano (hasta 40 casillas) va y se queda.
function V.guardHere(player)
    local x, y, z = math.floor(player:getX()), math.floor(player:getY()), math.floor(player:getZ())
    BanditPost.GuardToggle(player, x, y, z)
end

function V.isGuarded(player)
    return BanditPost.At(player, "guard") == true
end

function V.hasCompanion(player)
    return bodies(function(zombie, brain)
        local name = brain.program and brain.program.name
        return (name == "Companion" or name == "CompanionGuard") and brain.lxemCivil ~= "asking" and near(zombie, player, 25)
    end) ~= nil
end

function V.ready()
    return LXEM.siege.banditsReady() and BanditBrain ~= nil and BanditCustom ~= nil and BanditUtils ~= nil and Bandit ~= nil
end

function V.tick()
    if not LXEM.every("civil", 1000) or not LXEM.offline() or not V.ready() then return end
    if asking then
        local ask, zombie, brain = V.current()
        if LXEM.now() > asking.untilMs then return leave(zombie, brain) end
        if ask and (ask.spokenAt == nil or LXEM.now() - ask.spokenAt > 12000) then
            for _, entry in ipairs(LXEM.locals()) do
                if not entry.player:isDead() and near(zombie, entry.player, 12) then
                    ask.spokenAt = LXEM.now()
                    V.say(zombie, "UI_LXEM_civil_ask", "Please, can you spare %1 x %2?", ask.amount, V.itemName(ask.item))
                    return
                end
            end
        end
        return
    end
    if LXEM.rule("civilians") == false then return end
    local saved, now = store(), ExtractionMode.Util.worldHours()
    if now < saved.nextAt then return end
    saved.nextAt = now + 1 / 6 -- si ahora no se puede, se prueba en diez minutos
    if V.team() >= V.TEAM then return end
    local chosen = {}
    for _, entry in ipairs(LXEM.locals()) do if outInTheWorld(entry.player) then chosen[#chosen + 1] = entry.player end end
    if #chosen > 0 and V.appear(chosen[ZombRand(#chosen) + 1]) then
        saved.nextAt = now + V.MIN_HOURS + ZombRand((V.MAX_HOURS - V.MIN_HOURS) * 60 + 1) / 60
    end
end

if Events and not V.registered and not (isServer and isServer()) then
    V.registered = true
    Events.OnTick.Add(V.tick)
    Events.OnMainMenuEnter.Add(function() asking = nil end)
end

return V
