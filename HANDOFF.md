# HANDOFF

## Objetivo
MyOPlay: player IPTV local (Vue 3 + Vite + Vuetify, empacotado com Electron).

## Feito por último (0.56.1)
Ícone novo (play escuro sobre verde do tema; fonte em `build/icon.svg`).
Anterior (0.56.0):
Modo "preencher a janela" no player (botão na barra ou `T`; `Esc` sai).

## Decisões
- Só CSS (`position: fixed`) sobre o player; o vídeo não é movido no DOM.
- Faixa de EPG aparece ao entrar, trocar de canal/programa e mexer o mouse; some após 5 s.
- Controles aparecem apenas com o mouse sobre a área deles (72 px no topo, 120 px embaixo).
- `App.vue` recarrega "agora / a seguir" quando o programa termina.

## Estado atual
Typecheck, testes e build passando. Testado no Chromium com lista e EPG fictícios; não testado no Electron.

## Próximos passos
Nenhum pendente.

## Como rodar
```bash
pnpm dev
```
```bash
pnpm electron:dev
```
```bash
pnpm type-check && pnpm test
```
