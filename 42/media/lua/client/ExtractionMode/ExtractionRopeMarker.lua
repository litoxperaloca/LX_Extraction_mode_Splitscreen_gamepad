-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/ExtractionRopeMarker.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/ExtractionRopeMarker.lua", {
    {
        id = "a_no_embarca_con_panel_abierto",
        count = 1,
        find = [=[
            if interactDown and interactHeldByPlayer[playerNum] ~= true then
]=],
        repl = [=[
            local padFree = LXEM.padFree(playerNum)
            if interactDown and interactHeldByPlayer[playerNum] ~= true and padFree then
]=],
    },
    {
        id = "marcador_por_jugador",
        count = 1,
        find = [=[
Events.OnTick.Add(updateMarkers)
]=],
        repl = [=[
-- Reemplaza a updateMarkers, que solo miraba al jugador 1: un circulo por soga y una
-- flecha por cada jugador que la necesita, revisado 10 veces por segundo.
local function lxemUpdateMarkers()
    if not LXEM.every("ropeMarkers", 100) then return end
    local desired = {}
    local function add(rope, entry)
        if not rope then return end
        local key = tostring(rope.x) .. ":" .. tostring(rope.y) .. ":" .. tostring(rope.z or 0)
        local want = desired[key]
        if want == nil then
            want = { rope = rope, players = {}, who = "" }
            desired[key] = want
        end
        if entry then
            want.players[#want.players + 1] = entry.player
            want.who = want.who .. tostring(entry.num) .. ","
        end
    end
    local arrows = not ExtractionMode.ViewpointCompatibility.worldViewActive()
    for _, entry in ipairs(LXEM.locals()) do
        local data = LXEM.state(entry.num)
        if data.isParticipant == true and not entry.player:isDead() then
            if data.state == Config.STATE_BOARDING then add(data.extractionRope, arrows and entry or nil) end
            for _, pickup in ipairs(data.nearbyExtractions or {}) do
                if pickup.state == Config.STATE_BOARDING then add(pickup.extractionRope, nil) end
            end
        end
    end
    for key, entry in pairs(LXEM.snapshot(markers)) do
        if not desired[key] or desired[key].who ~= entry.who then
            removeMarker(entry)
            markers[key] = nil
        end
    end
    for key, want in pairs(desired) do
        local rope = want.rope
        local square = getCell() and getCell():getGridSquare(
            math.floor(rope.x), math.floor(rope.y), math.floor(rope.z or 0))
        if not square then
            if markers[key] then removeMarker(markers[key]); markers[key] = nil end
        elseif not markers[key] then
            local made = {}
            local entry = { who = want.who, arrow = { remove = function()
                for _, one in ipairs(made) do one:remove() end
            end } }
            local ok = pcall(function()
                entry.marker = getWorldMarkers():addGridSquareMarker(square, 0.95, 0.72, 0.12, true, 1.25)
                entry.marker:setScaleCircleTexture(true)
                for _, player in ipairs(want.players) do
                    made[#made + 1] = getWorldMarkers():addDirectionArrow(player, rope.x, rope.y,
                        rope.z or 0, "Item_Rope2", 0.95, 0.72, 0.12, 1.0)
                end
            end)
            if ok then markers[key] = entry else removeMarker(entry) end
        end
    end
end

Events.OnTick.Add(lxemUpdateMarkers)
]=],
    },
})
