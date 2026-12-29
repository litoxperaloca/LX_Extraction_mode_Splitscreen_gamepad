-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/HideoutPower.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/HideoutPower.lua", {
    {
        id = "casillas_solo_del_refugio",
        count = 1,
        find = [=[
    if Events.LoadGridsquare then Events.LoadGridsquare.Add(Power.onLoadGridSquare) end
]=],
        repl = [=[
    if Events.LoadGridsquare then LXEM.onHideoutSquare(Power.onLoadGridSquare) end
]=],
    },
})
