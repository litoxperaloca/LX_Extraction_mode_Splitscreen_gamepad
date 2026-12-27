-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/RaidQuestAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/RaidQuestAuthority.lua", {
    {
        id = "premio_a_quien_entrega",
        group = "premio",
        count = 1,
        find = [=[
function QuestAuthority.grantQuestItemRewards(data, owner, definition)
]=],
        repl = [=[
function QuestAuthority.grantQuestItemRewards(data, owner, definition, preferred)
]=],
    },
    {
        id = "premio_a_quien_entrega_orden",
        group = "premio",
        count = 1,
        find = [=[
    if #itemRewards == 0 then return end
    for _, recipient in ipairs(activePlayers()) do
]=],
        repl = [=[
    if #itemRewards == 0 then return end
    -- En pantalla dividida el registro es compartido y se lo lleva el primero de la lista.
    local recipients = {}
    if preferred ~= nil then recipients[1] = preferred end
    for _, other in ipairs(activePlayers()) do
        if other ~= preferred then recipients[#recipients + 1] = other end
    end
    for _, recipient in ipairs(recipients) do
]=],
    },
    {
        id = "visita_solo_si_llego",
        count = 1,
        find = [=[
    data.questVisitSuccessfulRaidIds[owner.key] = raidId
    return true
]=],
        repl = [=[
    if not LXEM.road.visited(data, player) then return false end
    data.questVisitSuccessfulRaidIds[owner.key] = raidId
    return true
]=],
    },
})
