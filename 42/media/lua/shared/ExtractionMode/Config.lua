-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Config.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/Config.lua", {
    {
        id = "destino_abastecer",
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
        count = 1,
        find = [=[
    if mode == nil then mode = Config.value("RaidMode") end
]=],
        repl = [=[
    if mode == nil then mode = LXEM.road.raidMode(Config.value("RaidMode")) end
]=],
    },
    {
        id = "refugio_real_limites",
        count = 1,
        find = [=[
function Config.hideoutCellBounds(value)
    local point = Config.hideout(value)
]=],
        repl = [=[
function Config.hideoutCellBounds(value)
    local point = Config.hideout(value)
    local lxemBounds = LXEM.base.bounds(point)
    if lxemBounds then return lxemBounds end
]=],
    },
    {
        id = "refugio_real_isHideoutGarageDoorSquare",
        count = 1,
        find = [=[
function Config.isHideoutGarageDoorSquare(square)
    if square == nil then return false end
]=],
        repl = [=[
function Config.isHideoutGarageDoorSquare(square)
    if square == nil or LXEM.base.on() then return false end
]=],
    },
    {
        id = "refugio_real_isHideoutGarageProtectedSquare",
        count = 1,
        find = [=[
function Config.isHideoutGarageProtectedSquare(square)
    if square == nil then return false end
]=],
        repl = [=[
function Config.isHideoutGarageProtectedSquare(square)
    if square == nil or LXEM.base.on() then return false end
]=],
    },
})
