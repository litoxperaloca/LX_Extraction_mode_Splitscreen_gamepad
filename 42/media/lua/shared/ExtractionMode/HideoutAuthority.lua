-- LX_Extraction_mode_Splitscreen_gamepad: lee el ORIGINAL de Extraction Mode instalado
-- (media/lua/shared/ExtractionMode/HideoutAuthority.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_extraction_split.py: no editar a mano.
require "LXEM_Core"

return LXEM.Load("media/lua/shared/ExtractionMode/HideoutAuthority.lua", {
    {
        id = "refugio_real_sin_generador",
        count = 1,
        find = [=[
    local data = Runtime.currentStore()
    HideoutUtilities.refreshIndexed(Config.hideout(), generatorPowered(data),
        Upgrades.isInstalled(data.upgrades, "lighting"), activate == true, maintainLights, true)
]=],
        repl = [=[
    local data = Runtime.currentStore()
    if LXEM.base.townPower(generatorPowered(data)) then return end
    HideoutUtilities.refreshIndexed(Config.hideout(), generatorPowered(data),
        LXEM.base.on() or Upgrades.isInstalled(data.upgrades, "lighting"), activate == true, maintainLights, true)
]=],
    },
})
