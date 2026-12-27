-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/RaidRecovery.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/RaidRecovery.lua", {
    {
        id = "varado_en_el_camino",
        count = 1,
        find = [=[
raidMode = marker.raidMode or 1 }, point) then return false end
]=],
        repl = [=[
raidMode = LXEM.road.wanted() and 2 or marker.raidMode or 1 }, point) then return false end
]=],
    },
})
