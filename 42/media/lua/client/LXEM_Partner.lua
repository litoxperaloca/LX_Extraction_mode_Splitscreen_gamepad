--[[
    LX_Extraction_mode_Splitscreen_gamepad - donde esta el companero: "J2: 120 m NE" y una flecha.

    Un renglon por cada otro jugador, arriba del HUD de cada uno. La flecha apunta en la pantalla, no en el
    mapa. No aparece si estan juntos, si los dos estan en el refugio o si el otro murio. No toca ningun
    archivo de Extraction Mode.
]]

require "LXEM_Core"
require "ISUI/ISUIElement"

local Partner = ISUIElement:derive("LXEMPartner")
LXEM.Partner = Partner

local CLOSE = 12      -- a menos de esto se ven en la misma pantalla
local ROW, ARROW = 22, 22
local FONT = UIFont.Small

local views = {}

-- Que decir del jugador `other` a quien mira: texto y direccion en pantalla (nil = sin flecha), o nada.
function Partner.describe(viewer, other, n)
    if viewer:isDead() or other:isDead() then return nil end
    local home = ExtractionMode.Infection and ExtractionMode.Infection.playerInsideHideoutCell
    local viewerHome, otherHome = home and home(viewer), home and home(other)
    if viewerHome and otherHome then return nil end
    if otherHome then return LXEM.text("UI_LXEM_partner_home", "P%1: in the hideout", n + 1) end
    if viewerHome then return LXEM.text("UI_LXEM_partner_out", "P%1: outside", n + 1) end
    local dx, dy = other:getX() - viewer:getX(), other:getY() - viewer:getY()
    local distance = math.floor(math.sqrt(dx * dx + dy * dy))
    if distance < CLOSE then return nil end
    -- Una casilla al este baja a la derecha en pantalla; una al sur, a la izquierda.
    return LXEM.text("UI_LXEM_partner", "P%1: %2 m %3", n + 1, distance, LXEM.headingShort(dx, dy)),
        math.atan2((dx + dy) / 2, dx - dy)
end

function Partner:refresh()
    local rows, width = self.rows, 0
    for index = #rows, 1, -1 do rows[index] = nil end
    local viewer = LXEM.player(self.playerNum)
    if viewer and LXEM.options.partnerArrow ~= false and not (ISUIHandler and ISUIHandler.allUIVisible == false) then
        for _, entry in ipairs(LXEM.locals()) do
            if entry.num ~= self.playerNum then
                local text, angle = Partner.describe(viewer, entry.player, entry.num)
                if text then
                    rows[#rows + 1] = { text = text, angle = angle }
                    width = math.max(width, getTextManager():MeasureStringX(FONT, text) + ARROW + 16)
                end
            end
        end
    end
    self:setVisible(#rows > 0)
    if #rows > 0 then self:place(width, #rows * ROW + 4) end
end

-- Pegado arriba de su HUD; sin HUD, arriba al centro de su mitad.
function Partner:place(width, height)
    local left, top, viewWidth = LXEM.viewport(self.playerNum)
    local hud = LXEM.hud(self.playerNum)
    local x, y = left + (viewWidth - width) / 2, top + 8
    if hud and hud:isVisible() then
        x, y = hud:getX(), hud:getY() - height - 4
        if y < top then y = hud:getY() + hud:getHeight() + 4 end
    end
    self:setX(math.floor(math.max(left, math.min(x, left + viewWidth - width))))
    self:setY(math.floor(y))
    self:setWidth(width)
    self:setHeight(height)
end

function Partner:render()
    self:drawRect(0, 0, self.width, self.height, 0.6, 0.03, 0.035, 0.04)
    for index, row in ipairs(self.rows) do
        local y = 2 + (index - 1) * ROW
        if row.angle then self:arrow(6 + ARROW / 2, y + ROW / 2, row.angle) end
        self:drawText(row.text, ARROW + 10, y + 3, 0.62, 0.84, 1, 1, FONT)
    end
end

-- Punta de flecha: la punta, una cola, la muesca del medio y la otra cola.
function Partner:arrow(x, y, angle)
    local c, s = math.cos(angle), math.sin(angle)
    self:drawPolygon(nil, x + 9 * c, y + 9 * s, x - 7 * c - 7 * s, y - 7 * s + 7 * c,
        x - 3 * c, y - 3 * s, x - 7 * c + 7 * s, y - 7 * s - 7 * c, 0.62, 0.84, 1, 1)
end

function Partner:new(playerNum)
    local object = ISUIElement.new(self, 0, 0, 100, ROW)
    object.playerNum, object.rows = playerNum, {}
    return object
end

function Partner.update()
    if not LXEM.every("partner", 250) then return end
    if not LXEM.split() then
        for n = 0, 3 do if views[n] then views[n]:setVisible(false) end end
        return
    end
    for n = 0, 3 do
        if LXEM.player(n) == nil then
            if views[n] then views[n]:setVisible(false) end
        else
            if views[n] == nil then
                views[n] = Partner:new(n)
                views[n]:initialise()
                views[n]:addToUIManager()
            end
            views[n]:refresh()
        end
    end
end

function Partner.clear()
    for n = 0, 3 do
        if views[n] then views[n]:removeFromUIManager() end
        views[n] = nil
    end
end

function Partner.view(n) return views[n] end

if Events and not Partner.registered then
    Partner.registered = true
    Events.OnTick.Add(Partner.update)
    Events.OnMainMenuEnter.Add(Partner.clear)
end

return Partner
