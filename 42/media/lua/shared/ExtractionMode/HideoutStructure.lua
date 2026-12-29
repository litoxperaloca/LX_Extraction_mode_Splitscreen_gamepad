-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/HideoutStructure.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/HideoutStructure.lua", {
    {
        id = "refugio_real_sin_cascara",
        count = 1,
        find = [=[
function Structure.isInside(square)
    if square == nil then return false end
    local hideout = Config.hideout(square)
]=],
        repl = [=[
function Structure.isInside(square)
    if square == nil then return false end
    local hideout = Config.hideout(square)
    if LXEM.base.is(hideout) then return false end
]=],
    },
})
