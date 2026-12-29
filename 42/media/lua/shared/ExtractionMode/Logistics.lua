-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/Logistics.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/Logistics.lua", {
    {
        id = "una_muerte_no_cierra_el_destino",
        count = 1,
        find = [=[
local function deathBlockPhase(data, townKey)
    local mode = Config.raidDeathLocationBlockMode()
]=],
        repl = [=[
local function deathBlockPhase(data, townKey)
    if LXEM.staysOpen(townKey) then return nil end
    local mode = Config.raidDeathLocationBlockMode()
]=],
    },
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
