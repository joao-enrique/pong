# Pong em LÖVE2D

Execute com `love pong` (ou arraste a pasta para cima do executável do LÖVE). Requer LÖVE 11.x.

## Controles
- Jogador 1: `W` / `S`
- Jogador 2: `↑` / `↓`
- `P` pausa, `Esc` volta ao menu, `Enter`/`Espaço` confirma

## Estrutura
```
pong/
├── main.lua                  Ponto de entrada (só repassa eventos)
├── conf.lua                  Configuração da janela
└── src/
    ├── config/settings.lua   TODAS as constantes (velocidade, cores, teclas...)
    ├── core/                 Infraestrutura: state_manager, fonts, audio
    ├── entities/             Objetos do jogo: paddle, ball
    ├── controllers/          Quem move a raquete: player_controller, ai_controller
    ├── systems/collision.lua Detecção de colisão
    ├── states/               Telas: menu, play, gameover
    └── ui/hud.lua            Quadra, placar e textos
```
