-- src/core/state_manager.lua
-- Gerencia qual "tela" (estado) está ativa: menu, jogo, fim de jogo...
-- Cada estado é uma tabela com os métodos opcionais:
--   enter(...), exit(), update(dt), draw(), keypressed(key)

local StateManager = {
    states = {},
    current = nil,
}

function StateManager.register(name, state)
    StateManager.states[name] = state
end

function StateManager.switch(name, ...)
    local nextState = StateManager.states[name]
    assert(nextState, "Estado não registrado: " .. tostring(name))

    local current = StateManager.current
    if current and current.exit then
        current:exit()
    end

    StateManager.current = nextState
    if nextState.enter then
        nextState:enter(...)
    end
end

function StateManager.update(dt)
    local current = StateManager.current
    if current and current.update then
        current:update(dt)
    end
end

function StateManager.draw()
    local current = StateManager.current
    if current and current.draw then
        current:draw()
    end
end

function StateManager.keypressed(key)
    local current = StateManager.current
    if current and current.keypressed then
        current:keypressed(key)
    end
end

return StateManager
