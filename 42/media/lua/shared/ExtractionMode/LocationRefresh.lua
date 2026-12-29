-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/LocationRefresh.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/LocationRefresh.lua", {
    {
        id = "refugio_real_no_se_renueva",
        count = 1,
        find = [=[
local function protectedSquare(square)
]=],
        repl = [=[
local function protectedSquare(square)
    if LXEM.base.protects(square) then return true end
]=],
    },
})
