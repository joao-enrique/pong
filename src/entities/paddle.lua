-- src/entities/paddle.lua
-- Raquete. Ela não sabe quem a controla: um controller só define `direction`
-- (-1 = sobe, 0 = parada, 1 = desce).

local Settings = require("src.config.settings")

local Paddle = {}
Paddle.__index = Paddle

function Paddle.new(x)
    local config = Settings.paddle

    local self = setmetatable({}, Paddle)
    self.x = x
    self.width = config.width
    self.height = config.height
    self.speed = config.speed
    self:reset()

    return self
end

function Paddle:reset()
    self.y = (Settings.window.height - self.height) / 2
    self.direction = 0
end

function Paddle:getCenterY()
    return self.y + self.height / 2
end

function Paddle:update(dt)
    local maxY = Settings.window.height - self.height

    self.y = self.y + self.direction * self.speed * dt
    self.y = math.max(0, math.min(self.y, maxY))
end

function Paddle:draw()
    love.graphics.setColor(Settings.colors.foreground)
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

return Paddle
