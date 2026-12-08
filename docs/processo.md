# Processo: tempo, custo, rodadas e defeitos abertos

**Status:** **registro vivo**, criado em 2026-12-08 · **Método:** [`metodo.md`](metodo.md), §5 · **Regra:** só registrar o que foi medido; célula em branco = ainda não medido. O custo calibra as estimativas das etapas seguintes (método, etapa 4).

## Por etapa
| Etapa (portão) | Estado | Tempo gasto | Custo (US$ ou tokens) | Rodadas de crítica | Defeitos abertos |
| --- | --- | --- | --- | --- | --- |
| P0 Pitch | fechado em 2026-12-07 | | | | Pendências do pitch (anti-pilares, loops, cobertura) |
| P1 Originalidade | rascunho ([`mapa-de-originalidade.md`](mapa-de-originalidade.md), ADR 0003 proposta) | | | | Ferramenta de IA e termos arquivados (ADR 0003); busca de nome |
| Spike 01 | roteiro revisado; **não executado** | | | | Export templates não instalados |
| P2 Protótipo (semana 1) | roteiro em [`prototipo-semana-1.md`](prototipo-semana-1.md); **não iniciado** | | | | |
| P3 Style guide | rascunho [C] ([`03-style-guide.md`](03-style-guide.md)); faltam moodboard e telas-chave | | | | |
| P4 Fatia vertical | não iniciado | | | | |
| P5 Sistemas e regras | rascunhos [C] (design bible, matriz) | | | | |
| P6 Ondas | não iniciado | | | | |
| P7/P8 Final e publicação | não iniciado | | | | |

## Gatilhos de revisão (ADR 0004)
- Protótipo estourou **2x** a semana → encolher o jogo completo (6 → 4 fases).
- Fatia vertical custou **mais de 3x** a estimativa → rever o número de fases e a régua de arte.

## Rodadas de crítica
Uma linha por rodada; detalhes em [`criticas/`](criticas/rubrica.md).
| Data | Etapa | Quem (agente ou pessoa) | Média | Itens < 2 | Decisões registradas? |
| --- | --- | --- | --- | --- | --- |
| | | | | | |

## Playtests
Uma linha por sessão; detalhes em [`playtests/`](playtests/modelo.md).
| Data | Etapa | Tipo (jogo frio / jogador novo) | Quis "mais uma"? | Mudança resultante |
| --- | --- | --- | --- | --- |
| | | | | |

## Ferramentas e custo recorrente
- Sem assinatura nova (decisão do Marcelo, ADR 0003): custo de ferramentas = Claude já assinado; itch.io é gratuito para publicar.
- Registrar aqui qualquer gasto novo **antes** de assumi-lo.
