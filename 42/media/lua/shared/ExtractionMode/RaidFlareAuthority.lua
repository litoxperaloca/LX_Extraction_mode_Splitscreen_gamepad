-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/RaidFlareAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/RaidFlareAuthority.lua", {
    {
        id = "claro_sin_insistir",
        count = 1,
        find = [=[
    if point == nil or point.landValidated == true then return false end
    local clearance = math.max(0, tonumber(Config.value("RoutePointClearanceRadius")) or 6)
    local square = Util.openOutdoorLandSquareNear(point, maximumRadius, clearance)
    if square == nil then return false end
]=],
        repl = [=[
    if point == nil or point.landValidated == true or not LXEM.searchDue(point) then return false end
    local clearance = math.max(0, tonumber(Config.value("RoutePointClearanceRadius")) or 6)
    local square = Util.openOutdoorLandSquareNear(point, maximumRadius, clearance)
    if square == nil then LXEM.searchFailed(point); return false end
]=],
    },
})
