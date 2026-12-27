--[[
    LX_Extraction_mode_Splitscreen_gamepad - cartel de victoria.
    Ocupa toda la pantalla: la partida termina para los dos. Lo maneja cualquiera de los mandos
    (cruceta para elegir, A para aceptar, B para volver) o el raton.
    Arranca en "Seguir", y salir al menu pide confirmacion: un apreton de mas no corta la partida.
]]

require "LXEM_Core"
require "ISUI/ISPanelJoypad"
require "ISUI/ISButton"

local E = LXEM.escape
local T = LXEM.text
local Victory = ISPanelJoypad:derive("LXEMVictory")
E.Panel = Victory

-- El traslado del original termina detras del cartel; recien despues se pausa y se puede elegir.
local SETTLE_MS = 4000

function Victory:initialise()
    ISPanelJoypad.initialise(self)
end

function Victory:createChildren()
    local height = math.max(34, getTextManager():getFontHeight(UIFont.Medium) + 14)
    self.exit = ISButton:new(0, 0, 260, height, T("UI_LXEM_escape_exit", "Main menu"), self, Victory.onExit)
    self.stay = ISButton:new(0, 0, 260, height, T("UI_LXEM_escape_stay", "Keep playing this save"), self, Victory.onStay)
    for _, button in ipairs({ self.exit, self.stay }) do
        button:initialise()
        button:instantiate()
        button.borderColor = { r = 0.5, g = 0.8, b = 0.5, a = 1 }
        button:setVisible(false)
        self:addChild(button)
    end
    self:ask(false)
end

-- true: los mismos dos botones pasan a preguntar si salir. Siempre queda elegido el que no corta la partida.
function Victory:ask(leaving)
    self.asking, self.picked = leaving, 2
    self.exit:setTitle(leaving and T("UI_LXEM_escape_ask_yes", "Yes, leave") or T("UI_LXEM_escape_exit", "Main menu"))
    self.stay:setTitle(leaving and T("UI_LXEM_escape_ask_no", "No, go back") or T("UI_LXEM_escape_stay", "Keep playing this save"))
    for _, button in ipairs({ self.exit, self.stay }) do
        button:setWidth(math.max(260, getTextManager():MeasureStringX(UIFont.Small, button.title) + 40))
    end
end

function Victory:ready()
    return self.settled == true
end

function Victory:layout()
    self:setX(0)
    self:setY(0)
    self:setWidth(getCore():getScreenWidth())
    self:setHeight(getCore():getScreenHeight())
    local gap = 24
    local total = self.exit.width + gap + self.stay.width
    local y = math.floor(self.height * 0.74)
    self.exit:setX(math.floor((self.width - total) / 2))
    self.stay:setX(self.exit.x + self.exit.width + gap)
    self.exit:setY(y)
    self.stay:setY(y)
end

function Victory:holdFocus()
    for _, entry in ipairs(LXEM.locals()) do
        if LXEM.hasPad(entry.num) and getJoypadFocus(entry.num) ~= self then setJoypadFocus(entry.num, self) end
    end
end

function Victory:prerender()
    self:layout()
    self:drawRect(0, 0, self.width, self.height, 1, 0, 0, 0)
    if not self.settled and LXEM.now() - self.shownAt >= SETTLE_MS then
        self.settled = true
        self.exit:setVisible(true)
        self.stay:setVisible(true)
        setShowPausedMessage(false)
        setGameSpeed(0)
    end
    self:holdFocus()
end

function Victory:render()
    local manager, centre = getTextManager(), self.width / 2
    local y = math.floor(self.height * 0.2)
    self:drawTextCentre(T("UI_LXEM_escape_title", "Victory!"), centre, y, 0.45, 1, 0.5, 1, UIFont.Title)
    y = y + manager:getFontHeight(UIFont.Title) + 30
    local line = manager:getFontHeight(UIFont.Large) + 10
    for _, who in ipairs(self.result.escaped) do
        self:drawTextCentre(T("UI_LXEM_escape_won", "%1 got out of Knox alive", who.name), centre, y, 1, 1, 1, 1, UIFont.Large)
        y = y + line
        self:drawTextCentre(T("UI_LXEM_escape_stats", "Days survived: %1   Zombies killed: %2", who.days, who.kills),
            centre, y, 0.7, 0.7, 0.7, 1, UIFont.Medium)
        y = y + line
    end
    for _, who in ipairs(self.result.left) do
        self:drawTextCentre(T("UI_LXEM_escape_left", "Sadly, %1 did not make it", who.name), centre, y, 1, 0.5, 0.4, 1, UIFont.Large)
        y = y + line
    end
    if not self:ready() then return end
    if not self.byMouse then
        local button = self.picked == 1 and self.exit or self.stay
        self:drawRectBorder(button.x - 4, button.y - 4, button.width + 8, button.height + 8, 1, 0.45, 1, 0.5)
    end
    if self.asking then
        self:drawTextCentre(T("UI_LXEM_escape_ask", "Leave to the main menu?"),
            centre, self.exit.y - manager:getFontHeight(UIFont.Large) - 16, 1, 1, 1, 1, UIFont.Large)
        return
    end
    self:drawTextCentre(T("UI_LXEM_escape_note", "If you keep playing, whoever escaped is back in the hideout."),
        centre, self.exit.y + self.exit.height + 16, 0.6, 0.6, 0.6, 1, UIFont.Small)
end

function Victory:onMouseMove(dx, dy)
    self.byMouse = true
    return ISPanelJoypad.onMouseMove(self, dx, dy)
end

function Victory:onJoypadDown(button)
    self.byMouse = false
    if not self:ready() then return end
    if button == Joypad.BButton or button == Joypad.AButton and self.picked == 2 then
        self:onStay()
    elseif button == Joypad.AButton then
        self:onExit()
    end
end

function Victory:pick(which)
    self.byMouse = false
    self.picked = which
end

function Victory:onJoypadDirLeft() self:pick(1) end
function Victory:onJoypadDirRight() self:pick(2) end
function Victory:onJoypadDirUp() end
function Victory:onJoypadDirDown() end

function Victory:close()
    if self.closed then return end
    self.closed = true
    E.panel = nil
    setGameSpeed(1)
    setShowPausedMessage(true)
    self:setVisible(false)
    self:removeFromUIManager()
    for _, entry in ipairs(LXEM.locals()) do
        if getJoypadFocus(entry.num) == self then setJoypadFocus(entry.num, nil) end
    end
end

function Victory:onStay()
    if self.asking then self:ask(false) else self:close() end
end

function Victory:onExit()
    if not self.asking then return self:ask(true) end
    self:close()
    getCore():exitToMenu()
end

function E.show(result)
    if E.panel then E.panel:close() end
    local panel = Victory:new(0, 0, getCore():getScreenWidth(), getCore():getScreenHeight())
    panel.background, panel.moveWithMouse = false, false
    panel.result, panel.shownAt = result, LXEM.now()
    panel:initialise()
    panel:addToUIManager()
    panel:setAlwaysOnTop(true)
    E.panel = panel
    panel:holdFocus()
    return panel
end

return Victory
