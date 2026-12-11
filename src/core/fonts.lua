local Settings = require("src.config.settings")

local Fonts = {
    cache = {},
    scale = 1,
}

-- Chamar quando a escala da tela mudar: recria as fontes na nova resolução.
function Fonts.setScale(scale)
    if scale ~= Fonts.scale then
        Fonts.scale = scale
        Fonts.cache = {}
    end
end

function Fonts.get(name)
    if not Fonts.cache[name] then
        local size = assert(Settings.fonts[name], "Fonte desconhecida: " .. tostring(name))
        Fonts.cache[name] = love.graphics.newFont("src/core/Silkscreen-Bold.ttf", size, "normal", Fonts.scale)
        Fonts.cache[name]:setFilter("nearest", "nearest")
    end
    return Fonts.cache[name]
end

function Fonts.use(name)
    love.graphics.setFont(Fonts.get(name))
end

return Fonts
