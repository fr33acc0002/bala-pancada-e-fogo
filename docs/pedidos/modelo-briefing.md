# Modelo de briefing (fase ou feature)

**Status:** **modelo [C]**, 2026-12-08 · **Método:** [`metodo.md`](metodo.md), §8 · Cabe em ~10 linhas. Usar **só termos do** [`02-glossario.md`](../02-glossario.md). Salvar cada pedido como `docs/pedidos/AAAA-MM-DD-nome.md`. Pedidos de **arte** seguem também o registro do ADR 0003 (B5), como em [`arte-spike-01.md`](arte-spike-01.md).

```
Objetivo (1 frase, em termos de experiência do jogador):
Termos do glossário usados:
Regra principal / como se vence / como se perde (falha dura):
O que é NOVO nesta fase (mecânica ou restrição):
Critérios de aceitação (3 a 5 itens, verificáveis):
Fora do escopo desta entrega:
Como vou testar (jogo frio e/ou jogador novo):
```

## Hábitos [método §8]
- **Uma mudança por pedido**; ao final, devolver o que mudou e o que **não** mudou.
- **Crítica antes da correção** (agente separado, sem acesso ao código).
- **Alternativas antes da execução:** "proponha 3 formas de diferenciar esta fase da anterior em *mecânica*".
- **Nunca** "faça como o jogo X": usar "extraia o princípio de X e aplique ao pilar Y" (ADR 0003).

## Exemplo (fase 1, a partir da matriz)
```
Objetivo: o jogador sente poder fácil e entende, sem texto, que o abrigo grande o protege do chefe.
Termos do glossário usados: fase, encontro, chefe, abrigo, cobertura, exposto, porrada, tiro.
Regra principal: vence derrotando o chefe; perde ao zerar a vida e as tentativas (design bible §1).
Novo: nada (fase de ensino); abrigo grande bloqueia o tiro do chefe.
Aceitação: (1) anda, pula e atira com a pistola; (2) o chefe telegrafa o ataque; (3) o abrigo bloqueia tiro e não bloqueia explosão; (4) toda morte se explica em uma frase.
Fora do escopo: arte, som, menu, bomba, co-op.
Teste: jogo frio no dia seguinte + jogador novo (descreve a fase em ~30 s).
```
