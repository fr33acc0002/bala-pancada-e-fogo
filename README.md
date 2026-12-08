# bala-pancada-e-fogo (nome provisório)

Run and gun 2D de rolagem lateral, em desenvolvimento, em **Godot 4 (GDScript)** (ADR 0001). Tema, arte, tom, jogadores e prazo do 1º marco já respondidos (ver `docs/00-pitch.md`); o eixo (ADR 0002) está aceito a validar no P2; o nome segue provisório.

Segue o método de `docs/metodo.md` (8 etapas com portões). Regra do método: **nada de nível 2 sem `00`, `02`, `03` e `04` escritos.**

## Estrutura (template da §5 do método)

| Caminho | Estado |
| --- | --- |
| `docs/00-pitch.md` | rascunho com `[DECIDIR]` (atalho para o vault de notas) |
| `docs/01-referencias/` | fichas de Metal Slug, Aqua Ippan, Guns, Gore & Cannoli, fan games, pendências (atalho para o vault) |
| `docs/metodo.md` | método "como iniciar um jogo do zero" (atalho para o vault) |
| `docs/spike-01-godot.md` | roteiro do spike de 2 h (Godot, 2 controles, cobertura, export web); ainda não executado |
| `docs/termos-ferramentas-ia.md` | comparação dos termos de uso comercial das ferramentas de IA (para o ADR 0003) |
| `tools/art/gen_spike.py`, `assets/spike/`, `docs/pedidos/arte-spike-01.md` | spike de arte procedural (caminho 1 do ADR 0003): sprites por código, registro de geração |
| `docs/adr/` | decisões; ver `docs/adr/README.md` |
| `docs/02-glossario.md`, `03-style-guide.md`, `04-design-bible.md` | **rascunhos [C]** de 2026-12-08, a confirmar pelo Marcelo (o style guide só vale depois do P2) |
| `docs/05-matriz-de-conteudo.md` | **rascunho [C]** de 2026-12-08 (as 6 fases); só a fase 1 é testada no P2, o resto é hipótese |
| `docs/mapa-de-originalidade.md`, `docs/prototipo-semana-1.md`, `docs/itch-io.md`, `docs/postmortem.md`, `docs/processo.md` | rascunhos e modelos [C] de 2026-12-08 (o postmortem e o processo são registros vivos, em branco até haver o que medir) |
| `docs/playtests/modelo.md`, `docs/criticas/rubrica.md`, `docs/pedidos/modelo-briefing.md` | modelos de playtest, rubrica do crítico e briefing; as pastas ainda não têm registros reais |
| `src/`, `test/` | vazias (o projeto Godot ainda não foi criado; ver spike no ADR 0001) |

## Atalhos (symlinks)

> **Não versionados:** `docs/00-pitch.md`, `docs/01-referencias` e `docs/metodo.md` existem só na máquina do Marcelo (estão no `.gitignore`); quem clonar o repositório não os verá. A fonte única é o vault de notas.

`docs/00-pitch.md`, `docs/01-referencias` e `docs/metodo.md` apontam para o vault `/home/marcelo/Desktop/notas-github/md/criacao-conteudo/referencias/roteiro/`, que é a **fonte única**. Editar por qualquer caminho altera o mesmo arquivo. Se o vault mudar de lugar, os atalhos quebram; se este diretório virar repositório git, decidir se os docs são copiados para dentro (hoje não são).

## Regras herdadas do police-chases
- Idioma do projeto (código, comentários, docs): português.
- Direitos: tema, arte, nomes e áudio próprios (ADR 0003, a escrever).
- Sem playtest com terceiros (decisão do Marcelo, 2026-11-20).
- Commit só quando o Marcelo pedir.
