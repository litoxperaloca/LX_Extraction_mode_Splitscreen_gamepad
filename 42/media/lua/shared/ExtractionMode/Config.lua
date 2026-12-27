-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Config.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/Config.lua", {
    {
        id = "destino_abastecer",
        group = "camino",
        count = 1,
        find = [=[
function Config.town(key)
    key = tostring(key or "")
]=],
        repl = [=[
function Config.town(key)
    key = tostring(key or "")
    if key == "lxem_supply" then return LXEM.road.supplyTown() end
]=],
    },
    {
        id = "viajando_todo_el_mapa_vale",
        group = "camino",
        count = 1,
        find = [=[
function Config.pointInsideRaidArea(data, point)
    if not Config.isFreeRoam(data) then
]=],
        repl = [=[
function Config.pointInsideRaidArea(data, point)
    if not Config.isFreeRoam(data) and not LXEM.road.on(data) then
]=],
    },
    {
        id = "modo_elegido",
        group = "camino",
        count = 1,
        find = [=[
    if mode == nil then mode = Config.value("RaidMode") end
]=],
        repl = [=[
    if mode == nil then mode = LXEM.road.raidMode(Config.value("RaidMode")) end
]=],
    },
})
