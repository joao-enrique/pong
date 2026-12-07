-- src/config/settings.lua
-- Todas as constantes do jogo ficam aqui. Quer deixar o jogo mais rápido,
-- a raquete maior ou mudar as cores? Altere apenas este arquivo.

local Settings = {}

Settings.window = {
    title = "Pong",
    width = 800,
    height = 600,
}

-- Cores no formato {r, g, b, a} com valores de 0 a 1
Settings.colors = {
    background = { 0.05, 0.05, 0.08 },
    foreground = { 1, 1, 1 },
    muted = { 1, 1, 1, 0.4 },
    highlight = { 1, 0.85, 0.2 },
    overlay = { 0, 0, 0, 0.65 },
}

Settings.paddle = {
    width = 14,
    height = 90,
    speed = 450, -- pixels por segundo
    margin = 30, -- distância da raquete até a borda da tela
}

Settings.ball = {
    size = 14,
    initialSpeed = 380,
    maxSpeed = 900,
    speedIncrease = 1.05, -- multiplicador de velocidade a cada rebatida
    maxBounceAngle = math.rad(55), -- ângulo máximo ao bater na ponta da raquete
    launchAngle = math.rad(25), -- variação aleatória do ângulo no saque
}

Settings.game = {
    winningScore = 7,
    serveDelay = 1.0, -- segundos de espera antes do saque
}

Settings.ai = {
    speed = 330, -- menor que a velocidade do jogador = CPU mais fácil
    deadZone = 12, -- tolerância para não ficar "tremendo"
}

Settings.court = {
    lineWidth = 4,
    dashHeight = 20,
    dashGap = 15,
}

-- Tamanhos de fonte
Settings.fonts = {
    small = 18,
    medium = 30,
    large = 64,
    title = 96,
}

-- Teclas (nomes do LÖVE: https://love2d.org/wiki/KeyConstant)
Settings.controls = {
    player1 = { up = "w", down = "s" },
    player2 = { up = "up", down = "down" },
    pause = "p",
    back = "escape",
    confirm = { "return", "space" },
}

-- Sons gerados por código (sem arquivos): frequência em Hz e duração em segundos
Settings.sounds = {
    paddle = { frequency = 440, duration = 0.08 },
    wall = { frequency = 280, duration = 0.06 },
    score = { frequency = 160, duration = 0.30 },
    menu = { frequency = 520, duration = 0.05 },
    win = { frequency = 660, duration = 0.40 },
}

return Settings
