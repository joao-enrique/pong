-- src/controllers/player_controller.lua
-- Controla uma raquete com o teclado.

local PlayerController = {}
PlayerController.__index = PlayerController

-- keys = { up = "w", down = "s" }
function PlayerController.new(paddle, keys)
    local self = setmetatable({}, PlayerController)
    self.paddle = paddle
    self.keys = keys

    return self
end

function PlayerController:update()
    local direction = 0

    if love.keyboard.isDown(self.keys.up) then
        direction = direction - 1
    end
    if love.keyboard.isDown(self.keys.down) then
        direction = direction + 1
    end

    self.paddle.direction = direction
end

return PlayerController
