-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/client/ExtractionMode/CampaignEpilogue.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXEM].
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/client/ExtractionMode/CampaignEpilogue.lua", {
    {
        id = "cualquier_jugador_vivo",
        group = "epilogo",
        count = 1,
        find = [=[
    if not ExtractionMode.UIVisibility.canOpen(0) then return end
    local existing = ExtractionMode.CampaignEpilogueInstance
]=],
        repl = [=[
    local viewer = nil
    for _, entry in ipairs(LXEM.locals()) do
        if viewer == nil and ExtractionMode.UIVisibility.canOpen(entry.num) then viewer = entry.num end
    end
    if viewer == nil then return end
    local existing = ExtractionMode.CampaignEpilogueInstance
    -- El aviso llega una vez por jugador local: el segundo reiniciaba el fundido.
    if existing and Util.nowMs() - existing.startedAt < FADE_TO_BLACK_MS then return existing end
]=],
    },
    {
        id = "cualquier_jugador_vivo_registro",
        group = "epilogo",
        count = 1,
        find = [=[
    ExtractionMode.UIVisibility.track(panel, 0, Epilogue.finish)
]=],
        repl = [=[
    ExtractionMode.UIVisibility.track(panel, viewer, Epilogue.finish)
]=],
    },
})
