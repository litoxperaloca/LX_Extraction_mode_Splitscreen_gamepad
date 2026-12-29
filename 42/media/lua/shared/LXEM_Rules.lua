--[[
    LX_Extraction_mode_Splitscreen_gamepad - reglas de la partida.

    Refugio en el mapa, bandidos y victoria en helicoptero se prenden y se apagan en las opciones del
    mod, que valen para todas las partidas. Aca cada partida puede elegir lo suyo desde el refugio
    (menu Extraction Mode -> Reglas de esta partida). Lo que no se toca sigue a las opciones.

    Se guarda con la partida, en su ModData. Una salida en curso termina con la regla con la que empezo.
    Solo sin servidor: en un servidor mandan las opciones de su dueno.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

local STORE = "LXEM_Rules"

-- En el orden en que se muestran: nombre en LXEM.options, clave del texto y texto de reemplazo.
LXEM.RULES = {
    { "mapHideout", "UI_LXEM_road", "Hideout on the map" },
    { "raidBandits", "UI_LXEM_bandits", "Bandits in every raid" },
    { "banditsHeli", "UI_LXEM_heli", "Bandits fight over the helicopter" },
    { "heliWins", "UI_LXEM_win", "Leaving by helicopter wins the game" },
    { "biteCheck", "UI_LXEM_bite", "No boarding while bitten" },
    { "deathCloses", "UI_LXEM_deathcloses", "A death closes that destination" },
    { "sieges", "UI_LXEM_sieges", "Attacks on the real hideout" },
    { "civilians", "UI_LXEM_civilians", "Civilians asking for help" },
}
LXEM.RAID_MODES = {
    { "UI_LXEM_mode_save", "The one this save has" },
    { "UI_LXEM_mode_normal", "Normal raids" },
    { "UI_LXEM_mode_roam", "Free Roam" },
}

-- Lo que eligio esta partida. Se pregunta en cada cuadro, por eso queda a mano mientras dura.
local saved = nil

local function load()
    saved = nil
    if LXEM.offline() and ModData and ModData.exists(STORE) then saved = ModData.getOrCreate(STORE) end
end

function LXEM.rule(name)
    if saved ~= nil and saved[name] ~= nil then return saved[name] end
    return LXEM.options[name]
end

-- true si esta partida se aparta de las opciones del mod en esa regla (o en alguna, sin nombre).
function LXEM.ruleIsOwn(name)
    if saved == nil then return false end
    if name ~= nil then return saved[name] ~= nil end
    for _, rule in ipairs(LXEM.RULES) do if saved[rule[1]] ~= nil then return true end end
    return saved.raidMode ~= nil
end

-- value = nil: volver a seguir las opciones del mod.
function LXEM.setRule(name, value)
    if not LXEM.offline() or not ModData then return end
    saved = saved or ModData.getOrCreate(STORE)
    saved[name] = value
end

function LXEM.resetRules()
    for _, rule in ipairs(LXEM.RULES) do LXEM.setRule(rule[1], nil) end
    LXEM.setRule("raidMode", nil)
end

-- El original cierra por un tiempo el pueblo donde murio alguien. De a dos en el mismo sillon eso deja al
-- otro sin poder ir a buscar las cosas, y "Salir..." ni siquiera es un pueblo: nunca se cierra.
function LXEM.staysOpen(townKey)
    if townKey == LXEM.road.SUPPLY then return true end
    return LXEM.offline() and LXEM.rule("deathCloses") ~= true
end

if Events and not LXEM.rulesHooked then
    LXEM.rulesHooked = true
    Events.OnInitGlobalModData.Add(load)
    Events.OnMainMenuEnter.Add(function() saved = nil end)
end

return LXEM
