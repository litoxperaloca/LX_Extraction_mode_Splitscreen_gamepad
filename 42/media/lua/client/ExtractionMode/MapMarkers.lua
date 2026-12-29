-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/MapMarkers.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/MapMarkers.lua", {
    {
        id = "estado_del_dueno_a",
        group = "mapas",
        count = 1,
        find = [=[
function Overlay:prerender()
    local data = ExtractionMode.ClientState or {}
]=],
        repl = [=[
function Overlay:prerender()
    local data = LXEM.state(self.playerNum)
]=],
    },
    {
        id = "estado_del_dueno_b",
        group = "mapas",
        count = 1,
        find = [=[
function Overlay:renderSites()
    local data = ExtractionMode.ClientState or {}
]=],
        repl = [=[
function Overlay:renderSites()
    local data = LXEM.state(self.playerNum)
]=],
    },
    {
        id = "limite_segun_su_dueno",
        group = "mapas",
        count = 1,
        find = [=[
        local player = getPlayer and getPlayer()
        local outside = ]=],
        repl = [=[
        local player = LXEM.player(self.playerNum)
        local outside = ]=],
    },
    {
        id = "mapa_y_minimapas_por_jugador",
        group = "mapas",
        count = 1,
        find = [=[
Events.OnTick.Add(attachOverlays)
]=],
        repl = [=[
local function lxemOwn(instanceKey, playerNum)
    local overlay = ExtractionMode[instanceKey]
    if overlay then overlay.playerNum = playerNum end
end

-- Reemplaza a attachOverlays: el mapa grande sigue al jugador que lo abrio, cada
-- jugador marca su minimapa y se revisa 10 veces por segundo en vez de cada tick.
local function lxemAttachOverlays()
    if not LXEM.every("mapOverlays", 100) then return end
    local map = ISWorldMap_instance
    local reader = map and tonumber(map.playerNum) or 0
    if map and map:isVisible() and raidOverlayIsActive(LXEM.state(reader)) then
        attachOverlayToMap(map, "MapOverlayInstance", false)
        lxemOwn("MapOverlayInstance", reader)
    else
        detachOverlay("MapOverlayInstance")
    end
    for _, entry in ipairs(LXEM.locals()) do
        local key = "MiniMapOverlayInstance" .. (entry.num > 0 and tostring(entry.num) or "")
        if raidOverlayIsActive(LXEM.state(entry.num)) then
            local miniMap = getPlayerMiniMap and getPlayerMiniMap(entry.num) or nil
            attachOverlayToMap(miniMap and miniMap.inner or nil, key, true)
            lxemOwn(key, entry.num)
        else
            detachOverlay(key)
        end
    end
end

Events.OnTick.Add(lxemAttachOverlays)
]=],
    },
    {
        id = "marca_del_refugio",
        count = 1,
        find = [=[
    for _, site in ipairs(data.extractionSites or {}) do
        local x = self.map.mapAPI]=],
        repl = [=[
    LXEM.road.drawMap(self, data)
    for _, site in ipairs(data.extractionSites or {}) do
        local x = self.map.mapAPI]=],
    },
})
