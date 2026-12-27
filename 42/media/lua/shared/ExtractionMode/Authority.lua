-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Authority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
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
]=],
        repl = [=[
            -- El listo de uno vale para los dos, salvo para quien decidio quedarse.
            if belongsToCouch and (localPlayer == player
                or data.optedOut[Util.username(localPlayer)] ~= true) then
]=],
    },
    {
        id = "volver_estado",
        group = "volver",
        count = 1,
        find = [=[
        selfReady = data.ready[username] == true,
]=],
        repl = [=[
        selfReady = data.ready[username] == true,
        lxemCanRejoin = LXEM.rejoinOpen(data, username, player, RaidRuntime, Threats),
]=],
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
})
