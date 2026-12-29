--[[
    LX_Extraction_mode_Splitscreen_gamepad - menu contextual "Extraction Mode".

    Todo lo del modo desde el menu del mundo (clic derecho, o X con mando), para el jugador que
    lo abrio y sin pasar por las ventanas: destino, listo, mejoras, generador, misiones, trueques,
    garage y, en la incursion, zonas de extraccion, bengala y salida.

    Las condiciones y los textos salen de las mismas funciones que usan las ventanas del original
    (se les pide el calculo sin crear la ventana), asi que lo que se puede hacer aca es lo mismo
    que se puede hacer alla. La autoridad igual vuelve a validar cada orden.

    Cada submenu se llena recien cuando se lo resalta: abrir el menu del mundo no cuesta nada.
]]

require "LXEM_Core"

local M = {}
LXEM.menu = M

local GREEN, RED = " <RGB:0.6,1,0.6> ", " <RGB:1,0.45,0.4> "

local T = LXEM.text

local function L(key, fallback, ...)
    return ExtractionMode.Localization.get(key, fallback, ...)
end

local function send(n, command, args)
    local player = LXEM.player(n)
    if player and ExtractionMode.Client then ExtractionMode.Client.sendCommand(player, command, args or {}) end
end

-- =====================================================================
-- Piezas del menu
-- =====================================================================

local function action(menu, label, callback, enabled, reason)
    local option = menu:addOption(label, nil, function() callback() end)
    if enabled == false then option.notAvailable = true end
    if reason and reason ~= "" then
        local tip = ISWorldObjectContextMenu.addToolTip()
        tip.description = reason
        option.toolTip = tip
    end
    return option
end

-- Renglon informativo: gris, no hace nada.
local function info(menu, label)
    local option = menu:addOption(label, nil, nil)
    option.isDisabled = true
    return option
end

-- Submenu que se arma la primera vez que se resalta su opcion.
local function lazy(menu, label, fill)
    local option = menu:addOption(label, nil, nil)
    local sub = ISContextMenu:getNew(menu)
    menu:addSubMenu(option, sub)
    local filled = false
    option.onHighlightParams = {}
    option.onHighlight = function(_, _, highlighted)
        if not highlighted or filled then return end
        filled = true
        local ok, err = pcall(fill, sub)
        if not ok then LXEM.log("menu: " .. tostring(err)) end
        if sub:isEmpty() then info(sub, T("UI_LXEM_menu_empty", "Nothing here right now")) end
    end
    return option, sub
end

