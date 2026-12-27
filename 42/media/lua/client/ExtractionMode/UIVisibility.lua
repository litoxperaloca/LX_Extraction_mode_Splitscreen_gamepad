-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/UIVisibility.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/UIVisibility.lua", {
    {
        id = "hud_por_jugador",
        count = 1,
        find = [=[
    local hud = ExtractionMode.HUDInstance
    if hud then
        hud:setVisible(Visibility.canOpen(0)
            and (not ISUIHandler or ISUIHandler.allUIVisible ~= false))
    end
]=],
        repl = [=[
    LXEM.updateHuds(Visibility.canOpen)
]=],
    },
    {
        id = "recorrer_copia",
        count = 2,
        find = [=[
    for panel, entry in pairs(windows) do
]=],
        repl = [=[
    for panel, entry in pairs(LXEM.snapshot(windows)) do
]=],
    },
    {
        id = "muerte_por_jugador",
        count = 1,
        find = [=[
    if player == playerAt(0) and ExtractionMode.HUDInstance then
        ExtractionMode.HUDInstance:setVisible(false)
    end
]=],
        repl = [=[
    LXEM.updateHuds(Visibility.canOpen)
]=],
    },
    {
        id = "ventanas_con_foco_y_tamano",
        group = "ventanas",
        count = 1,
        find = [=[
    Visibility.updateHUD()
end
]=],
        repl = [=[
    LXEM.tendWindows(windows, dismiss)
    Visibility.updateHUD()
end
]=],
    },
    {
        id = "ventana_mas_nueva",
        group = "ventanas",
        count = 1,
        find = [=[
    local entry = { playerNum = playerNum, player = playerAt(playerNum), close = close }
]=],
        repl = [=[
    local entry = { playerNum = playerNum, player = playerAt(playerNum), close = close, lxemAt = LXEM.now() }
]=],
    },
})
