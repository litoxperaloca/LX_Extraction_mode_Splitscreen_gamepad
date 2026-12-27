-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/GarageAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/GarageAuthority.lua", {
    {
        id = "llaves_a_un_vivo",
        count = 1,
        find = [=[
        if username ~= "" then result[username] = player end
]=],
        repl = [=[
        if username ~= "" and not player:isDead() and result[username] == nil then
            result[username] = player
        end
]=],
    },
})
