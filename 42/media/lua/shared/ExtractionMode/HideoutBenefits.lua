-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/HideoutBenefits.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/HideoutBenefits.lua", {
    {
        id = "calefaccion_cada_5s",
        count = 1,
        find = [=[
local HEAT_REFRESH_INTERVAL_MS = 1000
]=],
        repl = [=[
local HEAT_REFRESH_INTERVAL_MS = 5000
]=],
    },
})
