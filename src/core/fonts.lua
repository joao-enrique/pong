-- src/core/fonts.lua
-- Carrega as fontes uma única vez e reaproveita (cache).

local Settings = require("src.config.settings")

local Fonts = {
    cache = {},
}

function Fonts.get(name)
    if not Fonts.cache[name] then
        local size = assert(Settings.fonts[name], "Fonte desconhecida: " .. tostring(name))
        Fonts.cache[name] = love.graphics.newFont(size)
    end
    return Fonts.cache[name]
end

function Fonts.use(name)
    love.graphics.setFont(Fonts.get(name))
end

return Fonts
