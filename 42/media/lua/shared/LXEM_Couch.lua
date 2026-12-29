--[[
    LX_Extraction_mode_Splitscreen_gamepad - volver a la incursion en curso y pedir otra bengala (coop de sillon).
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

-- Lado autoridad. Offline toda la pareja comparte una sola raid, asi que quien salio
-- antes, murio y fue rescatado o entro tarde quedaba encerrado en el refugio, sin
-- poder hacer nada, hasta que el otro terminara. Usa la misma insercion tardia que el
-- original ya ofrece a las facciones en un servidor.
function LXEM.rejoinOpen(data, username, player, runtime, threats)
    if LXEM.options.couchRejoin == false or not LXEM.offline() or not LXEM.split() then return false end
    if player == nil or player:isDead() or not runtime.isJoinableRaid(data) then return false end
    if data.participants[username] == true then return false end
    if (data.lateJoinPending or {})[username] ~= nil then return false end
    if (data.deathRescuePending or {})[username] ~= nil then return false end
    if (data.returnPending or {})[username] ~= nil then return false end
    if player:getVehicle() ~= nil then return false end
    return threats.playerInsideHideoutCell(player) == true
end

-- Lado autoridad: otra bengala para quien se quedo sin una cargada. No regala nada nuevo (cada zona
-- ya tiene una en el centro), solo ahorra el viaje.
function LXEM.requestFlare(data, player, username, flares, runtime)
    if player:isDead() then return false end
    local key, text = LXEM.noPickup(data)
    if data.participants[username] ~= true or not LXEM.inRaid(data) then
        key, text = "UI_LXEM_err_flare_raid", "You can only ask for a flare during a raid."
    elseif key == nil and data.state ~= ExtractionMode.Config.STATE_RAID then
        key, text = "UI_LXEM_err_flare_called", "The helicopter is already on its way: you do not need another flare."
    end
    if key then
        runtime.deliverLocalized(player, "Error", key, text)
        return false
    end
    flares.giveFlare(player)
    runtime.deliverLocalized(player, "Announcement", "UI_LXEM_msg_flare", "You have a loaded flare gun.")
    return true
end

-- Por que no va a venir un helicoptero, o nil: clave y texto del aviso.
function LXEM.noPickup(data)
    if data.lxemGrounded == true then
        return "UI_LXEM_msg_no_heli", "No other helicopter is coming today. Go back to the hideout."
    elseif LXEM.road.supplying(data) then
        return "UI_LXEM_msg_supply_heli", "No helicopter comes to a supply run. Walk or drive back to the hideout."
    end
    return nil
end

-- Lado interfaz: lo que la autoridad publico en el estado de ese jugador.
function LXEM.canRejoin(data)
    return data.lxemCanRejoin == true and data.lateJoinPendingSelf ~= true
end

return LXEM
