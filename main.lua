-- main.lua
-- Ponto de entrada. Apenas repassa os eventos do LÖVE para o gerenciador de estados.

local Audio = require("src.core.audio")
local StateManager = require("src.core.state_manager")

local MAX_DT = 1 / 30 -- evita saltos grandes quando a janela trava/arrasta

function love.load()
    love.math.setRandomSeed(os.time())

    Audio.load()

    StateManager.register("menu", require("src.states.menu"))
    StateManager.register("play", require("src.states.play"))
    StateManager.register("gameover", require("src.states.gameover"))

    StateManager.switch("menu")
end

function love.update(dt)
    StateManager.update(math.min(dt, MAX_DT))
end

function love.draw()
    StateManager.draw()
end

function love.keypressed(key)
    StateManager.keypressed(key)
end
