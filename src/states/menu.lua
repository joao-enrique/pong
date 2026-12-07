-- src/states/menu.lua
-- Tela inicial.

local Settings = require("src.config.settings")
local Audio = require("src.core.audio")
local StateManager = require("src.core.state_manager")
local HUD = require("src.ui.hud")

local Menu = {}

local OPTIONS_START_Y = 280
local OPTIONS_SPACING = 50

local function isConfirmKey(key)
    for _, confirmKey in ipairs(Settings.controls.confirm) do
        if key == confirmKey then
            return true
        end
    end
    return false
end

function Menu:enter()
    self.selected = 1
    self.options = {
        {
            label = "1 Jogador (vs CPU)",
            action = function() StateManager.switch("play", "single") end,
        },
        {
            label = "2 Jogadores",
            action = function() StateManager.switch("play", "versus") end,
        },
        {
            label = "Sair",
            action = function() love.event.quit() end,
        },
    }
end

function Menu:move(step)
    local count = #self.options
    self.selected = (self.selected - 1 + step) % count + 1
    Audio.play("menu")
end

function Menu:keypressed(key)
    if key == "up" or key == "w" then
        self:move(-1)
    elseif key == "down" or key == "s" then
        self:move(1)
    elseif isConfirmKey(key) then
        Audio.play("menu")
        self.options[self.selected].action()
    elseif key == Settings.controls.back then
        love.event.quit()
    end
end

function Menu:draw()
    love.graphics.clear(Settings.colors.background)

    HUD.drawCenteredText("PONG", 100, "title")

    for index, option in ipairs(self.options) do
        local isSelected = index == self.selected
        local text = isSelected and ("> " .. option.label .. " <") or option.label
        local color = isSelected and Settings.colors.highlight or Settings.colors.foreground
        local y = OPTIONS_START_Y + (index - 1) * OPTIONS_SPACING

        HUD.drawCenteredText(text, y, "medium", color)
    end
end

return Menu
