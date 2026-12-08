# 05-matriz de conteúdo: bala-pancada-e-fogo (nome provisório)

**Status:** **rascunho [C]** de 2026-12-08, a confirmar pelo Marcelo · **Método:** etapa 5 ([`metodo.md`](metodo.md)) · **Termos:** [`02-glossario.md`](02-glossario.md) · **Regras:** [`04-design-bible.md`](04-design-bible.md) §6 e [ADR 0004](adr/0004-escopo-e-corte.md).

> **Aviso:** o método manda escrever a matriz **depois do P2**. Este rascunho é uma hipótese de trabalho para o Marcelo reagir; **a fase 1 é a única que o protótipo da semana 1 testa**, e o resultado do P2 pode derrubar o resto (principalmente o papel do abrigo, ADR 0002). Cenários, nomes e chefes são **provisórios e próprios** (ADR 0003): nada vem de obra de terceiros. Nenhum número de dificuldade foi jogado.

**Regra de ouro [ADR 0004]:** dois níveis consecutivos **nunca** diferem só em cenário. Se a coluna "mecânica nova" **e** "restrição nova" ficam vazias, a fase é cortada ou fundida.

## Matriz
| # | Fase (nome provisório) | Assinatura (ambiente, perigo, chefe) | Mecânica nova | Restrição nova | Emoção alvo | Dificuldade (hipótese) | O que o jogador aprende |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | **Rua do cortiço** | Beco de prédios baixos à noite; sem perigo de cenário; **chefe:** capanga grande, padrão de tiro que o **abrigo grande** bloqueia | Mover, pular, atirar com a **pistola**; **porrada** | Nenhuma (fase de ensino) | Poder fácil, humor do contador desajeitado | Baixa; 1ª tentativa deve vencer com folga | Controles; que o abrigo protege do chefe |
| 2 | **Armazém do porto** | Caixotes empilhados e guindaste; perigo: **caixotes que caem** (previsível); **chefe:** capataz que se protege atrás de caixas | **Espingarda** e **submetralhadora** (arsenal acumula, troca rápida) | **Munição por arma**: gastar tudo de uma pede trocar | Caos controlado ("arma certa") | Baixa a média | Cada arma tem papel e fraqueza; gerir munição |
| 3 | **Cassino** | Salão e varandas; perigo: **inimigos em altura** atirando de cima; **chefe:** gerente com metralhadora fixa que **destrói abrigos** | **Abrigo como decisão** (cobertura situacional, inimigo em varanda força a escolha) | Tiro vindo de **duas alturas** | Tensão curta e esperteza | Média | Usar o abrigo por escolha e sair dele no momento certo |
| 4 | **Trem noturno** | Vagões em movimento; perigo: **rolagem forçada** e túneis; **chefe:** vagão blindado | **Bomba** contra blindado e grupo | **Câmera avança sozinha**: não dá para ficar parado (anti "anda e para") | Pressa e caos | Média a alta | Bomba como ferramenta; abrigo que passa e some |
| 5 | **Matadouro** | Linha de abate industrial; perigo: **máquinas e vapor em ciclo previsível**; **chefe:** açougueiro com porrada de área | **Mistura**: todas as armas e a bomba, mais **perigo de cenário cíclico** | **Cobertura bilateral**: inimigos também usam abrigos (se o P2 validar) | Domínio sob pressão | Alta | Combinar arma, abrigo e tempo do cenário |
| 6 | **Mansão do chefão** | Salões e jardim; **confronto final** com chefe em **etapas**, cada uma pedindo arma ou abrigo diferente; **tempero** opcional (folclore ou ficção científica) só aqui ou no chefe | Chefe em etapas que **prova** tudo | Sem retomada dentro do confronto [C, a calibrar] | Poder e catarse | Mais alta (pico) | Nada novo: prova o que foi aprendido |

## Detalhe da fase 1 (Rua do cortiço) [C]
Alinhado ao esqueleto em [`src/`](../src/README.md) (`scripts/main.gd`; posições em x, em pixels, de uma fase de 4200 de largura). **Tudo é hipótese** até o P2; "a medir" = anotar no jogo frio.

> **Tensão a decidir:** a linha 1 da matriz diz que a fase 1 **ensina só a pistola**. O **protótipo**, porém, precisa testar **3 armas e 3 tipos de inimigo** (ADR 0004, marco 1). Proposta: no P2 a fase 1 é um **banco de testes** (as 3 armas desde o início, trocando com A e S); no **jogo completo** a fase 1 é a de ensino e usa só a pistola e os dois primeiros trechos de inimigo. Os trechos 4 e 5 abaixo migram para a fase 2 (armas) e a fase 3 (abrigo).

