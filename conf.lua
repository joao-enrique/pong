local Settings = require("src.config.settings")

function love.conf(t)
    t.identity = "pong"
    t.version = "11.5"

    t.window.title = Settings.window.title
    t.window.width = Settings.window.width
    t.window.height = Settings.window.height
    t.window.fullscreen = Settings.window.fullscreen
    t.window.resizable = Settings.window.resizable
    t.window.minwidth = Settings.window.minWidth
    t.window.minheight = Settings.window.minHeight
    t.window.vsync = 1

    -- Módulos que o jogo não usa (inicia mais rápido)
    t.modules.physics = false
    t.modules.joystick = false
    t.modules.video = false
end
