--[[
    LX_Extraction_mode_Splitscreen_gamepad - menos trabajo por casilla, por zombi y por segundo.

    De donde salian los tirones en pantalla dividida (medido con _claude_work/scripts/medir_extraction.sh):
      - Al cargar mapa, cinco archivos del original averiguaban por CADA casilla si era del refugio, y cada
        uno volvia a resolver de quien es el refugio, sus reglas y su posicion. Con los jugadores separados
        se carga el doble de mapa. Aca se compara la posicion una sola vez y, lejos del refugio, nada mas.
      - Si cerca de una zona de helicoptero no hay un claro, la busqueda (9.400 casillas) se repetia
        entera cada segundo. Aca espera cada vez mas entre un intento y otro.
      - Por cada zombi y en cada cuadro se preguntaban cinco cosas que solo tienen los bandidos.
]]

LXEM = LXEM or {} -- lo carga LXEM_Core al final

-- La corriente se propaga hasta 100 casillas mas alla de la celda del refugio.
local MARGIN = 120

local known, areas = nil, {} -- minX, minY, maxX, maxY de cada refugio

-- true si (x, y) esta en la celda de algun refugio o cerca. Sin refugios registrados todavia, tambien.
function LXEM.nearHideout(x, y)
    local hideouts = ExtractionMode and ExtractionMode.Hideouts
    if hideouts == nil then return true end
    local list = hideouts.all() -- es la misma tabla mientras no cambie
    if list ~= known then
        known = list
        areas = {}
        local size = ExtractionMode.Config.MAP_CELL_SIZE
        for _, record in ipairs(list) do
            local area = { record.cellX * size - MARGIN, record.cellY * size - MARGIN,
                (record.cellX + 1) * size + MARGIN, (record.cellY + 1) * size + MARGIN }
            if #areas < 4 then
                areas[#areas + 1] = area
            else -- un servidor con un refugio por jugador: todos juntos, fuera del mapa
                local last = areas[4]
                last[1], last[2] = math.min(last[1], area[1]), math.min(last[2], area[2])
                last[3], last[4] = math.max(last[3], area[3]), math.max(last[4], area[4])
            end
        end
    end
    if #areas == 0 then return true end
    for index = 1, #areas do
        local area = areas[index]
        if x >= area[1] and x < area[3] and y >= area[2] and y < area[4] then return true end
    end
    return false
end

local watchers, complained = {}, {}

local function onSquare(square)
    if square ~= nil and not LXEM.nearHideout(square:getX(), square:getY()) then return end
    for index = 1, #watchers do
        local ok, err = pcall(watchers[index], square)
        if not ok and not complained[index] then
            complained[index] = true
            LXEM.log("casilla del refugio: " .. tostring(err))
        end
    end
end

-- En lugar de Events.LoadGridsquare.Add para lo que solo mira el refugio.
function LXEM.onHideoutSquare(handler)
    if #watchers == 0 then Events.LoadGridsquare.Add(onSquare) end
    watchers[#watchers + 1] = handler
end

-- true si no es un bandido ni tiene una orden de Extraction Mode. Solo sin servidor: ahi las ordenes
-- llegan por la red y no estan en el zombi.
local alone = nil
function LXEM.plainZombie(zombie)
    if alone == nil then alone = LXEM.offline() end
    if not alone or zombie == nil then return false end
    if zombie.hasModData and not zombie:hasModData() then return true end
    local data = zombie:getModData()
    return data.brain == nil and data.ExtractionModeBanditSprinterOrder == nil
end

-- Cuando volver a buscar un claro para un punto que no lo tenia: a los 5, 10, 20 y despues cada 60 s.
local searches = {}
function LXEM.searchDue(point)
    local entry = searches[tostring(point.x) .. ":" .. tostring(point.y)]
    return entry == nil or LXEM.now() >= entry.at or entry.at - LXEM.now() > 60000
end

function LXEM.searchFailed(point)
    -- Con el centro sin cargar todavia no se busco nada: se vuelve a mirar al segundo siguiente.
    local cell = getCell and getCell()
    if cell == nil or cell:getGridSquare(math.floor(point.x), math.floor(point.y), math.floor(point.z or 0)) == nil then return end
    local key = tostring(point.x) .. ":" .. tostring(point.y)
    local wait = searches[key] and math.min(60000, searches[key].wait * 2) or 5000
    searches[key] = { wait = wait, at = LXEM.now() + wait }
end

return LXEM
