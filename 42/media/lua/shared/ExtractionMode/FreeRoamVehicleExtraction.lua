-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/FreeRoamVehicleExtraction.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/FreeRoamVehicleExtraction.lua", {
    {
        id = "libre_sin_regreso_magico_en_auto",
        count = 1,
        find = [=[
local function active(data)
    return C.isFreeRoam(data) and (data.state == C.STATE_RAID
]=],
        repl = [=[
local function active(data)
    return C.isFreeRoam(data) and not LXEM.road.on(data) and (data.state == C.STATE_RAID
]=],
    },
})
