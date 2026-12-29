-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/RaidThreatAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/RaidThreatAuthority.lua", {
    {
        id = "refugio_real_sin_limpieza",
        count = 1,
        find = [=[
local function zombieInsideHideoutCell(zombie, bounds)
    if zombie == nil then return false end
]=],
        repl = [=[
local function zombieInsideHideoutCell(zombie, bounds)
    if zombie == nil or LXEM.base.on() then return false end
]=],
    },
})
