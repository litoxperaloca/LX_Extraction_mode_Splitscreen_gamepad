--[[
    LX_Extraction_mode_Splitscreen_gamepad - musica y helicoptero: hay una sola salida de audio para los dos.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

-- Estado del primer jugador local que esta en la raid. El original miraba siempre al 1:
-- si el 1 ya habia salido, el otro se quedaba sin el sonido ni la sombra del helicoptero.
function LXEM.raidState()
    for _, entry in ipairs(LXEM.locals()) do
        local data = LXEM.state(entry.num)
        if data.isParticipant == true and not entry.player:isDead() then return data end
    end
    return ExtractionMode.ClientState or {}
end

-- Otro jugador local que sigue en plena extraccion y tiene que seguir oyendo la musica.
function LXEM.musicHeir(player)
    local config = ExtractionMode.Config
    for _, entry in ipairs(LXEM.locals()) do
        local data = LXEM.state(entry.num)
        if entry.player ~= player and not entry.player:isDead() and data.isParticipant == true
            and (data.state == config.STATE_EXTRACTING or data.state == config.STATE_BOARDING) then
            return entry.player
        end
    end
    return nil
end

-- Volumen segun el jugador local mas cercano a la zona, no segun quien recibio el aviso.
local listener = {} -- se reusa: esto corre en cada tick mientras suena
function LXEM.musicFactor(audio, factor)
    local best = factor(audio)
    for _, entry in ipairs(LXEM.locals()) do
        if entry.player ~= audio.player and LXEM.state(entry.num).isParticipant == true then
            listener.player, listener.site = entry.player, audio.site
            best = math.max(best, factor(listener))
        end
    end
    listener.player, listener.site = nil, nil
    return best
end

return LXEM
