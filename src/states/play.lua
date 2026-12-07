-- src/states/play.lua
-- A partida em si: junta entidades, controllers, colisão e placar.

local Settings = require("src.config.settings")
local Audio = require("src.core.audio")
local StateManager = require("src.core.state_manager")
local Ball = require("src.entities.ball")
local Paddle = require("src.entities.paddle")
local PlayerController = require("src.controllers.player_controller")
local AIController = require("src.controllers.ai_controller")
local Collision = require("src.systems.collision")
local HUD = require("src.ui.hud")

local Play = {}

local PLAYER_NAMES = {
    single = { left = "Você", right = "CPU" },
    versus = { left = "Jogador 1", right = "Jogador 2" },
}

-- direction: para qual lado a bola será lançada após a espera
function Play:startServe(direction)
    self.ball:reset()
    self.serveDirection = direction
    self.serveTimer = Settings.game.serveDelay
end

function Play:enter(mode)
    local window = Settings.window
    local paddleConfig = Settings.paddle

    self.mode = mode
    self.names = PLAYER_NAMES[mode]
    self.paused = false
    self.score = { left = 0, right = 0 }

    self.leftPaddle = Paddle.new(paddleConfig.margin)
    self.rightPaddle = Paddle.new(window.width - paddleConfig.margin - paddleConfig.width)
    self.ball = Ball.new()

    self.controllers = {
        PlayerController.new(self.leftPaddle, Settings.controls.player1),
    }

    if mode == "single" then
        table.insert(self.controllers, AIController.new(self.rightPaddle, self.ball, 1))
    else
        table.insert(self.controllers, PlayerController.new(self.rightPaddle, Settings.controls.player2))
    end

    self:startServe(love.math.random(2) == 1 and 1 or -1)
end

function Play:keypressed(key)
    if key == Settings.controls.pause then
        self.paused = not self.paused
    elseif key == Settings.controls.back then
        StateManager.switch("menu")
    end
end

function Play:update(dt)
    if self.paused then
        return
    end

    for _, controller in ipairs(self.controllers) do
        controller:update(dt)
    end
    self.leftPaddle:update(dt)
    self.rightPaddle:update(dt)

    if self.serveTimer > 0 then
        self.serveTimer = self.serveTimer - dt
        if self.serveTimer <= 0 then
            self.ball:launch(self.serveDirection)
        end
        return
    end

    if self.ball:update(dt) == "wall" then
        Audio.play("wall")
    end

    self:handlePaddleCollisions()
    self:handleScoring()
end

function Play:handlePaddleCollisions()
    local ball = self.ball

    if ball.vx < 0 and Collision.aabb(ball, self.leftPaddle) then
        ball:bounceOffPaddle(self.leftPaddle, 1)
        Audio.play("paddle")
    elseif ball.vx > 0 and Collision.aabb(ball, self.rightPaddle) then
        ball:bounceOffPaddle(self.rightPaddle, -1)
        Audio.play("paddle")
    end
end

function Play:handleScoring()
    if self.ball:isOutLeft() then
        self:addPoint("right")
    elseif self.ball:isOutRight() then
        self:addPoint("left")
    end
end

-- side: "left" ou "right" (quem marcou o ponto)
function Play:addPoint(side)
    self.score[side] = self.score[side] + 1

    if self.score[side] >= Settings.game.winningScore then
        Audio.play("win")
        StateManager.switch("gameover", self.names[side], self.mode)
        return
    end

    Audio.play("score")

    -- Quem sofreu o ponto recebe o saque
    local direction = (side == "left") and 1 or -1
    self:startServe(direction)
end

function Play:draw()
    love.graphics.clear(Settings.colors.background)

    HUD.drawCourt()
    HUD.drawScores(self.score.left, self.score.right)
    self.leftPaddle:draw()
    self.rightPaddle:draw()
    self.ball:draw()

    if self.paused then
        HUD.drawOverlay()
        HUD.drawCenteredText("PAUSADO", 240, "large")
        HUD.drawCenteredText("P: continuar     Esc: menu", 340, "small", Settings.colors.muted)
    end
end

return Play
