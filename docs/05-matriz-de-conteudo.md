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
- [ ] Prazo do jogo completo (ADR 0004).