-- Detalle de una mision o mejora, con los mismos renglones y colores que su ventana.
local function flowTip(flow)
    local tip = ISWorldObjectContextMenu.addToolTip()
    local parts = {}
    for _, run in ipairs(flow.runs or {}) do
        local c = run.color or { 0.82, 0.82, 0.82 }
        parts[#parts + 1] = string.format(" <RGB:%.2f,%.2f,%.2f> ", c[1], c[2], c[3]) .. run.text
    end
    tip.description = table.concat(parts, " <LINE> ")
    return tip
end

-- Ventana "sin cuerpo": da acceso a los calculos del panel sin crearlo.
local function headless(class, n, data)
    return setmetatable({ playerNum = n, width = 560, actionWidth = 0, buttonHeight = 0,
        readOnlyRaid = LXEM.inRaid(data) }, { __index = class })
end

-- =====================================================================
-- Refugio
-- =====================================================================

local function fillTowns(menu, n, data)
    local config = ExtractionMode.Config
    for _, town in ipairs(data.townChoices or {}) do
        local refresh = town.locationRefresh and town.locationRefresh.blocked and town.activeRaidKey == nil
        local reason = town.deathBlocked == true and L("IGUI_ExtractionMode_RaidLocationRecentDeathUnavailable",
                "UNAVAILABLE: A player has died here recently")
            or refresh and town.locationRefresh.message
            or town.vehiclesBlocked == true and L("Tooltip_ExtractionMode_VehicleRouteBlocked",
                "Roaming Hordes covered the roads. Vehicles cannot enter or be recovered from this location.") or nil
        local label = config.townDisplayName(town.key, town.name)
        if LXEM.road.wanted() then
            label = T("UI_LXEM_menu_town_far", "%1 (%2 m)", label,
                LXEM.road.toTown(town.key, LXEM.road.DOOR.x, LXEM.road.DOOR.y) or "?")
        end
        local option = action(menu, label, function()
            send(n, "SelectTown", { townKey = town.key, activeRaidKey = town.activeRaidKey })
        end, not (town.deathBlocked == true or refresh
            or (town.vehiclesBlocked == true and data.playerInVehicle == true)), reason)
        if data.selectedTownKey == town.key
            and tostring(data.selectedJoinRaidKey or "") == tostring(town.activeRaidKey or "") then
            menu:setOptionChecked(option, true)
        end
    end
end

local function readyLabel(data)
    if data.canJoinFactionRaid == true then return L("IGUI_ExtractionMode_JoinRaid", "Join Raid") end
    if data.vehicleInsertionActive == true and data.vehicleInsertionHasDriver ~= true then
        return L("IGUI_ExtractionMode_DriverRequired", "Driver Required")
    end
    if data.canReady == false then
        return L("IGUI_ExtractionMode_EnterInsertionVehicle", "Enter Insertion Vehicle")
    end
    return data.selfReady and L("ContextMenu_ExtractionMode_CancelReady", "Cancel Raid Ready")
        or L("ContextMenu_ExtractionMode_Ready", "Ready for Raid")
end

local function addReady(menu, n, data)
    if data.selectedTownKey == nil then return end
    action(menu, readyLabel(data), function()
        if data.canJoinFactionRaid == true then
            send(n, "JoinFactionRaid")
        else
            send(n, "SetReady", { ready = data.selfReady ~= true, cycleId = data.pvpveCycleId })
        end
    end, data.canJoinFactionRaid == true or data.canReady ~= false)
    if data.canOptOut == true and data.canJoinFactionRaid ~= true then
        action(menu, data.selfOptedOut == true and L("IGUI_ExtractionMode_CancelOptOut", "Cancel Opt Out")
            or L("IGUI_ExtractionMode_OptOut", "Opt Out"), function()
            send(n, "SetOptOut", { optedOut = data.selfOptedOut ~= true })
        end)
    end
end

local function fillUpgrades(menu, n, data)
    local Upgrades, panel = ExtractionMode.Upgrades, headless(ExtractionMode.UpgradePanel, n, data)
    panel.activeDefinitions = Upgrades.definitions()
    -- La autoridad cuenta los materiales de los muebles solo mientras alguien mira mejoras.
    if not panel.readOnlyRaid then send(n, "SetUpgradePanelOpen", { open = true }) end
    panel:refreshInventoryCounts()
    for _, category in ipairs(Upgrades.categories()) do
        local rows, open = {}, 0
        for _, definition in ipairs(Upgrades.definitions()) do
            if definition.category == category.id then
                rows[#rows + 1] = definition
                if not Upgrades.isInstalled(data.upgrades, definition.id) then open = open + 1 end
            end
        end
        lazy(menu, category.label .. " (" .. (#rows - open) .. "/" .. #rows .. ")", function(sub)
            for _, definition in ipairs(rows) do
                local installed = Upgrades.isInstalled(data.upgrades, definition.id)
                local ready = not installed and panel.playerInHideout == true
                    and data.canContributeHideout ~= false
                    and Upgrades.prerequisitesMet(data.upgrades, definition)
                    and panel.skillsAvailable[definition.id] == true
                    and (panel.hideoutSupplyEnabled or panel.requirementsAvailable[definition.id] == true)
                local option = action(sub, Upgrades.name(definition), function()
                    send(n, "InstallUpgrade", { upgradeId = definition.id })
                end, ready)
                if installed then
                    option.notAvailable, option.isDisabled = nil, true
                    sub:setOptionChecked(option, true)
                end
                option.toolTip = flowTip(panel:upgradeRow(definition))
            end
        end)
    end
end

local function fillGenerator(menu, n, data)
    local Generator, Upgrades = ExtractionMode.Generator, ExtractionMode.Upgrades
    local generator = data.generator or {}
    local fuel, capacity = tonumber(generator.fuel) or 0, tonumber(generator.capacity) or Generator.capacity()
    local allowed = data.canContributeHideout ~= false
    info(menu, T("UI_LXEM_menu_fuel", "Fuel: %1 / %2 L", string.format("%.1f", fuel), string.format("%.0f", capacity)))
    local player = LXEM.player(n)
    local carried = 0
    pcall(function() carried = Generator.availableGasoline(player:getInventory()) end)
    action(menu, L("IGUI_ExtractionMode_AddUpToLiters", "ADD UP TO %1 L",
        string.format("%.1f", tonumber(generator.transferLiters) or Generator.transferLimit())),
        function() send(n, "AddGeneratorFuel") end, allowed and carried > 0.0001 and fuel < capacity - 0.0001,
        L("Tooltip_ExtractionMode_AddGasoline",
            "Drain pure gasoline from carried containers, including containers inside bags."))
    action(menu, generator.running == true and L("IGUI_ExtractionMode_StopGenerator", "STOP GENERATOR")
        or L("IGUI_ExtractionMode_StartGenerator", "START GENERATOR"), function()
        send(n, "SetGeneratorRunning", { running = generator.running ~= true })
    end, allowed and (generator.running == true or fuel > 0.0001))
    if Upgrades.isInstalled(data.upgrades, "heating") then
        action(menu, Generator.heatingEnabled(data) and L("IGUI_ExtractionMode_TurnHeatingOff", "TURN HEATING OFF")
            or L("IGUI_ExtractionMode_TurnHeatingOn", "TURN HEATING ON"), function()
            send(n, "SetHeatingEnabled", { enabled = not Generator.heatingEnabled(data) })
        end, allowed)
        local target = Generator.heatingTarget(data)
        lazy(menu, T("UI_LXEM_menu_temperature", "Temperature: %1 C", string.format("%.0f", target)), function(sub)
            for degrees = 16, 28, 2 do
                local option = action(sub, degrees .. " C", function()
                    send(n, "SetHeatingTemperature", { temperature = degrees })
                end, allowed)
                if math.abs(degrees - target) < 0.5 then sub:setOptionChecked(option, true) end
            end
        end)
    end
end

-- =====================================================================
-- Misiones y trueques
-- =====================================================================

local function hasVisit(definition)
    for _, objective in ipairs(definition.objectives or {}) do
        if objective.type == "raid_visit" then return true end
    end
    return false
end

local function questPanel(n, data)
    local panel = headless(ExtractionMode.QuestPanel, n, data)
    panel:refreshInventoryCounts()
    return panel
end

local function fillQuests(menu, n, data)
    local Quests, panel, player = ExtractionMode.Quests, questPanel(n, data), LXEM.player(n)
    local home = not panel.readOnlyRaid and ExtractionMode.Infection.playerInsideHideout(player)
    for _, definition in ipairs(Quests.acquiredDefinitions(data.quests)) do
        if not Quests.isCompleted(data.quests, definition.id) then
            local ready = Quests.skillRequirementsMet(player, definition)
                and Quests.objectivesMet(data.questObjectives, definition)
                and (not hasVisit(definition) or data.raidVisitSuccessful == true)
                and panel.requirementsAvailable[definition.id] == true
            local option = action(menu, Quests.name(definition) .. "  -  "
                .. Quests.contactDisplayName(definition.contactId), function()
                send(n, "CompleteQuest", { questId = definition.id })
            end, home and ready)
            -- En la incursion es solo consulta: verde si ya esta para entregar, sin pintarla de error.
            if panel.readOnlyRaid then
                option.notAvailable, option.isDisabled = nil, true
                if ready then menu:setOptionChecked(option, true) end
            end
            option.toolTip = flowTip(panel:questRow(definition))
        end
    end
end

local function itemList(entries, label)
    local parts = {}
    for _, item in ipairs(entries or {}) do
        parts[#parts + 1] = tostring(item.amount or 1) .. "x " .. label(item)
    end
    return table.concat(parts, " + ")
end

local function fillService(menu, n, definition)
    local options = ((LXEM.serviceOptions or {})[n] or {})[definition.id]
    if options == nil then
        info(menu, T("UI_LXEM_menu_service_wait", "Looking for targets, open it again"))
        return
    end
    for _, target in ipairs(options) do
        action(menu, ExtractionMode.Localization.serviceLabel(target.label, definition.service), function()
            send(n, "CompleteBarter", { barterId = definition.id, quote = target.quote })
        end, target.canUse ~= false, ExtractionMode.Localization.text(target.preview, "service"))
    end
end

local function fillBarters(menu, n, data)
    local Barters, Quests, panel = ExtractionMode.Barters, ExtractionMode.Quests, questPanel(n, data)
    local home = ExtractionMode.Infection.playerInsideHideout(LXEM.player(n))
    if home then send(n, "RequestBarterServices") end
    local byContact, order = {}, {}
    for _, definition in ipairs(Barters.unlockedDefinitions(data.contactTrust)) do
        if byContact[definition.contactId] == nil then
            byContact[definition.contactId] = {}
            order[#order + 1] = definition.contactId
        end
        table.insert(byContact[definition.contactId], definition)
    end
    for _, contactId in ipairs(order) do
        lazy(menu, Quests.contactDisplayName(contactId), function(sub)
            for _, definition in ipairs(byContact[contactId]) do
                if definition.service then
                    lazy(sub, Barters.serviceName(definition, data.contactTrust) .. "  ($"
                        .. tostring(Barters.serviceCost(definition)) .. ")", function(targets)
                        fillService(targets, n, definition)
                    end)
                else
                    local counts, lines = panel.barterRequirementCounts[definition.id] or {}, {}
                    for index, item in ipairs(definition.offered or {}) do
                        local have, need = tonumber(counts[index]) or 0, tonumber(item.amount) or 0
                        lines[#lines + 1] = (have >= need and GREEN or RED) .. Barters.label(item)
                            .. ": " .. math.min(have, need) .. "/" .. need
                    end
                    action(sub, itemList(definition.received, Barters.label), function()
                        send(n, "CompleteBarter", { barterId = definition.id })
                    end, home and panel.barterRequirementsAvailable[definition.id] == true,
                        table.concat(lines, " <LINE> "))
                end
            end
        end)
    end
end

-- =====================================================================
-- Garage
-- =====================================================================

local function vehicleName(record)
    local name = record.customName == true and tostring(record.name or "") or ""
    if name == "" and record.isTrailer == true then name = L("IGUI_ExtractionMode_GarageTrailerName", "Trailer") end
    if name == "" then
        local key = tostring(record.modelKey or "")
        name = key ~= "" and (getTextOrNull("IGUI_VehicleName" .. key) or key)
            or tostring(record.scriptName or L("IGUI_ExtractionMode_GarageUnknownVehicle", "Unknown Vehicle"))
    end
    local ordinal = math.floor(tonumber(record.nameOrdinal) or 1)
    return ordinal > 1 and (name .. " " .. ordinal) or name
end

local function fillGarage(menu, n, data)
    local active, trailer, busy = data.activeHideoutVehicle, data.activeHideoutTrailer, data.garageTransition ~= nil
    local allowed, owner = data.canContributeHideout ~= false, tostring(data.garageOwner or "")
    local mine = active ~= nil and tostring(active.owner or "") == owner
    local locked = active ~= nil and (active.storing == true or active.raidReserved == true)
    if active then
        action(menu, L("IGUI_ExtractionMode_GarageReturnActive", "RETURN ACTIVE VEHICLE"),
            function() send(n, "GarageStoreActive") end, allowed and mine and not locked)
    end
    if trailer then
        action(menu, T("UI_LXEM_menu_trailer_back", "Return active trailer"),
            function() send(n, "GarageTrailerStoreActive") end, allowed and tostring(trailer.owner or "") == owner)
    end
    local verb = active and L("IGUI_ExtractionMode_GarageSwapVehicle", "SWAP VEHICLE")
        or L("IGUI_ExtractionMode_GarageSpawnVehicle", "SPAWN VEHICLE")
    for _, record in ipairs(data.garageVehicles or {}) do
        action(menu, verb .. ": " .. vehicleName(record), function()
            send(n, "GarageDeploy", { garageId = record.id })
        end, allowed and not busy and not locked and record.transactionPending ~= true
            and (active == nil or mine or active.inactive == true))
    end
    for _, record in ipairs(data.garageTrailersEnabled == true and data.garageTrailers or {}) do
        action(menu, L("IGUI_ExtractionMode_GarageSpawnTrailer", "SPAWN TRAILER") .. ": " .. vehicleName(record), function()
            send(n, "GarageTrailerDeploy", { trailerId = record.id })
        end, allowed and not busy and not locked and active ~= nil
            and (trailer == nil or tostring(trailer.owner or "") == owner))
    end
    if ExtractionMode.openGaragePanel then
        action(menu, T("UI_LXEM_menu_garage_window", "Rename, delete and more..."),
            function() ExtractionMode.openGaragePanel(LXEM.player(n), true) end)
    end
end

-- =====================================================================
-- Incursion
-- =====================================================================

function M.heading(dx, dy)
    return LXEM.text(LXEM.heading(dx, dy))
end

-- Lado mas cercano del limite: { distancia, dx, dy } o nil (Free Roam no tiene limite).
function M.nearestBorder(bounds, x, y)
    if type(bounds) ~= "table" or bounds.minX == nil then return nil end
    local best
    for _, side in ipairs({ { x - bounds.minX, -1, 0 }, { bounds.maxX - x, 1, 0 },
        { y - bounds.minY, 0, -1 }, { bounds.maxY - y, 0, 1 } }) do
        if best == nil or side[1] < best[1] then best = side end
    end
    return best
end

function M.flareState(player)
    local flare = ExtractionMode.Client.findFlare(player)
    if flare == nil then return "none" end
    return (tonumber(flare:getCurrentAmmoCount()) or 0) > 0 and "loaded" or "spent"
end

local function fillWayHome(menu, n, data)
    local player, road = LXEM.player(n), LXEM.road
    local x, y = player:getX(), player:getY()
    if data.lxemRoad then
        local distance, dx, dy = road.toDoor(player)
        info(menu, T("UI_LXEM_menu_door", "Hideout building, Fallas Lake: %1 m %2", distance, M.heading(dx, dy)))
        local option = action(menu, T("UI_LXEM_menu_guide", "Show me the way with an arrow"),
            function() road.guide[n] = not road.guide[n] or nil end)
        menu:setOptionChecked(option, road.guide[n] == true)
    end
    if data.lxemGrounded == true then
        info(menu, T("UI_LXEM_msg_no_heli", "No other helicopter is coming today. Go back to the hideout."))
    end
    local sites = {}
    for _, site in ipairs(data.extractionSites or {}) do
        local dx, dy = site.x - x, site.y - y
        sites[#sites + 1] = { id = site.id, dx = dx, dy = dy, radius = tonumber(site.radius) or 12,
            distance = math.sqrt(dx * dx + dy * dy) }
    end
    table.sort(sites, function(a, b) return a.distance < b.distance end)
    for _, site in ipairs(sites) do
        local away = math.max(0, math.floor(site.distance - site.radius))
        info(menu, away == 0 and T("UI_LXEM_menu_site_here", "Helicopter E%1: you are inside", site.id)
            or T("UI_LXEM_menu_site", "Helicopter E%1: %2 m %3", site.id, away, M.heading(site.dx, site.dy)))
    end
    local border = not data.lxemRoad and M.nearestBorder(data.raidBounds, x, y)
    if border then
        info(menu, T("UI_LXEM_menu_border", "Leave on foot or by car: edge %1 m %2",
            math.max(0, math.floor(border[1])), M.heading(border[2], border[3])))
    end
    if LXEM.escape.refused(player) then
        info(menu, T("UI_LXEM_escape_bitten", "BITTEN: YOU NEED %1 ANTIBIOTICS TO BOARD", LXEM.escape.ANTIBIOTICS))
    end
    if data.lxemRoad then
        info(menu, T("UI_LXEM_menu_how_door", "Get into the building and wait 5 s. By car: stop at its gate"))
    end
    if #sites > 0 then
        info(menu, LXEM.escape.on() and T("UI_LXEM_menu_how_win", "Helicopter: fire the flare inside a zone and climb the rope. Escaping wins the game")
            or T("UI_LXEM_menu_how_heli", "Helicopter: fire the flare inside a zone and climb the rope"))
    end
    if border then info(menu, T("UI_LXEM_menu_how_border", "On foot or by car: cross the edge and wait 5 s")) end
end

local function addRaid(menu, n, data)
    local player, client = LXEM.player(n), ExtractionMode.Client
    lazy(menu, T("UI_LXEM_menu_way_home", "Way back to the hideout"), function(sub) fillWayHome(sub, n, data) end)
    local flare = M.flareState(player)
    if flare == "loaded" and not client.flareEquipped(player) then
        action(menu, L("IGUI_ExtractionMode_EquipFlare", "Equip Extraction Flare"),
            function() client.equipFlare(player) end)
    elseif flare ~= "loaded" and data.state == ExtractionMode.Config.STATE_RAID and data.lxemGrounded ~= true
        and not (data.lxemRoad and data.lxemRoad.supply) then
        action(menu, T("UI_LXEM_menu_new_flare", "Ask for another flare"),
            function() send(n, "LXEMRequestFlare") end)
    end
    local vehicle = tonumber(data.raidMode) == 2 and data.vehicleExtraction or nil
    if vehicle and vehicle.canCancel then
        action(menu, L("IGUI_ExtractionMode_CancelVehicleExtraction", "Cancel Vehicle Extraction"),
            function() send(n, "CancelFreeRoamVehicleExtraction") end)
    elseif vehicle and vehicle.canStart then
        action(menu, L("IGUI_ExtractionMode_ExtractViaVehicle", "Extract via Vehicle"),
            function() send(n, "StartFreeRoamVehicleExtraction") end)
    end
end

-- =====================================================================
-- Refugio real, companeros y civiles
-- =====================================================================

-- Pasa por la autoridad como el resto, y siempre pregunta: mudarse deja las cosas en el otro refugio.
local function fillMove(menu, n)
    local real = LXEM.base.on()
    info(menu, real and T("UI_LXEM_menu_move_back_info", "Upgrades, fuel and quests go back with you. What is stored here stays here.")
        or T("UI_LXEM_menu_move_info", "The hideout becomes the depot in Fallas Lake: it can be attacked. Upgrades, fuel and quests move with you."))
    if not real then
        info(menu, T("UI_LXEM_menu_move_info2", "What you stored and the garage vehicles stay in the current one. You can go back."))
    end
    action(menu, real and T("UI_LXEM_menu_move_back_yes", "Yes, go back to the old hideout") or T("UI_LXEM_menu_move_yes", "Yes, move there"),
        function() send(n, "LXEMMove", { real = not real }) end)
end

-- Civil que pide algo y puestos de guardia: solo aparecen cuando hay con quien.
local function addPeople(menu, n)
    local civil, player = LXEM.civil, LXEM.player(n)
    if not civil.ready() then return end
    local ask, zombie = civil.current()
    if ask and (zombie:getX() - player:getX()) ^ 2 + (zombie:getY() - player:getY()) ^ 2 <= civil.REACH ^ 2 then
        local have, name = civil.carried(player, ask), civil.itemName(ask.item)
        action(menu, T("UI_LXEM_menu_civil_give", "Give the civilian %1 x %2", ask.amount, name), function() send(n, "LXEMGiveCivilian") end,
            have >= ask.amount, T("UI_LXEM_menu_civil_tip", "They join you and follow you: you are the leader. You carry %1.", have))
    end
    if civil.isGuarded(player) then
        action(menu, T("UI_LXEM_menu_guard_off", "Remove the guard post here"), function() civil.guardHere(player) end)
    elseif civil.hasCompanion(player) then
        action(menu, T("UI_LXEM_menu_guard_on", "Set a guard post here"), function() civil.guardHere(player) end, true,
            T("UI_LXEM_menu_guard_tip", "The closest free companion comes to stand guard on this tile."))
    end
end

-- =====================================================================
-- Reglas de esta partida
-- =====================================================================

-- Con tilde lo que vale ahora. Tocar una la fija para esta partida, aunque despues cambien las opciones.
local function fillRules(menu)
    for _, rule in ipairs(LXEM.RULES) do
        local name, key, fallback = rule[1], rule[2], rule[3]
        local value = LXEM.rule(name) == true
        local option = action(menu, T(key, fallback), function() LXEM.setRule(name, not value) end, true,
            getTextOrNull(key .. "_tip"))
        menu:setOptionChecked(option, value)
    end
    local mode = tonumber(LXEM.rule("raidMode")) or 1
    lazy(menu, T("UI_LXEM_menu_rules_mode", "Raid mode: %1", T(LXEM.RAID_MODES[mode][1], LXEM.RAID_MODES[mode][2])), function(sub)
        for index, entry in ipairs(LXEM.RAID_MODES) do
            local option = action(sub, T(entry[1], entry[2]), function() LXEM.setRule("raidMode", index) end)
            sub:setOptionChecked(option, index == mode)
        end
    end)
    action(menu, T("UI_LXEM_menu_rules_reset", "Follow the mod options again"), LXEM.resetRules, LXEM.ruleIsOwn(),
        T("UI_LXEM_menu_rules_reset_tip", "Forgets what was chosen for this save. The mod options apply again."))
end

-- =====================================================================
-- Menu principal
-- =====================================================================

local function headline(data)
    local config = ExtractionMode.Config
    local town = data.selectedTownKey and config.townDisplayName(data.selectedTownKey, data.selectedTownName) or nil
    if LXEM.inRaid(data) and data.isParticipant == true then
        if data.state == config.STATE_EXTRACTING then
            return T("UI_LXEM_menu_heli_eta", "Helicopter in %1 s", data.extractionSeconds or 0)
        elseif data.state == config.STATE_BOARDING then
            return T("UI_LXEM_menu_heli_here", "Helicopter waiting: %1 s", data.boardingSeconds or 0)
        end
        if data.lxemRoad and data.lxemRoad.supply then return T("UI_LXEM_menu_supplying", "Out for supplies") end
        if data.lxemRoad and data.lxemRoad.aimless then return T("UI_LXEM_menu_roaming", "Out of the hideout") end
        return T("UI_LXEM_menu_in_raid", "In a raid: %1", town or "?")
    end
    if town == nil then return T("UI_LXEM_menu_no_town", "Hideout: no destination chosen") end
    return T("UI_LXEM_menu_town", "Hideout: %1, ready %2/%3", town, data.readyCount or 0, data.requiredCount or 0)
end

function M.fill(menu, n)
    local data = LXEM.state(n)
    local config = ExtractionMode.Config
    local participant = LXEM.inRaid(data) and data.isParticipant == true
    info(menu, headline(data))
    if LXEM.canRejoin(data) then
        action(menu, L("IGUI_ExtractionMode_JoinRaid", "Join Raid"), function() send(n, "JoinFactionRaid") end)
    end
    addPeople(menu, n)
    if participant then
        addRaid(menu, n, data)
    elseif data.pvpveMode then
        if data.state == config.STATE_HIDEOUT then
            action(menu, ExtractionMode.Localization.text("DEPLOY", "ui"),
                function() ExtractionMode.openDeployPanel(n) end)
            action(menu, ExtractionMode.Localization.text("HIDEOUT / INVITES", "ui"),
                function() ExtractionMode.openHideoutSocial(n) end)
        end
    elseif data.state == config.STATE_HIDEOUT then
        lazy(menu, L("ContextMenu_ExtractionMode_ChooseDestination", "Choose Raid Destination..."),
            function(sub) fillTowns(sub, n, data) end)
        addReady(menu, n, data)
        -- En el refugio real, para abastecerse alcanza con salir caminando.
        if LXEM.road.supplyOpen() and (config.isFreeRoam() or not LXEM.base.on()) then
            action(menu, config.isFreeRoam() and T("UI_LXEM_menu_roam", "Go out and explore (no destination)")
                or T("UI_LXEM_menu_supply", "Go out for supplies (no raid)"), function() send(n, "LXEMSupply") end)
        end
    elseif data.state == config.STATE_COUNTDOWN then
        addReady(menu, n, data)
    end
    if not participant then
        lazy(menu, L("ContextMenu_ExtractionMode_HideoutUpgrades", "Hideout Upgrades..."),
            function(sub) fillUpgrades(sub, n, data) end)
        lazy(menu, T("UI_LXEM_menu_generator", "Generator and heating"),
            function(sub) fillGenerator(sub, n, data) end)
    end
    lazy(menu, L("IGUI_ExtractionMode_Quests", "QUESTS"), function(sub) fillQuests(sub, n, data) end)
    if not participant then
        lazy(menu, L("IGUI_ExtractionMode_BarterTrade", "BARTER TRADE"), function(sub) fillBarters(sub, n, data) end)
        if not LXEM.base.on() and (data.garageDoorUnlocked == true or #(data.garageVehicles or {}) > 0) then
            lazy(menu, T("UI_LXEM_menu_garage", "Garage"), function(sub) fillGarage(sub, n, data) end)
        end
    end
    if data.state == config.STATE_HIDEOUT and LXEM.offline() then
        if LXEM.base.supported() and ExtractionMode.Hideouts.isShared() then
            lazy(menu, LXEM.base.on() and T("UI_LXEM_menu_move_back", "Go back to the old hideout") or T("UI_LXEM_menu_move", "Move to a real hideout"),
                function(sub) fillMove(sub, n) end)
        end
        lazy(menu, T("UI_LXEM_menu_rules", "Rules of this save"), fillRules)
    end
    lazy(menu, T("UI_LXEM_menu_view", "Windows and HUD"), function(sub)
        action(sub, LXEM.hudMinimized[n] and T("UI_LXEM_hud_expand", "Show raid information")
            or T("UI_LXEM_hud_collapse", "Hide raid information"), function() LXEM.toggleHud(n) end)
        action(sub, L("ContextMenu_ExtractionMode_HideoutUpgrades", "Hideout Upgrades..."),
            function() ExtractionMode.openUpgradePanel(n) end)
        action(sub, L("ContextMenu_ExtractionMode_Contacts", "Contacts..."),
            function() ExtractionMode.openQuestPanel(n) end)
        if data.adminEnabled == true and ExtractionMode.ClientOptions.showAdminControls() then
            action(sub, T("UI_LXEM_admin", "Administration..."), function() ExtractionMode.openAdminPanel(n) end)
        end
        if data.debugEnabled == true then
            action(sub, T("UI_LXEM_debug", "Debug tools..."), function() ExtractionMode.openDebugPanel(n) end)
        end
    end)
end

-- Lo llama Client.lua (parcheado) en lugar de sus opciones sueltas del refugio. Devuelve true si
-- el menu quedo armado: el original no agrega las suyas.
function M.attach(n, context)
    local ok, err = pcall(lazy, context, L("IGUI_ExtractionMode_Title", "EXTRACTION MODE"),
        function(sub) M.fill(sub, n) end)
    if not ok then LXEM.log("menu: " .. tostring(err)) end
    return ok
end

return M