| Trecho | x (aprox.) | O que há | O que ensina | Emoção alvo | Funcionou se... (a medir) |
| --- | --- | --- | --- | --- | --- |
| 1. Abertura | 0 a 1000 | Só chão; **retomada** no início (x = 120) | Mover, pular, atirar; trocar de arma | Poder fácil; piada do contador desajeitado (texto de cenário, a escrever) | Atira na 1ª tentativa sem ler nada; ≤ poucos segundos até a 1ª ação correta |
| 2. Pressão | 1000 a 1400 | Inimigo **pressão** (x = 1100): atira de longe, **telegrafa** em vermelho | Ler o aviso e reagir (andar, pular ou atirar primeiro) | Tensão curta | Morte aqui, se houver, se explica em uma frase ("levou o tiro que estava avisado") |
| 3. Corpo a corpo | 1400 a 1700 | Inimigo **avança** (x = 1500): corre até o jogador e bate | **Porrada** como resposta barata, sem gastar munição; recuar atirando | Pressa e caos | A porrada é usada por escolha pelo menos uma vez |
| 4. Abrigo e blindado | 1700 a 2400 | **Abrigo pequeno** (x = 1700) e inimigo **blindado** (x = 2200), que atira de longe e aguenta mais dano | **Abrigo como escolha** (cobertura situacional) e **arma certa**: a espingarda fura a blindagem, a pistola quase não | Esperteza | Usa o abrigo **por escolha** e troca de arma sem quebrar o ritmo |
| 5. Combina | 2400 a 3000 | Outro inimigo **pressão** (x = 2600) em campo aberto | **Combinar** o que viu: arma, porrada e abrigo, sem muleta | Domínio leve | Resolve sem morrer ou aprende com a 1ª morte |
| 6. Respiro e chegada | 3000 a 3300 | Trecho vazio; **abrigo grande** (x = 3300, 220 × 180) | Respirar; ver o abrigo grande e entender que é para o chefe | Expectativa | Reconhece o abrigo grande sem explicação |
| 7. Chefe | 3300 a 4200 | **Chefe** (x = 3900): 3 tiros em leque, telegrafa; o abrigo grande o bloqueia | **Prova**: ler o padrão, usar o abrigo, sair para atirar (exposto) e voltar | Poder e catarse | Vence usando o abrigo **por escolha** e quer repetir |

**Padrão do chefe (hipótese):** telegrafa 0,8 s, depois 3 tiros com 12° de abertura, e espera 2,5 s. O jogador em **cobertura** não toma dano de tiro; atirar de dentro o **expõe** por um instante (design bible §3). Chefe fica parado na versão do protótipo; mover o chefe é decisão do P2 (impede o "anda e para").

**Falhas esperadas e como ficam legíveis** (design bible §1): tiro avisado (pressão, blindado); porrada do que avança; tiro do chefe fora do abrigo. Todas têm o **telegrafo em vermelho** antes do golpe.

**Já coberto pelo esqueleto (2026-12-08):**
- **Retomadas** em x = 1600 (depois do trecho 3) e x = 3000 (antes do chefe), além do início; passar de uma marca atualiza o ponto, e a morte volta à mais recente.
- **Chefe em 3 etapas** (por vida restante, em `data/inimigos.json`): acima de 66%, 3 tiros em leque; de 66% a 33%, 5 tiros, mais rápido; abaixo de 33%, 5 tiros e **persegue** o jogador devagar. Há uma pausa ao trocar de etapa e uma barra de vida.
- **Abrigo grande destrutível** (hipótese: quebra com 12 impactos), para forçar movimento (design bible §3).
- **Registro para o P2**: tempo da fase, mortes (onde, por qual dano, se estava exposto, com qual arma) e uso da cobertura, gravados em `user://registro_p2.jsonl` (uma linha por partida).

**Ainda não coberto:**
- Nenhum texto de humor (a piada do contador) existe ainda; entra na fatia vertical (P4), não na caixa cinza.
- Duração: o ADR 0004 pede **~5 a 10 min por fase** no jogo completo; no banco de testes o esperado é bem menos. **A medir** com o registro acima, não prometer.

## Curva de dificuldade (hipótese) [C]
Introduz (1) → pratica (2) → combina com decisão (3) → prova sob pressão (4 e 5) → fecha (6). Cada fase tem dentro de si um **respiro** deliberado (trecho curto e leve antes do chefe), e a fase 4 alivia a 3 ao tirar o abrigo como único recurso. Dificuldade medida pela **1ª tentativa do Marcelo** (jogo frio), não pelo robô.

## Checagens contra as regras
- **Consecutivas diferem em mecânica ou restrição?** 1→2 (arsenal e munição), 2→3 (abrigo e altura), 3→4 (bomba e câmera forçada), 4→5 (cenário cíclico e cobertura bilateral), 5→6 (chefe em etapas). **Sim**, nenhum par difere só em cenário.
- **Tempero** (militar caricato, ficção científica, folclore) fica para **chefes ou uma fase especial**, não em todas (pitch). Aqui só a fase 6, e opcional.
- **Cada fase tem 1 chefe** e duração-alvo de ~5 a 10 min (a medir no P2).
- **Co-op futuro:** nenhuma fase supõe um único jogador (câmera forçada da fase 4 inclusive).

## Régua de corte se o prazo apertar [ADR 0004, C]
6 → 5 → 4 fases, **nunca cortando a primeira, a última nem o ensino do abrigo** (fase 3). Ordem sugerida de corte: **fase 5** (a mais cara: perigo cíclico e cobertura bilateral), depois **fase 2** (fundir espingarda e submetralhadora na fase 1 ou 3). Cada corte vira emenda datada no ADR 0004.

## Pendências
- [ ] Confirmar o conjunto de ambientes e a ordem (o núcleo é máfia de época urbana).
- [ ] Depois do P2: ajustar a fase 3 conforme o abrigo for usado por escolha ou não, e reescrever o que ele derrubar.
- [ ] Nomear chefes e fases com nomes próprios (ADR 0003); checar no INPI/itch.io quando forem públicos.
- [ ] Decidir câmera travada × livre (afeta fases 3 e 4).
- [ ] Decidir o papel da fase 1: **banco de testes (3 armas, P2)** × **fase de ensino (só pistola)** no jogo completo; mover os trechos 4 e 5 para as fases 2 e 3.
- [ ] Calibrar as etapas do chefe e a vida do abrigo grande no P2 (hoje são hipóteses).
- [ ] Prazo do jogo completo (ADR 0004).
