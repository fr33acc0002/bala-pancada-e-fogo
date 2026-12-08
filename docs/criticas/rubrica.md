# Rubrica do crítico e modelo de rodada

**Status:** **modelo [C]**, 2026-12-08 · **Método:** [`metodo.md`](metodo.md), §6b · A rubrica é proposta de trabalho (não padrão da indústria); ajustar pesos ao gênero.

## Como rodar uma rodada
1. Escolher o crítico: **agente de IA separado, sem acesso ao código nem ao comentário do autor**, vendo só **capturas e vídeo** (ou uma pessoa, se um dia houver). Sem playtest com terceiros (decisão de 2026-11-20): declarar esse limite ao enviar a avaliadores humanos.
2. Pedir **primeiro a crítica**, depois decidir a correção ("liste os 5 defeitos que um crítico apontaria nestas capturas", método §8).
3. Preencher a tabela abaixo (nota 0 a 3, **justificativa de uma linha**).
4. Cada nota **< 2** vira uma linha de decisão (corrigir / aceitar / contestar com motivo) com dono. **Crítica sem decisão registrada não conta como feita.**
5. Salvar como `docs/criticas/AAAA-MM-DD-rodada-N.md` e somar uma linha em [`../processo.md`](../processo.md).

## Rubrica (0 = ausente, 3 = exemplar)
| # | Item | Pergunta | Crítico? |
| --- | --- | --- | --- |
| 1 | Premissa | Entendo o que o jogo é e o que faz de diferente em 30 s? | |
| 2 | Originalidade | Há algo que não vi em outro jogo? Algo parece herdado? | |
| 3 | Núcleo | A ação principal é satisfatória por si só (sem arte)? | **sim** |
| 4 | Legibilidade | Sei onde estou, o que importa e o que fazer agora, sem texto? | **sim** |
| 5 | Identidade | Há linguagem visual única e consistente (cor, tipo, UI, mundo)? | |
| 6 | Game feel | Impacto, som, resposta, câmera: o jogo "responde"? | **sim** |
| 7 | Progressão | Cada fase ensina ou pede algo novo? A curva faz sentido? | |
| 8 | Justiça | Quando perco, sei por quê? A dificuldade parece justa? | **sim** |
| 9 | Acabamento | Menu, transições, erros, tela de falha e vitória, acessibilidade | |
| 10 | Coesão | Tudo remete à mesma ideia, ou há partes "coladas"? | |

**Metas [método]:** fatia vertical (P4): nenhum item < 2. Final (P7): média ≥ 2,3 e nenhum item crítico (3, 4, 6, 8) < 2.
**Itens específicos deste jogo [C]** para o crítico olhar: o **abrigo** se distingue do cenário comum? O **ritmo** parece rápido (não "anda e para")? O **humor sombrio** aparece sem atrapalhar a leitura?

## Modelo de rodada (copiar)
```
# Rodada N: AAAA-MM-DD
Etapa / versão: ______   Crítico: ______   Material visto: capturas / vídeo (quais)
| # | Item | Nota | Justificativa (1 linha) |
| 1 | Premissa | | |
... (10 itens)
Média: ___   Itens críticos < 2: ___
Decisões (para cada nota < 2): item | corrigir / aceitar / contestar | motivo | dono
Limites desta rodada: (ex.: sem playtest com terceiros; viés do crítico-agente)
```
