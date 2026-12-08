# Postmortem (1 página): bala-pancada-e-fogo (nome provisório)

**Status:** **modelo [C] em branco**, criado em 2026-12-08. **Ainda não há o que avaliar:** nenhum spike nem protótipo foi executado. O método pede o postmortem no fim ([`metodo.md`](metodo.md), etapa 7, e portão P7), e o ADR 0004 o inclui no que sobra se o projeto parar na demo. **Regra:** só preencher com fatos observados; o que não aconteceu fica em branco, sem chute. Atualizar ao fim de cada fase fechada (a versão `vX.Y.Z` guarda o estado) e fechar a página no P7, ou antes, se o projeto parar.

**Marco em que foi escrito:** `[ ] P2 (protótipo)  [ ] P4 (fatia vertical, demo)  [ ] P7 (jogo completo)  [ ] parou em: ______`
**Data:** ______ · **Versão/tag:** ______

## 1. O que foi entregue
Uma frase com o que existe jogável hoje (ex.: "1 fase em caixa cinza com chefe e abrigo", "demo de 1 fase no itch.io em PT-BR"). Link ou caminho do build.
> ______

## 2. Custo real × estimado
| Item | Estimado | Real | Observação |
| --- | --- | --- | --- |
| Spike 01 (Godot) | 2 h (ADR 0001) | | |
| Protótipo da semana 1 | ~1 semana (ADR 0004) | | Estourou 2x? (gatilho de corte) |
| Fatia vertical | | | Estourou 3x? (gatilho de revisão, ADR 0004) |
| Ferramentas pagas | R$ 0 (sem assinatura nova, ADR 0003) | | |

## 3. O que funcionou
- ______ (decisão, ferramenta ou hábito que valeu repetir)
- ______
- ______

## 4. O que não funcionou
- ______ (com a evidência: tentativa, tempo, erro)
- ______
- ______

## 5. O que mudaria
- ______ (a mudança concreta, para o próximo projeto ou a próxima fase)
- ______

## 6. As apostas do projeto: o que a evidência disse
| Aposta | Fonte | Resultado | Evidência |
| --- | --- | --- | --- |
| Godot 4 + GDScript atende web e 2 jogadores | ADR 0001, spike 01 | | |
| Abrigo usado **por escolha**, sem quebrar o ritmo | ADR 0002, P2 | | |
| Arte híbrida (procedural + edição) tem identidade própria | ADR 0003, P3 | | |
| 6 fases cabem no prazo | ADR 0004 | | |
| "Mais uma": o Marcelo jogou de novo por vontade própria | Pitch, P2 | | |

## 7. Limites conhecidos
- **Sem playtest com terceiros** (decisão de 2026-11-20): o retorno vem do autor ("jogo frio") e do agente "jogador novo". Isso **não prova diversão para outras pessoas**; declarar na página do itch.io.
- Viés do autor: joga melhor que um novato (dificuldade medida na 1ª tentativa, com folga).
- ______ (outros que apareceram)

## 8. Decisões que viraram ADR ou emenda
Lista de ADRs criados ou emendados no período, com data (ex.: emenda ao ADR 0004 por corte de fase).
> ______

## 9. Próximo passo
Um único próximo passo, ou "encerrado" com o motivo.
> ______
