-- main.lua
-- Ponto de entrada. Repassa os eventos do LÖVE para o gerenciador de estados
-- e cuida da escala da tela.

local Audio = require("src.core.audio")
local Fonts = require("src.core.fonts")
local Screen = require("src.core.screen")
local Settings = require("src.config.settings")
local StateManager = require("src.core.state_manager")

local MAX_DT = 1 / 30 -- evita saltos grandes quando a janela trava/arrasta

local function updateScreenScale(width, height)
    Screen.resize(width, height)
    Fonts.setScale(Screen.scale)
end

function love.load()
    love.math.setRandomSeed(os.time())

    updateScreenScale(love.graphics.getDimensions())
    Audio.load()

    StateManager.register("menu", require("src.states.menu"))
    StateManager.register("play", require("src.states.play"))
    StateManager.register("gameover", require("src.states.gameover"))

    StateManager.switch("menu")
end

function love.resize(width, height)
    updateScreenScale(width, height)
end

function love.update(dt)
    StateManager.update(math.min(dt, MAX_DT))
end

function love.draw()
    Screen.draw(StateManager.draw)
end

function love.keypressed(key)
    if key == Settings.controls.fullscreen then
        Screen.toggleFullscreen()
        updateScreenScale(love.graphics.getDimensions())
        return
    end

    StateManager.keypressed(key)
end
