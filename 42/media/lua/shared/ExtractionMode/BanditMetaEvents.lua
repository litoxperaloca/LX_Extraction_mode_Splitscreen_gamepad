-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/BanditMetaEvents.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/BanditMetaEvents.lua", {
    {
        id = "respuesta_al_pedido",
        group = "helicoptero",
        count = 1,
        find = [=[
    if ZombRand(10000)>=1000 then return false end
]=],
        repl = [=[
    if LXEM.war.fights() then return LXEM.war.respond(data,players,player,site,Meta.trigger) end
    if ZombRand(10000)>=1000 then return false end
]=],
    },
    {
        id = "bandidos_que_ya_lo_pidieron",
        count = 1,
        find = [=[
math.min(100,tonumber(C.value("BanditMetaExtractionChancePercent")) or 5))*100 then
]=],
        repl = [=[
math.min(100,LXEM.war.siteChance(tonumber(C.value("BanditMetaExtractionChancePercent")) or 5)))*100 then
]=],
    },
    {
        id = "ordenes_nuevas",
        group = "helicoptero",
        count = 1,
        find = [=[
    local meta=group.meta
    if not meta then return end
    local remove={}
]=],
        repl = [=[
    local meta=group.meta
    if not meta then return end
    if meta.lxemDirty then meta.lxemDirty=nil; return nil,true end
    local remove={}
]=],
    },
    {
        id = "subieron_bandidos",
        needs = "helicoptero",
        count = 1,
        find = [=[
            return remove,changed
        elseif data.state~=C.STATE_EXTRACTING]=],
        repl = [=[
            LXEM.war.boarded(data,remove)
            return remove,changed
        elseif data.state~=C.STATE_EXTRACTING]=],
    },
    {
        id = "disparar_al_helicoptero",
        group = "helicoptero",
        count = 1,
        find = [=[
    local home=brain.bornCoords or meta.anchor
]=],
        repl = [=[
    local home=meta.lxemHome or brain.bornCoords or meta.anchor
    if meta.lxemRole=="antiair" then
        local shot=LXEM.war.antiAir(zombie,order,brain)
        if shot then return {status=true,next="Main",tasks=shot} end
    end
]=],
    },
})
