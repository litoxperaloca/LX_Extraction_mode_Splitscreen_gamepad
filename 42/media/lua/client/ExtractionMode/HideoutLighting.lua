-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/HideoutLighting.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/HideoutLighting.lua", {
    {
        id = "aviso_con_jugador",
        group = "luz",
        count = 1,
        find = [=[
local function showLockedMessage(object)
]=],
        repl = [=[
local function showLockedMessage(object, who)
]=],
    },
    {
        id = "aviso_con_jugador_envio",
        group = "luz",
        count = 1,
        find = [=[
        ExtractionMode.Client.showMessage(message, true)
]=],
        repl = [=[
        ExtractionMode.Client.showMessage(message, true, LXEM.player(who))
]=],
    },
    {
        id = "aviso_accion",
        count = 1,
        find = [=[
            showLockedMessage(self.object)
]=],
        repl = [=[
            showLockedMessage(self.object, self.character)
]=],
    },
    {
        id = "aviso_menu",
        count = 1,
        find = [=[
    ISWorldObjectContextMenu.onToggleLight = function(worldobjects, light, player)
        if blockedTurnOn(light) then
            showLockedMessage(light)
]=],
        repl = [=[
    ISWorldObjectContextMenu.onToggleLight = function(worldobjects, light, player)
        if blockedTurnOn(light) then
            showLockedMessage(light, player)
]=],
    },
    {
        id = "aviso_boton",
        count = 1,
        find = [=[
    function ISButtonPrompt:cmdToggleLight(light)
        if blockedTurnOn(light) then
            showLockedMessage(light)
]=],
        repl = [=[
    function ISButtonPrompt:cmdToggleLight(light)
        if blockedTurnOn(light) then
            showLockedMessage(light, self.player)
]=],
    },
    {
        id = "refugio_real_luces_comunes",
        count = 1,
        find = [=[
function Lighting.switchInsideHideout(object)
]=],
        repl = [=[
function Lighting.switchInsideHideout(object)
    if LXEM.base.on() then return false end
]=],
    },
})
