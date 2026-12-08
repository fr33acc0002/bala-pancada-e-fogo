# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

> **Referências do projeto (ler primeiro):** `/home/marcelo/Desktop/notas-github/md/criacao-conteudo/referencias/roteiro/run-and-gun/`
> Pitch (`00-pitch.md`), fichas dos jogos de referência (`fichas/`), fan games, pendências e log de pesquisa. É a **fonte única** das notas: os atalhos `docs/00-pitch.md`, `docs/01-referencias` e `docs/metodo.md` apontam para lá (symlinks, não versionados).

Este arquivo orienta o Claude Code (claude.ai/code) ao trabalhar neste repositório.

**bala-pancada-e-fogo** (nome provisório): run and gun 2D de rolagem lateral, máfia de época sombria e com humor, em **Godot 4 + GDScript**. Idioma do projeto (docs, comentários e commits): português (PT-BR). Notas locais e regras de commit/co-author: `CLAUDE.local.md` (não versionado).

## Onde está cada coisa

- `docs/adr/`: decisões (0001 engine, 0002 eixo, 0003 direitos e arte por IA, 0004 escopo e corte). Índice em `docs/adr/README.md`.
- `docs/02-glossario.md`, `03-style-guide.md`, `04-design-bible.md`: **rascunhos [C]** (2026-12-08), a confirmar. Usar só os termos do glossário; números do design bible são hipóteses a calibrar no P2. `05-matriz-de-conteudo.md` (6 fases) também é rascunho [C]; só a fase 1 é testada no P2.
- Modelos e registros [C]: `docs/prototipo-semana-1.md` (roteiro do P2), `mapa-de-originalidade.md`, `itch-io.md`, `processo.md`, `postmortem.md` (em branco até haver o que medir), `playtests/modelo.md`, `criticas/rubrica.md`, `pedidos/modelo-briefing.md`.
- `docs/spike-01-godot.md`: roteiro do spike de 2 h no Godot (não executado).
- `docs/pedidos/`: registro de geração de cada ativo de arte.
- `tools/art/gen_spike.py` e `assets/spike/`: arte procedural do spike (Pillow).
- Método de 8 etapas com portões P0 a P8: `docs/metodo.md` (atalho para o vault). O protótipo da semana 1 é em **caixa cinza, sem arte** (P2).

## Comandos

O protótipo (esqueleto em GDScript) fica em `src/` (ver `src/README.md`); `test/` só tem dados do editor. Não há build nem lint. O que roda hoje:

- Regerar a arte do spike (determinístico, só Pillow): `python3 tools/art/gen_spike.py` → grava em `assets/spike/`.
- Teste de fumaça do protótipo, sem janela: `<godot> --headless --path src -s res://tools/smoke_test.gd` (imprime `SMOKE OK`; na 1ª vez rodar antes `--import`).
- Editor Godot 4.7.2 (disco externo): `/media/marcelo/623CCDB03CCD7F91/zArmazenamento/godot/4.7.2/Godot_v4.7.2-stable_linux.x86_64`. O projeto do spike 01 fica **fora do repositório** (`.../godot/spike-godot-01/`) e é descartável.

## Regras

- Nada de terceiros (nome, personagem, som, sprite, estrutura de roteiro) dos jogos de referência (ADR 0003).
- Arquitetura pensada para co-op futuro de até 4: estado e entrada por jogador (ADR 0001).
- Versões: cada fase fechada vira tag `vX.Y.Z` e branch `release/vX.Y.Z` (detalhes no `CLAUDE.local.md`).
- Só fazer commit, PR ou push quando o Marcelo pedir explicitamente.
