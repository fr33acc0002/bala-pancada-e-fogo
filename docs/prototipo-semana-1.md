# Protótipo da semana 1 (P2): roteiro em caixa cinza

**Status:** **rascunho [C]** de 2026-12-08, a confirmar pelo Marcelo · **Portão:** P2 ([`metodo.md`](metodo.md), etapa 2) · **Escopo:** [ADR 0004](adr/0004-escopo-e-corte.md), marco 1 · **Regras de jogo:** [`04-design-bible.md`](04-design-bible.md) · **Termos:** [`02-glossario.md`](02-glossario.md) · **Depende de:** spike 01 ([`spike-01-godot.md`](spike-01-godot.md)), ainda não executado.

**Pergunta que o protótipo responde:** com arsenal e abrigo em caixa cinza, o jogador **usa o abrigo por escolha**, o ritmo **continua rápido** e dá **vontade de repetir**? (critério de sucesso do Marcelo, ADR 0002 e pitch).

## Escopo (fixo, do ADR 0004)
- Mover, pular, atirar; **porrada**.
- **3 armas** de papéis opostos (design bible §2: pistola, espingarda, submetralhadora).
- **3 tipos de inimigo**.
- **1 fase** curta com **1 chefe** (retângulo grande com padrão de tiro) e **1 abrigo grande** (a "casa" ou o "veículo") que bloqueia os tiros do chefe.
- **Fora:** arte, som, menu, co-op, mais de 1 fase, pontuação. A **bomba** entrou em 2026-12-08 por ter sobrado tempo (design bible §2); é o primeiro item a cortar se atrapalhar o teste do abrigo.

## Regras técnicas (ADR 0001) [C]
- Projeto Godot **novo**, não o do spike; do spike só se aproveita o **que se aprendeu**. Local do projeto: **`src/`** no repositório (esqueleto em [`src/README.md`](../src/README.md)); o do spike fica fora e é descartado.
- Renderizador **Compatibility**; exportação web **single-thread**; áudio fora do protótipo.
- **Estado e entrada por jogador** desde o dia 1, mesmo com um só: cena `Player` por índice, ações `p0_*` (ou o mapa `device → jogador`, conforme o resultado do spike). Nada de variável global "o jogador".
- **Dados fora do código:** armas, inimigos e abrigos em recursos do Godot ou JSON, para calibrar números sem mexer em lógica.
- **Lógica separada da apresentação:** a decisão (dano, munição, "o abrigo bloqueia?") não depende do desenho do retângulo; assim a arte entra depois sem reescrever.
- Itens que o P2 precisa **medir** devem ser registrados em código ou em log desde o início (ver "O que registrar").

## Plano por dia
Sete blocos para ~1 semana; o tamanho de cada bloco é o esforço relativo, não horas. **Se um bloco estourar, aplicar a régua de corte (abaixo) em vez de empurrar o resto.**

| Dia | Entrega | Pronto quando |
| --- | --- | --- |
| 1 | Projeto novo, `Player` por índice, andar, pular, atirar com **pistola**, chão e câmera lateral | Anda, pula e atira sem travar; entrada passa pelo índice |
| 2 | **Munição e recarga** por arma; **3 armas** (dados em recurso); troca rápida | Cada arma é sentida diferente; trocar não quebra o ritmo |
| 3 | **Inimigos 1 a 3** com papéis diferentes e **telegrafia** do ataque (design bible §4); dano e vida do jogador; **porrada** | Cada inimigo pede uma resposta diferente; toda morte se explica em uma frase |
| 4 | **Abrigo** e **cobertura**: bloqueio de tiro, estado exposto, custo de sair; começa com a variante escolhida no spike | Dá para entender o abrigo sem explicação; explosão e porrada o atravessam |
| 5 | **Fase** curta (trechos, encontros, retomada) e **chefe** com 1 padrão de tiro; abrigo grande da fase | Dá para jogar do começo ao chefe e vencer ou perder |
| 6 | **Calibrar** (um parâmetro por vez, com registro); tentativas e fim de fase; export web de teste | O Marcelo joga a fase inteira; o ritmo está rápido |
| 7 | **Congelar**; escrever o que será testado no dia seguinte; exportar o build | Nada mais é mudado depois de congelar |

