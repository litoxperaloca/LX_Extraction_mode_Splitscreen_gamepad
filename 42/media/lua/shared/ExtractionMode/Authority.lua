-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Authority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/Authority.lua", {
    {
        id = "optout_offline_boton",
        group = "optout",
        count = 1,
        find = [=[
    local canOptOut = isServer and isServer() and teamPlayerCount > 1 and readyCount > 0
]=],
        repl = [=[
    local canOptOut = teamPlayerCount > 1 and readyCount > 0
]=],
    },
    {
        id = "optout_offline_comando",
        group = "optout",
        count = 1,
        find = [=[
    if command == "SetOptOut" then
        if not (isServer and isServer()) then return end
]=],
        repl = [=[
    if command == "SetOptOut" then
]=],
    },
    {
        id = "ready_respeta_optout",
        group = "optout",
        count = 1,
        find = [=[
            if belongsToCouch then
                local localUsername = Util.username(localPlayer)
]=],
        repl = [=[
            -- El listo de uno vale para los dos, salvo para quien decidio quedarse.
            if belongsToCouch and (localPlayer == player
                or data.optedOut[Util.username(localPlayer)] ~= true) then
                local localUsername = Util.username(localPlayer)
]=],
    },
    {
        id = "volver_estado",
        group = "volver",
        count = 1,
        find = [=[
        raidId = data.raidId,
        selfReady = data.ready[username] == true,
]=],
        repl = [=[
        raidId = data.raidId,
        selfReady = data.ready[username] == true,
        lxemCanRejoin = LXEM.rejoinOpen(data, username, player, RaidRuntime, Threats),
]=],
    },
    {
        id = "helicoptero_estado",
        count = 1,
        find = [=[
        activeExtraction = data.activeExtraction,
        extractionRope = data.extractionRope,
]=],
        repl = [=[
        activeExtraction = data.activeExtraction,
        lxemHeli = LXEM.war.percent(data),
        extractionRope = data.extractionRope,
]=],
    },
    {
        id = "helicoptero_derribado",
        group = "helicoptero",
        count = 1,
        find = [=[
        if Threats.tickPvPHelicopterNoise then Threats.tickPvPHelicopterNoise(data) end
]=],
        repl = [=[
        if Threats.tickPvPHelicopterNoise then Threats.tickPvPHelicopterNoise(data) end
        if LXEM.war.tick(data) then endBoarding(true); return end
]=],
    },
    {
        id = "helicoptero_derribado_cierre",
        group = "helicoptero",
        count = 1,
        find = [=[
local function endBoarding()
    local data = getStore()
]=],
        repl = [=[
local function endBoarding(lxemDown)
    local data = getStore()
]=],
    },
    {
        id = "helicoptero_derribado_aviso",
        group = "helicoptero",
        count = 1,
        find = [=[
    announceLocalized("IGUI_ExtractionMode_Message_HelicopterDeparted",
]=],
        repl = [=[
    if lxemDown then LXEM.war.announceDown(); return end
    announceLocalized("IGUI_ExtractionMode_Message_HelicopterDeparted",
]=],
    },
    {
        id = "pedir_otra_bengala",
        count = 1,
        find = [=[
    if command == "FireFlare" then
        Util.log("Flare request from]=],
        repl = [=[
    if command == "LXEMRequestFlare" then
        LXEM.requestFlare(data, player, username, RaidFlares, RaidRuntime)
        return
    end

    if command == "FireFlare" then
        Util.log("Flare request from]=],
    },
    {
        id = "volver_comando",
        group = "volver",
        count = 1,
        find = [=[
    if command == "JoinFactionRaid" then
]=],
        repl = [=[
    if command == "JoinFactionRaid" and LXEM.rejoinOpen(data, username, player, RaidRuntime, Threats) then
        local dueMs = Util.timerNowMs() + 10000
        data.lateJoinPending = data.lateJoinPending or {}
        data.lateInsertionCleanup = data.lateInsertionCleanup or {}
        data.lateJoinPending[username] = {
            raidId = data.raidId,
            deadlineMs = dueMs,
            fadeAtMs = dueMs - math.max(1, tonumber(Config.value("TransitFadeSeconds")) or 1) * 1000,
            phase = "WAITING",
        }
        RaidRuntime.getRootStore().playerRaidKeys[username] = tostring(data.teamKey)
        deliverLocalized(player, "Announcement", "IGUI_ExtractionMode_Message_JoiningRaid",
            "Joining the active faction raid in 10 seconds. Remain inside the hideout.", "10")
        broadcastState()
        return
    end

    if command == "JoinFactionRaid" then
]=],
    },
    {
        id = "volver_si_la_raid_cierra",
        group = "volver",
        count = 1,
        find = [=[
    data.insertionCleanupUntilMs = nil
    data.lateJoinPending = {}
]=],
        repl = [=[
    data.insertionCleanupUntilMs = nil
    -- Si la raid cierra mientras alguien esta entrando, hay que devolverle la imagen y
    -- quitarle la proteccion: vaciar la tabla sola lo dejaba con la pantalla en negro.
    for lateName in pairs(LXEM.snapshot(data.lateJoinPending)) do
        RaidRuntime.cancelLateJoin(data, lateName, RaidRuntime.playerByUsername(lateName),
            "IGUI_ExtractionMode_Error_JoinRaidClosed", "That raid can no longer be joined.")
    end
    data.lateJoinPending = {}
]=],
    },
    {
        id = "jugador2_al_cargar",
        count = 1,
        find = [=[
            if player == nil and not preserveOfflineParticipants then
]=],
        repl = [=[
            -- Al cargar una partida en plena raid el jugador 2 siempre entra despues que el
            -- 1: se lo daba por desconectado y perdia la raid.
            if player == nil and not preserveOfflineParticipants
                and not (singleplayerAuthority() and Util.timerNowMs() - raidStartMs < 120000) then
]=],
    },
    {
        id = "tutorial_ya_visto",
        count = 1,
        find = [=[
        showVehicleTutorial = RaidRuntime.vehicleTutorialPending[player] == true,
]=],
        repl = [=[
        showVehicleTutorial = RaidRuntime.vehicleTutorialPending[player] == true
            and not RaidRuntime.hasSeenVehicleTutorial(player),
]=],
    },
    {
        id = "devolver_combustible",
        count = 1,
        find = [=[
                    if not vehicleRebuildStaged then
                        RaidRuntime.releaseVehicleReservation(data)
]=],
        repl = [=[
                    if not vehicleRebuildStaged then
                        -- El viaje ya estaba cobrado y al final van a pie: se devuelve la nafta.
                        pcall(function()
                            local have, _, tank = RaidRuntime.vehicleFuelDetails(vehicle)
                            tank:setContainerContentAmount(have + (tonumber(manifest.fuelSpent) or 0), false, true)
                            vehicle:transmitPartModData(tank)
                            vehicle:getModData().ExtractionModeRaidFuelCost = nil
                            manifest.fuelSpent = nil
                        end)
                        RaidRuntime.releaseVehicleReservation(data)
]=],
    },
    {
        id = "premio_a_quien_entrega",
        count = 1,
        find = [=[
        RaidQuests.grantQuestItemRewards(data, questOwner, definition)
        ExtractionMode.ProgressionBackup.write(RaidRuntime,
]=],
        repl = [=[
        RaidQuests.grantQuestItemRewards(data, questOwner, definition, player)
        ExtractionMode.ProgressionBackup.write(RaidRuntime,
]=],
    },
    {
        id = "estado_una_vez_por_tick",
        count = 1,
        find = [=[
    if changed then sendStateToQuestGroup(owner) end
]=],
        repl = [=[
    if changed then
        -- Cada muerte que contaba para una mision armaba dos estados completos.
        if LXEM.offline() then RaidRuntime.hideoutStateDirty = true else sendStateToQuestGroup(owner) end
    end
]=],
    },
    {
        id = "estado_agrupado",
        count = 1,
        find = [=[
    RaidRuntime.batchHideoutBroadcast = not Hideouts.isShared()
]=],
        repl = [=[
    RaidRuntime.batchHideoutBroadcast = LXEM.offline() or not Hideouts.isShared()
]=],
    },
    {
        id = "camino_campos",
        group = "camino",
        count = 1,
        find = [=[
"freeRoamHordeIntervalHours", "raidSpawn",
]=],
        repl = [=[
"freeRoamHordeIntervalHours", "raidSpawn", "lxemRoad", "lxemGrounded",
]=],
    },
    {
        id = "camino_salida",
        group = "camino",
        count = 1,
        find = [=[
        if providerSpawn then spawn = providerSpawn end
    end
]=],
        repl = [=[
        if providerSpawn then spawn = providerSpawn end
    end
    spawn = LXEM.road.depart(data, spawn, type(data.vehicleInsertion) == "table", adminPlayer)
]=],
    },
    {
        id = "camino_rutas",
        needs = "camino",
        count = 1,
        find = [=[
    else data.vehicleHordePenaltyHours = usingVehicle == true and ZombRand(120, 181) / 60 or 0 end
]=],
        repl = [=[
    else data.vehicleHordePenaltyHours = usingVehicle == true and ZombRand(120, 181) / 60 or 0 end
    LXEM.road.rules(data)
]=],
    },
    {
        id = "camino_nafta_ida",
        group = "nafta",
        needs = "camino",
        count = 1,
        find = [=[
    if capacity > 0 then required = math.min(required, capacity) end
    return available, required, tank
]=],
        repl = [=[
    if capacity > 0 then required = math.min(required, capacity) end
    return available, LXEM.road.fuel(required), tank
]=],
    },
    {
        id = "camino_nafta_vuelta",
        group = "nafta",
        needs = "camino",
        count = 1,
        find = [=[
            freeRoamVehicle and options.fuelRequired or storedFuelCost)
]=],
        repl = [=[
            freeRoamVehicle and options.fuelRequired or LXEM.road.returnFuel(data, storedFuelCost))
]=],
    },
    {
        id = "camino_refresco_al_llegar",
        group = "llegada",
        needs = "camino",
        count = 1,
        find = [=[
    ExtractionMode.LocationRefresh.started(data)
    if ExtractionMode.RaidJournal then
]=],
        repl = [=[
    if not LXEM.road.travelling(data) then ExtractionMode.LocationRefresh.started(data) end
    if ExtractionMode.RaidJournal then
]=],
    },
    {
        id = "camino_aviso_al_llegar",
        group = "llegada",
        needs = "camino",
        count = 1,
        find = [=[
    local townName = tostring((Config.town(data.selectedTownKey) or {}).name or "the selected town")
    local freeRoam = Config.isFreeRoam(data)
]=],
        repl = [=[
    if LXEM.road.announce(data) then return end
    RaidRuntime.lxemAnnounceRaid(data)
end

-- El aviso de comienzo del original, aparte: viajando a mano se da al llegar al pueblo.
function RaidRuntime.lxemAnnounceRaid(data)
    local townName = tostring((Config.town(data.selectedTownKey) or {}).name or "the selected town")
    local freeRoam = Config.isFreeRoam(data)
]=],
    },
    {
        id = "camino_horda_al_llegar",
        group = "llegada",
        needs = "camino",
        count = 1,
        find = [=[
    data.raidStartMs = sharedRaid and sharedRaid.raidStartMs or Util.timerNowMs()
]=],
        repl = [=[
    data.raidStartMs = sharedRaid and sharedRaid.raidStartMs or Util.timerNowMs()
    if LXEM.road.travelling(data) then return end
]=],
    },
    {
        id = "camino_sin_horda",
        group = "llegada",
        needs = "camino",
        count = 1,
        find = [=[
function RaidRuntime.processRaidThreats(data)
]=],
        repl = [=[
function RaidRuntime.processRaidThreats(data)
    if LXEM.road.travelling(data) then return end
]=],
    },
    {
        id = "camino_regreso_a_pie",
        group = "camino",
        count = 1,
        find = [=[
        and not Config.pointInsideRaidBounds(data.selectedTownKey,
            ModCompatibility.playerPosition(player))
]=],
        repl = [=[
        and LXEM.road.leaves(data, username, ModCompatibility.playerPosition(player))
]=],
    },
    {
        id = "camino_regreso_en_auto",
        group = "camino",
        count = 1,
        find = [=[
        outside = not Config.pointInsideRaidBounds(data.selectedTownKey, {
            x = vehicle:getX(), y = vehicle:getY(),
        })
]=],
        repl = [=[
        outside = LXEM.road.carLeaves(data, vehicle, {
            x = vehicle:getX(), y = vehicle:getY(),
        })
]=],
    },
    {
        id = "libre_regreso_a_pie",
        group = "camino",
        count = 1,
        find = [=[
    if Config.isFreeRoam(data) then return false end
    if player == nil or player:isDead() or RaidRuntime.adminBoundaryExempt(player) then return false end
]=],
        repl = [=[
    if Config.isFreeRoam(data) and not LXEM.road.on(data) then return false end
    if player == nil or player:isDead() or RaidRuntime.adminBoundaryExempt(player) then return false end
]=],
    },
    {
        id = "libre_no_cancela_el_regreso",
        group = "camino",
        count = 1,
        find = [=[
            if pending.freeRoamVehicle ~= true then
]=],
        repl = [=[
            if pending.freeRoamVehicle ~= true and not LXEM.road.on(data) then
]=],
    },
    {
        id = "camino_seguimiento",
        group = "camino",
        count = 1,
        find = [=[
    local loggedBlockedVehicles = {}
    for _, player in ipairs(activePlayers()) do online[Util.username(player)] = player end
]=],
        repl = [=[
    local loggedBlockedVehicles = {}
    for _, player in ipairs(activePlayers()) do online[Util.username(player)] = player end
    if LXEM.road.tick(data, online) then changed = true end
]=],
    },
    {
        id = "camino_aviso_puerta",
        needs = "camino",
        count = 1,
        find = [=[
                local payload = messagePayload("IGUI_ExtractionMode_LeavingRaidOnFoot",
]=],
        repl = [=[
                local payload = LXEM.road.doorPayload(data, messagePayload)
                    or messagePayload("IGUI_ExtractionMode_LeavingRaidOnFoot",
]=],
    },
    {
        id = "camino_aviso_adentro",
        needs = "camino",
        count = 1,
        find = [=[
                    or "IGUI_ExtractionMode_Message_PlayerEscapedBoundary",
]=],
        repl = [=[
                    or LXEM.road.backKey(data) or "IGUI_ExtractionMode_Message_PlayerEscapedBoundary",
]=],
    },
    {
        id = "camino_ingreso_tardio",
        needs = "camino",
        count = 1,
        find = [=[
function RaidRuntime.chooseLateJoinInsertion(data, vehicleInsertion)
]=],
        repl = [=[
function RaidRuntime.chooseLateJoinInsertion(data, vehicleInsertion)
    local lxemStart = LXEM.road.lateStart(data, vehicleInsertion)
    if lxemStart then return lxemStart end
]=],
    },
    {
        id = "camino_estado",
        needs = "camino",
        count = 1,
        find = [=[
        raidBounds = Config.activeRaidBounds(data),
]=],
        repl = [=[
        raidBounds = LXEM.road.shownBounds(data, Config.activeRaidBounds(data)),
        lxemRoad = LXEM.road.snapshot(data, username),
        lxemGrounded = data.lxemGrounded == true,
]=],
    },
    {
        id = "camino_zonas",
        needs = "camino",
        count = 1,
        find = [=[
        raidSpawn = activeRaidSpawn(data),
        extractionSites = activeExtractionSites(data),
]=],
        repl = [=[
        raidSpawn = activeRaidSpawn(data),
        extractionSites = LXEM.road.shownSites(data, activeExtractionSites(data)),
]=],
    },
    {
        id = "camino_muerte_en_viaje",
        needs = "camino",
        count = 1,
        find = [=[
        or Config.town(data.selectedTownKey) == nil then return false end
    local changed = Logistics.recordRaidDeath(data, data.selectedTownKey)
]=],
        repl = [=[
        or LXEM.road.travelling(data) or LXEM.staysOpen(data.selectedTownKey)
        or Config.town(data.selectedTownKey) == nil then return false end
    local changed = Logistics.recordRaidDeath(data, data.selectedTownKey)
]=],
    },
    {
        id = "camino_cierre",
        group = "camino",
        count = 1,
        find = [=[
    data.raidSpawn = nil
    data.extractionSites = nil
    data.extractionFlareSpawned = {}
]=],
        repl = [=[
    data.raidSpawn = nil
    data.lxemRoad, data.lxemGrounded = nil, nil
    data.extractionSites = nil
    data.extractionFlareSpawned = {}
]=],
    },
    {
        id = "abastecer_comando",
        needs = "camino",
        count = 1,
        find = [=[
    if command == "SetReady" then
        RaidRuntime.handleSetReadyCommand(]=],
        repl = [=[
    if command == "LXEMSupply" then
        LXEM.road.startSupply(data, player, username, RaidRuntime)
        return
    end

    if command == "SetReady" then
        RaidRuntime.handleSetReadyCommand(]=],
    },
    {
        id = "sin_helicoptero",
        count = 1,
        find = [=[
        if data.campaignHandoff ~= nil then
            RaidFlares.reloadFlare(player)
            deliverLocalized(player, "Error", "IGUI_ExtractionMode_Error_CampaignHandoffActive",
]=],
        repl = [=[
        local lxemKey, lxemText = LXEM.noPickup(data)
        if lxemKey then
            RaidFlares.reloadFlare(player)
            deliverLocalized(player, "Error", lxemKey, lxemText)
            return
        end
        if data.campaignHandoff ~= nil then
            RaidFlares.reloadFlare(player)
            deliverLocalized(player, "Error", "IGUI_ExtractionMode_Error_CampaignHandoffActive",
]=],
    },
    {
        id = "escape_espera_arriba",
        group = "escape",
        count = 1,
        find = [=[
    for _, player in ipairs(activePlayers()) do playersByName[Util.username(player)] = player end
    local completed = {}
    local abandoned = {}
]=],
        repl = [=[
    for _, player in ipairs(activePlayers()) do playersByName[Util.username(player)] = player end
    if LXEM.escape.hold(data, playersByName, boardingProtections) then return 0 end
    local completed = {}
    local abandoned = {}
]=],
    },
    {
        id = "escape_victoria",
        group = "escape",
        count = 1,
        find = [=[
    return #completed
end
]=],
        repl = [=[
    LXEM.escape.finish(data, completed)
    return #completed
end
]=],
    },
    {
        id = "escape_derribo_suelta_a_los_de_arriba",
        group = "escape",
        count = 1,
        find = [=[
    data.extractionRope = nil
    data.boardingPending = {}
    data.boardingExtractedCount = nil
    for _, player in ipairs(activePlayers()) do
]=],
        repl = [=[
    data.extractionRope = nil
    for _, player in ipairs(lxemDown and activePlayers() or {}) do
        local aboardName = Util.username(player)
        if data.boardingPending[aboardName] ~= nil then
            releaseBoardingProtection(player, aboardName)
            deliver(player, "FadeIn", { seconds = tonumber(Config.value("TransitFadeSeconds")) or 1 })
        end
    end
    data.boardingPending = {}
    data.boardingRopes = nil
    data.boardingExtractedCount = nil
    for _, player in ipairs(activePlayers()) do
]=],
    },
    {
        id = "escape_mordidos",
        count = 1,
        find = [=[
        if data.boardingPending[username] or data.groundExtractionPending[username]
            or data.deathRescuePending[username] then return end
        local square = player:getCurrentSquare()
]=],
        repl = [=[
        if data.boardingPending[username] or data.groundExtractionPending[username]
            or data.deathRescuePending[username] then return end
        if LXEM.escape.refused(player) then
            deliverLocalized(player, "Error", "UI_LXEM_escape_refused",
                "The pilot will not take anyone who is bitten without " .. LXEM.escape.ANTIBIOTICS .. " antibiotics.",
                tostring(LXEM.escape.ANTIBIOTICS))
            return
        end
        local square = player:getCurrentSquare()
]=],
    },
})
