-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/ShadowcopterCompatibility.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/ShadowcopterCompatibility.lua", {
    {
        id = "quien_sigue_en_la_raid",
        count = 1,
        find = [=[
local function visiblePickups()
    local data = ExtractionMode.ClientState or {}
]=],
        repl = [=[
local function visiblePickups()
    local data = LXEM.raidState()
]=],
    },
})
