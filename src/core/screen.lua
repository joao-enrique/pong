-- src/core/screen.lua
-- Resolução virtual: o jogo é desenhado em Settings.window.width x height e
-- esta classe escala tudo para caber em qualquer janela/monitor, mantendo a
-- proporção (com barras pretas quando necessário).

local Settings = require("src.config.settings")

local Screen = {
    scale = 1,
    offsetX = 0,
    offsetY = 0,
}

-- Calcula escala e margens. Chamar ao iniciar e sempre que a janela mudar.
function Screen.resize(windowWidth, windowHeight)
    local virtualWidth = Settings.window.width
    local virtualHeight = Settings.window.height

    Screen.scale = math.min(windowWidth / virtualWidth, windowHeight / virtualHeight)
    Screen.offsetX = (windowWidth - virtualWidth * Screen.scale) / 2
    Screen.offsetY = (windowHeight - virtualHeight * Screen.scale) / 2
end

-- Executa drawFunction dentro da área escalada e centralizada do jogo.
function Screen.draw(drawFunction)
    local virtualWidth = Settings.window.width
    local virtualHeight = Settings.window.height

    love.graphics.clear(0, 0, 0) -- cor das barras laterais

    -- O scissor impede que o jogo desenhe (ou limpe) fora da área virtual
    love.graphics.setScissor(
        math.floor(Screen.offsetX),
        math.floor(Screen.offsetY),
        math.ceil(virtualWidth * Screen.scale),
        math.ceil(virtualHeight * Screen.scale)
    )

    love.graphics.push()
    love.graphics.translate(Screen.offsetX, Screen.offsetY)
    love.graphics.scale(Screen.scale)

    drawFunction()

    love.graphics.pop()
    love.graphics.setScissor()
end

function Screen.toggleFullscreen()
    love.window.setFullscreen(not love.window.getFullscreen())
    Screen.resize(love.graphics.getDimensions())
end

return Screen
