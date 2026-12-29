-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Hideouts.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/Hideouts.lua", {
    {
        id = "refugio_real_celda",
        count = 1,
        find = [=[
function Hideouts.atCoordinates(x, y)
    local key = Hideouts.keyAt(x, y)
    return key and records()[key] or nil
]=],
        repl = [=[
function Hideouts.atCoordinates(x, y)
    local key = Hideouts.keyAt(x, y)
    local record = key and records()[key] or nil
    if LXEM.base.outside(record, x, y) then return nil end
    return record
]=],
    },
})
