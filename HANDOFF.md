# HANDOFF

## Objetivo
MyOPlay: player IPTV local (Vue 3 + Vite + Vuetify, empacotado com Electron).

## Feito por último (0.57.0)
O player só aparece com algo tocando. Sem reprodução, o catálogo ocupa a tela inteira (desktop).
Anterior (0.56.0): modo "preencher a janela" no player (botão na barra ou `T`; `Esc` sai).

## Decisões
- Sem reprodução: `catalogExpanded` é automático e o botão de expandir/recolher fica oculto; no mobile só o quadro vazio sumiu (mantém "Continuar assistindo").
- Só CSS (`position: fixed`) sobre o player; o vídeo não é movido no DOM.
- Faixa de EPG aparece ao entrar, trocar de canal/programa e mexer o mouse; some após 5 s.
- `pnpm install:linux` gera o pacote pacman e instala no sistema (pede sudo). Atalho do menu: MyoPlay.
- Abaixo do player ao vivo aparece a programação do canal; o guia abre já no canal em exibição e tem botão de voltar à página anterior.
- Controles aparecem apenas com o mouse sobre a área deles (72 px no topo, 120 px embaixo).
- `App.vue` recarrega "agora / a seguir" quando o programa termina.

## Estado atual
Typecheck, testes e build passando. Testado no Chromium com lista fictícia; não testado no Electron nem em largura mobile.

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
