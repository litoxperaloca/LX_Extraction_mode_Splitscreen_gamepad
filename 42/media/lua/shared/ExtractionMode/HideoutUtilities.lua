-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/HideoutUtilities.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/HideoutUtilities.lua", {
    {
        id = "refugio_real_luz_del_pueblo",
        count = 1,
        find = [=[
function Utilities.ensureGridIsolation(powered, hideout)
]=],
        repl = [=[
function Utilities.ensureGridIsolation(powered, hideout)
    -- Es un edificio del pueblo: no se le corta la luz ni el agua de la calle.
    if LXEM.base.is(hideout or Config.hideout()) then powered = true end
]=],
    },
    {
        id = "refugio_real_solo_el_edificio",
        count = 1,
        find = [=[
    z = z or square:getZ()
    if math.floor(z) ~= math.floor(tonumber(hideout.z) or 0) then return false end
]=],
        repl = [=[
    z = z or square:getZ()
    if math.floor(z) ~= math.floor(tonumber(hideout.z) or 0) then return false end
    if LXEM.base.is(hideout) then return LXEM.base.inside(x or square:getX(), y or square:getY()) end
]=],
    },
})
