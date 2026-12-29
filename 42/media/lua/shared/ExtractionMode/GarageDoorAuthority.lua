-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/GarageDoorAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/GarageDoorAuthority.lua", {
    {
        id = "refugio_real_sin_garage",
        count = 1,
        find = [=[
function Authority.tick(root)
    if root == nil then return false end
]=],
        repl = [=[
function Authority.tick(root)
    if root == nil or LXEM.base.is(ExtractionMode.Hideouts.point()) then return false end
]=],
    },
})
