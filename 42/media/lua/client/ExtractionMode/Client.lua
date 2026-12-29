-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/Client.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/Client.lua", {
    {
        id = "mensaje_a_quien_corresponde",
        count = 1,
        find = [=[
function Client.showMessage(message, isError)
    announce(message, isError == true)
]=],
        repl = [=[
function Client.showMessage(message, isError, player)
    announce(message, isError == true, nil, nil, player)
]=],
    },
    {
        id = "pista_bengala_al_jugador",
        count = 1,
        find = [=[
                        "Hold Aim, then press Attack to fire the extraction flare."), false)
]=],
        repl = [=[
                        "Hold Aim, then press Attack to fire the extraction flare."), false, nil, nil, player)
]=],
    },
    {
        id = "admin_por_jugador",
        group = "admin",
        count = "*",
        find = [=[
        local panel = ExtractionMode.AdminPanelInstance
]=],
        repl = [=[
        local panel = LXEM.panel("admin", targetPlayer)
]=],
    },
    {
        id = "admin_por_jugador_estado",
        group = "admin",
        count = 1,
        find = [=[
        if panel and targetPlayer == getSpecificPlayer(0) then panel:receive(args) end
        return
    end
    if command == "AdminBanditFeedback"]=],
        repl = [=[
        if panel then panel:receive(args) end
        return
    end
    if command == "AdminBanditFeedback"]=],
    },
    {
        id = "admin_por_jugador_avisos",
        group = "admin",
        count = 1,
        find = [=[
        if panel and panel.bandits and targetPlayer == getSpecificPlayer(0) then
]=],
        repl = [=[
        if panel and panel.bandits then
]=],
    },
    {
        id = "musica_sigue_para_el_otro",
        count = 1,
        find = [=[
        if extractionMusicShouldContinue then Client.updateExtractionMusic(player)
        else stopExtractionMusicOverride() end
]=],
        repl = [=[
        if extractionMusicShouldContinue then Client.updateExtractionMusic(player)
        else
            extractionMusicOverride.player = LXEM.musicHeir(player)
            if extractionMusicOverride.player == nil then stopExtractionMusicOverride() end
        end
]=],
    },
    {
        id = "musica_por_el_mas_cercano",
        count = 1,
        find = [=[
extractionMusicVolumeFactor(percent) * extractionMusicDistanceFactor(extractionMusicOverride)]=],
        repl = [=[
extractionMusicVolumeFactor(percent)
                * LXEM.musicFactor(extractionMusicOverride, extractionMusicDistanceFactor)]=],
    },
    {
        id = "menu_contextual_completo",
        count = 1,
        find = [=[
    local data = Client.stateFor(player)
    if data.state == Config.STATE_HIDEOUT then
        context:addOption(]=],
        repl = [=[
    local data = Client.stateFor(player)
    -- El menu propio trae todo; en la incursion ademas quedan a mano las opciones urgentes
    -- del original (bengala, subir al helicoptero).
    if LXEM.menu and LXEM.menuWanted(playerNum) and LXEM.menu.attach(playerNum, context)
        and not (LXEM.inRaid(data) and data.isParticipant == true) then return end
    if data.state == Config.STATE_HIDEOUT then
        context:addOption(]=],
    },
    {
        id = "servicios_a_quien_los_pidio",
        count = 1,
        find = [=[
    if command == "BarterServices" then
        local panel = ExtractionMode.QuestPanelInstance
        if panel and (not targetPlayer or panel.playerNum == targetPlayer:getPlayerNum()) then
]=],
        repl = [=[
    if command == "BarterServices" then
        LXEM.serviceOptions = LXEM.serviceOptions or {}
        LXEM.serviceOptions[LXEM.num(targetPlayer)] = args.options or {}
        local panel = LXEM.panel("quest", targetPlayer)
        if panel then
]=],
    },
    {
        id = "casillas_solo_del_refugio",
        count = 1,
        find = [=[
if Events.LoadGridsquare then Events.LoadGridsquare.Add(Client.onLoadHideoutPowerSquare) end
]=],
        repl = [=[
if Events.LoadGridsquare then LXEM.onHideoutSquare(Client.onLoadHideoutPowerSquare) end
]=],
    },
})
