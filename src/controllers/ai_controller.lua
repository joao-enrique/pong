-- src/controllers/ai_controller.lua
-- CPU simples: persegue a bola quando ela vem em sua direção
-- e volta para o centro quando ela se afasta.

local Settings = require("src.config.settings")

local AIController = {}
AIController.__index = AIController

-- side: 1 se a raquete está à direita, -1 se está à esquerda
function AIController.new(paddle, ball, side)
    local self = setmetatable({}, AIController)
    self.paddle = paddle
    self.ball = ball
    self.side = side

    paddle.speed = Settings.ai.speed

    return self
end

function AIController:update()
    local ballIsComing = self.ball.vx * self.side > 0

    local targetY
    if ballIsComing then
        targetY = self.ball.y + self.ball.height / 2
    else
        targetY = Settings.window.height / 2
    end

    local difference = targetY - self.paddle:getCenterY()

    if math.abs(difference) <= Settings.ai.deadZone then
        self.paddle.direction = 0
    elseif difference < 0 then
        self.paddle.direction = -1
    else
        self.paddle.direction = 1
    end
end

return AIController
