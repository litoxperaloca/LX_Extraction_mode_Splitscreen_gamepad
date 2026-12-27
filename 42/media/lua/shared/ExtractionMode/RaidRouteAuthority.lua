-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/RaidRouteAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/RaidRouteAuthority.lua", {
    {
        id = "libre_sin_helicoptero_en_casa",
        group = "casa",
        count = 1,
        find = [=[
        if Config.isMainTown(key) then
]=],
        repl = [=[
        if Config.isMainTown(key) and not LXEM.road.skipSite(key) then
]=],
    },
    {
        id = "libre_sin_helicoptero_en_casa_b",
        group = "casa",
        count = 1,
        find = [=[
        if Config.isMainTown(key) and not seen[key] then missing = true; break end
]=],
        repl = [=[
        if Config.isMainTown(key) and not seen[key] and not LXEM.road.skipSite(key) then missing = true; break end
]=],
    },
})
