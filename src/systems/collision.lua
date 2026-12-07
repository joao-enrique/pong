-- src/systems/collision.lua
-- Funções de colisão. Qualquer objeto com x, y, width e height funciona.

local Collision = {}

function Collision.aabb(a, b)
    return a.x < b.x + b.width
        and a.x + a.width > b.x
        and a.y < b.y + b.height
        and a.y + a.height > b.y
end

return Collision
