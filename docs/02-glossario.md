# 02-glossário: bala-pancada-e-fogo (nome provisório)

**Status:** **rascunho [C]** de 2026-12-08, a confirmar pelo Marcelo · **Método:** etapa 3, portão P3 ([`metodo.md`](metodo.md)) · **Regra:** um termo = um significado. Pedidos de implementação e briefings usam **só** os termos desta página; o que não está aqui entra primeiro aqui.

**Legenda:** **[M]** = decisão do Marcelo (vem do pitch) · **[C]** = proposta do Claude, a confirmar. "Evitar" lista os sinônimos que **não** devem ser usados com esse sentido, para não gerar a falha de vocabulário que o método descreve (um termo lido de dois jeitos).

## Estrutura do jogo
| Termo | Significado (uma linha) | Evitar |
| --- | --- | --- |
| **Fase** | Percurso lateral do início até o chefe; 6 no jogo completo [M, ADR 0004]. | nível, mapa, missão |
| **Trecho** | Parte da fase entre dois pontos marcados; unidade de ritmo dentro da fase. [C] | seção, tela |
| **Encontro** | Grupo de inimigos ou obstáculo que o jogador resolve de uma vez; dura segundos, não minutos [M, pilar do ritmo]. | onda (reservado à produção, ver método), horda |
| **Chefe** | Inimigo final da fase, com padrão de ataque próprio; pede uma arma ou um abrigo específico. [M] | boss, miniboss |
| **Ponto marcado** | Local da fase desenhado para um encontro com abrigo (ex.: a "casa" ou o "veículo"). [C] | checkpoint (ver *Retomada*) |
| **Retomada** | Ponto onde o jogador volta após perder. [C] | checkpoint, save |

## Jogador e entrada
| Termo | Significado | Evitar |
| --- | --- | --- |
| **Jogador** | Quem controla um personagem; sempre tem um **índice** (0 a 3). Estado e entrada são por índice [ADR 0001]. | player (no texto; no código `player_index` é permitido) |
| **Protagonista** | O contador que virou pistoleiro. [M] Nome próprio `[DECIDIR]`. | herói (só em nomes de arquivo antigos do spike) |
| **Dispositivo** | Teclado ou controle ligado a um jogador. | |

## Combate
| Termo | Significado | Evitar |
| --- | --- | --- |
| **Tiro** | Ataque à distância com a arma equipada. | |
| **Porrada** | Ataque corpo a corpo, sem gastar munição. [C, vem de "tiro, porrada e bomba"] | soco, melee |
| **Bomba** | Explosivo arremessado; consumível limitado, com área de efeito. [C] | granada (a menos que seja o nome de um item específico) |
| **Arma** | Item de tiro com **papel** e **fraqueza** próprios [M, pilar 1]. | |
| **Papel (da arma)** | Para que a arma serve (ex.: limpar grupo, atravessar blindagem). [C] | classe, tipo |
| **Fraqueza (da arma)** | Situação em que a arma é ruim; sem fraqueza, a arma é decorativa [M, pilar 1]. | |
| **Munição** | Quantidade de tiros antes da recarga; por jogador. | |
| **Recarga** | Tempo de reabastecer a munição. | |
| **Dano** | Perda de **vida** causada por tiro, porrada, bomba ou explosão do cenário. | |
| **Vida** | O que o jogador perde com dano; ao zerar, perde uma tentativa. Regra exata no `04-design-bible`. [C] | HP, energia |
| **Tentativa** | Chance de jogar um trecho antes de voltar à retomada. [C] | continue, crédito (reservado, se vier o tema de fliperama) |

## Cenário e cobertura
| Termo | Significado | Evitar |
| --- | --- | --- |
| **Abrigo** | Objeto do cenário (caixote, balcão, casa, veículo) que **bloqueia tiros** quando o jogador está atrás dele. | cobertura (que é o estado, não o objeto) |
| **Cobertura** | O estado de estar protegido atrás de um abrigo. **Situacional**: acontece em encontros desenhados, sem botão de "modo cobertura" obrigatório [C, papel ajustado no pitch]. Não é pilar. | esconder, agachar (ação, não o estado) |
| **Exposto** | Estado de não estar em cobertura, ou de ter saído dela para atirar. | |
| **Cenário destrutível** | Parte do cenário que quebra com dano; pode remover um abrigo. [C] | quebrável |
| **Cobertura bilateral** | Inimigos também usam abrigos (ideia de referência a testar no P2). [C] | |

## Processo (vale para os docs, não para o jogo)
| Termo | Significado |
| --- | --- |
| **Caixa cinza** | Protótipo só com retângulos, sem arte nem som (portão P2). |
| **Jogo frio** | Jogar no dia seguinte sem reler as regras, anotando a primeira tentativa à parte. |
| **Jogador novo** | Agente de IA que joga sem conhecer o jogo (no lugar de playtest com terceiros). |
| **Spike** | Experimento descartável de tempo fixo; nada dele vira o jogo (ex.: spike 01). |
| **Portão (P0 a P8)** | Pergunta que precisa ter resposta "sim" para passar à etapa seguinte. |
| **Onda** | Lote de fases produzidas juntas, com playtest e rubrica (etapa 6 do método). |

## Pendências do glossário
- [ ] Confirmar com o Marcelo os termos marcados [C], em especial **cobertura × abrigo**, **porrada** e **bomba**.
- [ ] Decidir o nome do protagonista e das armas (todos próprios, ADR 0003).
- [ ] Fechar a regra de **vida/tentativa** no `04-design-bible`.
- [ ] Revisar o glossário depois do P2: o que o protótipo mostrar que existe e não tem nome entra aqui.
