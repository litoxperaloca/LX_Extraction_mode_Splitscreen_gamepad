-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/GarageMapWarning.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/GarageMapWarning.lua", {
    {
        id = "en_su_mitad",
        group = "aviso",
        count = 1,
        find = [=[
    local core = getCore and getCore() or nil
    local screenWidth = core and core:getScreenWidth() or 1280
    local screenHeight = core and core:getScreenHeight() or 720
]=],
        repl = [=[
    local screenLeft, screenTop, screenWidth, screenHeight = LXEM.viewport(player)
]=],
    },
    {
        id = "en_su_mitad_x",
        group = "aviso",
        count = 1,
        find = [=[
        math.floor((screenWidth - width) / 2),
]=],
        repl = [=[
        math.floor(screenLeft + (screenWidth - width) / 2),
]=],
    },
    {
        id = "en_su_mitad_y",
        group = "aviso",
        count = 1,
        find = [=[
        math.floor((screenHeight - height) / 2),
]=],
        repl = [=[
        math.floor(screenTop + (screenHeight - height) / 2),
]=],
    },
    {
        id = "con_mando",
        group = "cierre",
        count = 1,
        find = [=[
    Warning.dialog = dialog
]=],
        repl = [=[
    Warning.dialog = dialog
    LXEM.openModal(dialog, player:getPlayerNum(), nil)
]=],
    },
    {
        id = "no_robar_el_foco",
        group = "cierre",
        count = 1,
        find = [=[
        window:destroy()
]=],
        repl = [=[
        LXEM.dismissModal(window)
]=],
    },
})
