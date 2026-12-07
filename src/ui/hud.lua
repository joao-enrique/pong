-- src/ui/hud.lua
-- Elementos visuais reutilizáveis: quadra, placar, textos centralizados.

local Settings = require("src.config.settings")
local Fonts = require("src.core.fonts")

local HUD = {}

function HUD.drawCourt()
    local court = Settings.court
    local width = Settings.window.width
    local height = Settings.window.height
    local x = (width - court.lineWidth) / 2

    love.graphics.setColor(Settings.colors.muted)

    local y = 0
    while y < height do
        love.graphics.rectangle("fill", x, y, court.lineWidth, court.dashHeight)
        y = y + court.dashHeight + court.dashGap
    end
end

function HUD.drawScores(leftScore, rightScore)
    local halfWidth = Settings.window.width / 2

    Fonts.use("large")
    love.graphics.setColor(Settings.colors.foreground)
    love.graphics.printf(tostring(leftScore), 0, 30, halfWidth, "center")
    love.graphics.printf(tostring(rightScore), halfWidth, 30, halfWidth, "center")
end

-- Texto centralizado horizontalmente na tela.
function HUD.drawCenteredText(text, y, fontName, color)
    Fonts.use(fontName)
    love.graphics.setColor(color or Settings.colors.foreground)
    love.graphics.printf(text, 0, y, Settings.window.width, "center")
end

-- Escurece a tela (usado na pausa).
function HUD.drawOverlay()
    love.graphics.setColor(Settings.colors.overlay)
    love.graphics.rectangle("fill", 0, 0, Settings.window.width, Settings.window.height)
end

return HUD