O dia 8 (fora da semana) é o **jogo frio** do P2.

## Régua de corte (ADR 0004) [C]
Se estourar o tempo, cortar **nesta ordem**:
1. O chefe vira **inimigo grande** com 1 padrão de tiro (mantém o teste do abrigo).
2. Cai a **3ª arma** (ficam 2, com papéis opostos).
3. Cai o **3º tipo de inimigo**.
4. O abrigo vira **automático** (agachar atrás do objeto), o fallback do ADR 0002.

Se o protótipo estourar **2x a semana**, **encolher o jogo completo** (6 → 4 fases) antes de seguir (ADR 0004).

## O que registrar durante a semana [C]
Para responder ao P2 sem depender da memória:
- **Tempo gasto por dia** e onde estourou (calibra o custo do resto).
- **Decisões abertas** que o protótipo fecha, com o resultado: cobertura por **botão × automática** (começar pela automática, comparar com o botão) e câmera **travada × livre** (livre, com trava só no chefe) — decisões de 2026-12-08 a validar aqui (design bible §3 e §5).
- **Por tentativa** (jogando): tempo até a 1ª ação correta, nº de tentativas até vencer (a **1ª tentativa separada**), onde morreu, se usou o abrigo e se foi **por escolha**, se quis "mais uma".
- **Calibração:** `hipótese → mudança → resultado → decisão`, um parâmetro por vez (método §7).

## Teste do portão P2 (dia 8) [C]
1. **Jogo frio:** no dia seguinte ao congelamento, o Marcelo joga **sem reler as regras**, com a tela gravada, anotando a 1ª tentativa à parte.
2. **Jogador novo:** o agente de IA joga **sem conhecer o jogo** e descreve o que entendeu em ~30 s (pitch: "a primeira fase se entende em ~30 s por quem não leu nada"). O agente é piso de viabilidade e de clareza, **não** de diversão (método §6).
3. **Perguntas do portão:**
   - O abrigo foi usado **por escolha** (não por obrigação)?
   - O ritmo continuou **rápido** (sem "anda e para")?
   - O Marcelo **jogou de novo por vontade própria**, no dia seguinte?
   - A fase se entende sem explicação?
4. **Viés a declarar:** o autor joga melhor que um novato; descontar ao julgar dificuldade (usar a 1ª tentativa e deixar folga).

## O que decide o resultado [ADR 0002 e 0004]
| Resultado | Consequência |
| --- | --- |
| Abrigo usado por escolha, ritmo rápido, quer repetir | **P2 passa**; seguir para o style guide (P3) |
| Abrigo evitado ou jogo vira "anda e para" | Testar abrigo **automático**; se persistir, **recuar o eixo** para arsenal + corpo a corpo (ADR 0002) |
| Protótipo estourou **2x** a semana | **Encolher** o jogo completo (6 → 4 fases) antes de seguir |
| Jogador novo não entende a fase | Corrigir legibilidade (telegrafia, abrigo) antes de seguir |

Qualquer mudança de escopo vira **emenda datada** no ADR 0004; o resultado vira um registro em `docs/playtests/` (AAAA-MM-DD-nome.md: quem, o que observei, o que mudo).

## Depois do P2
- Se passou: fechar a versão `v0.0.2` (rodar a skill `fechamento-versao` antes da tag) e começar o **style guide** com a arte (P3). Os números calibrados vão para o design bible; o glossário ganha o que o protótipo mostrou sem nome.
- Se falhou: registrar a evidência no ADR correspondente **antes** de decidir.
- O código do protótipo é **de caixa cinza**: decidir no fim se vira a base ou se é refeito com a arquitetura aprendida (diferente do spike, que é descartável por definição).

## Pendências
- [ ] Executar o spike 01 (define entrada por dispositivo e a variante da cobertura).
- [x] Local do projeto Godot: `src/` (esqueleto escrito em 2026-12-08).
- [x] Escolher e nomear as 3 armas e os 3 inimigos (design bible §2): aceitos em 2026-12-08.
- [ ] Reservar a semana e o dia do jogo frio (dia seguinte ao congelamento).
