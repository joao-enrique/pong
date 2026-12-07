# Pong em LÖVE2D

Execute com `love pong` (ou arraste a pasta para cima do executável do LÖVE). Requer LÖVE 11.x.

## Controles
- Jogador 1: `W` / `S`
- Jogador 2: `↑` / `↓`
- `P` pausa, `Esc` volta ao menu, `Enter`/`Espaço` confirma
- `F11` alterna tela cheia / janela

## Funciona em qualquer tela
O jogo roda numa resolução virtual de 800x600 (`Settings.window`). O `src/core/screen.lua`
escala tudo para o tamanho real da janela, mantendo a proporção e centralizando
(barras pretas nas sobras). As fontes são recriadas na resolução real, então o texto
continua nítido. Para iniciar em janela, use `fullscreen = false` em `settings.lua`.

## Estrutura
```
pong/
├── main.lua                  Ponto de entrada (repassa eventos e escala a tela)
├── conf.lua                  Configuração da janela (lê settings.lua)
└── src/
    ├── config/settings.lua   TODAS as constantes (velocidade, cores, teclas...)
    ├── core/                 Infraestrutura: state_manager, fonts, audio, screen
    ├── entities/             Objetos do jogo: paddle, ball
    ├── controllers/          Quem move a raquete: player_controller, ai_controller
    ├── systems/collision.lua Detecção de colisão
    ├── states/               Telas: menu, play, gameover
    └── ui/hud.lua            Quadra, placar e textos
```
