-- src/core/audio.lua
-- Gera efeitos sonoros simples (onda quadrada) por código,
-- então o jogo não precisa de nenhum arquivo de áudio.
-- Para usar seus próprios sons, troque createTone por love.audio.newSource("caminho.wav", "static").

local Settings = require("src.config.settings")

local SAMPLE_RATE = 44100
local VOLUME = 0.25

local Audio = {
    sources = {},
}

local function createTone(frequency, duration)
    local sampleCount = math.floor(SAMPLE_RATE * duration)
    local data = love.sound.newSoundData(sampleCount, SAMPLE_RATE, 16, 1)

    for i = 0, sampleCount - 1 do
        local time = i / SAMPLE_RATE
        local envelope = 1 - i / sampleCount -- diminui o volume até zero
        local wave = math.sin(2 * math.pi * frequency * time) >= 0 and 1 or -1
        data:setSample(i, wave * VOLUME * envelope)
    end

    return love.audio.newSource(data)
end

function Audio.load()
    for name, config in pairs(Settings.sounds) do
        Audio.sources[name] = createTone(config.frequency, config.duration)
    end
end

function Audio.play(name)
    local source = Audio.sources[name]
    if source then
        source:stop()
        source:play()
    end
end

return Audio
