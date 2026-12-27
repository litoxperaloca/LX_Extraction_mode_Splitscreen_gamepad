-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Logistics.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/Logistics.lua", {
    {
        id = "abastecer_siempre_disponible",
        count = 1,
        find = [=[
function Logistics.isTownAvailable(data, townKey)
    local wanted = tostring(townKey or "")
]=],
        repl = [=[
function Logistics.isTownAvailable(data, townKey)
    local wanted = tostring(townKey or "")
    if LXEM.road.townAvailable(wanted) then return true end
]=],
    },
})
