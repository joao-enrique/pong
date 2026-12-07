-- src/states/gameover.lua
-- Tela de fim de partida.

local Settings = require("src.config.settings")
local StateManager = require("src.core.state_manager")
local HUD = require("src.ui.hud")

local GameOver = {}

function GameOver:enter(winnerName, mode)
    self.winnerName = winnerName
    self.mode = mode
end

function GameOver:keypressed(key)
    local confirmKeys = Settings.controls.confirm

    if key == confirmKeys[1] or key == confirmKeys[2] then
        StateManager.switch("play", self.mode)
    elseif key == Settings.controls.back then
        StateManager.switch("menu")
    end
end

function GameOver:draw()
    love.graphics.clear(Settings.colors.background)

    HUD.drawCenteredText("FIM DE JOGO", 150, "large")
    HUD.drawCenteredText(self.winnerName .. " venceu!", 280, "medium", Settings.colors.highlight)
    HUD.drawCenteredText(
        "Enter: jogar novamente     Esc: menu",
        Settings.window.height - 120,
        "small",
        Settings.colors.muted
    )
end

return GameOver
