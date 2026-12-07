-- src/entities/ball.lua
-- Bola: movimento, rebatida nas paredes e nas raquetes.

local Settings = require("src.config.settings")

local Ball = {}
Ball.__index = Ball

function Ball.new()
    local self = setmetatable({}, Ball)
    self.width = Settings.ball.size
    self.height = Settings.ball.size
    self:reset()

    return self
end

-- Coloca a bola no centro, parada, com a velocidade inicial.
function Ball:reset()
    self.x = (Settings.window.width - self.width) / 2
    self.y = (Settings.window.height - self.height) / 2
    self.vx = 0
    self.vy = 0
    self.speed = Settings.ball.initialSpeed
end

-- direction: 1 = vai para a direita, -1 = vai para a esquerda
function Ball:launch(direction)
    local angle = (love.math.random() * 2 - 1) * Settings.ball.launchAngle

    self.vx = direction * self.speed * math.cos(angle)
    self.vy = self.speed * math.sin(angle)
end

-- Retorna "wall" se bateu no teto ou no chão (para tocar som).
function Ball:update(dt)
    self.x = self.x + self.vx * dt
    self.y = self.y + self.vy * dt

    local maxY = Settings.window.height - self.height

    if self.y <= 0 then
        self.y = 0
        self.vy = math.abs(self.vy)
        return "wall"
    elseif self.y >= maxY then
        self.y = maxY
        self.vy = -math.abs(self.vy)
        return "wall"
    end
end

-- outDirection: para qual lado a bola deve sair (1 = direita, -1 = esquerda).
-- Quanto mais longe do centro da raquete, mais inclinado o ângulo.
function Ball:bounceOffPaddle(paddle, outDirection)
    local config = Settings.ball

    local ballCenterY = self.y + self.height / 2
    local offset = (ballCenterY - paddle:getCenterY()) / (paddle.height / 2)
    offset = math.max(-1, math.min(1, offset))

    local angle = offset * config.maxBounceAngle
    self.speed = math.min(self.speed * config.speedIncrease, config.maxSpeed)

    self.vx = outDirection * self.speed * math.cos(angle)
    self.vy = self.speed * math.sin(angle)

    -- Tira a bola de dentro da raquete para não colidir duas vezes
    if outDirection == 1 then
        self.x = paddle.x + paddle.width
    else
        self.x = paddle.x - self.width
    end
end

function Ball:isOutLeft()
    return self.x + self.width < 0
end

function Ball:isOutRight()
    return self.x > Settings.window.width
end

function Ball:draw()
    love.graphics.setColor(Settings.colors.foreground)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

return Ball
