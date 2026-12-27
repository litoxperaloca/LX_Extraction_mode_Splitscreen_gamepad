-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/BanditsIntegration.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/BanditsIntegration.lua", {
    {
        id = "grupo_asegurado",
        group = "asegurado",
        count = 1,
        find = [=[
    scheduleNextEncounter(data,nil,provider)
end
]=],
        repl = [=[
    scheduleNextEncounter(data,nil,provider)
    LXEM.war.begin(data)
end
]=],
    },
    {
        id = "grupo_asegurado_sin_tirada",
        group = "asegurado",
        count = 1,
        find = [=[
            if roll >= math.floor(chance * 100) then
]=],
        repl = [=[
            if roll >= math.floor(chance * 100) and not LXEM.war.owed(data) then
]=],
    },
    {
        id = "grupo_asegurado_listo",
        group = "asegurado",
        count = 1,
        find = [=[
            scheduleNextEncounter(data, "a successful attack")
]=],
        repl = [=[
            LXEM.war.paid(data)
            scheduleNextEncounter(data, "a successful attack")
]=],
    },
    {
        id = "sin_bandidos_en_el_viaje",
        count = 1,
        find = [=[
    if not activeRaid then return end
    if tonumber(data.banditEncounterRaidId) ~= tonumber(data.raidId) then
]=],
        repl = [=[
    if not activeRaid or LXEM.road.travelling(data) then return end
    if tonumber(data.banditEncounterRaidId) ~= tonumber(data.raidId) then
]=],
    },
})
