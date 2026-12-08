# 04-design-bible: bala-pancada-e-fogo (nome provisório)

**Status:** **rascunho [C]** de 2026-12-08, a confirmar pelo Marcelo · **Método:** etapa 5 ([`metodo.md`](metodo.md)); o método exige este documento **antes** do nível 2 · **Termos:** só os de [`02-glossario.md`](02-glossario.md) · **Legenda:** **[M]** decisão do Marcelo · **[C]** proposta do Claude. **Nenhum número aqui foi jogado**: tudo que é valor é hipótese a calibrar no P2, com os tempos e tentativas do Marcelo (1ª tentativa em destaque).

## 1. Regras que valem para todas as fases

### Objetivo e fim da fase
- A fase termina **derrotando o chefe** [M]. Não há tempo limite global [C]; o ritmo vem dos encontros, não de um relógio.
- Cada fase tem 1 chefe e ~5 a 10 min de duração-alvo [C, ADR 0004], a medir no P2.

### Falha: como se perde [C]
- **Vida** zerada = perde uma **tentativa** e volta à **retomada** mais recente.
- **Tentativas** zeradas = fim de jogo da fase, com opção imediata de recomeçar (retentativa voluntária é o sinal de sucesso do projeto).
- **Falha dura:** só a morte. Nada de falha por tempo, por civil atingido ou por perder item. Penalidades leves (perder a arma equipada ao morrer) só entram se o P2 mostrar que falta tensão.
- **Falha legível (regra do método §7):** toda morte deve ser explicável em uma frase pela tela ("levou tiro do chefe fora do abrigo"). Se o jogador não sabe por que perdeu, a regra está mal comunicada.

### Dano e vida [C]
- Fontes de **dano**: tiro de inimigo, porrada de inimigo, explosão, perigo de cenário.
- Em **cobertura**, o dano de tiro que o abrigo bloqueia é **zero**; explosão de área e porrada **atravessam** o abrigo (para que ele não resolva tudo). A calibrar no P2.
- Sem invencibilidade longa: breve após levar dano, só para evitar dano duplo no mesmo quadro.

### Pontuação [C]
- Pontuação existe só como **memória de fliperama** (emoção secundária) e para comparar rodadas; **nunca** decide vitória nem desbloqueio. Fica fora do HUD durante a ação (style guide).

## 2. Combate: arsenal e armas

Pilar 1: **arma certa na hora certa** [M]. Regra de ouro [C]: **toda arma tem papel e fraqueza**; arma sem fraqueza é cortada.

- **Arsenal acumula** (pegar arma nova não substitui a anterior) e a **munição é por arma e por jogador** [ADR 0002; ADR 0001]. Troca de arma deve ser **rápida** (não pode quebrar o ritmo).
- **Teste do papel:** se, na fase, existe um encontro em que a arma errada é claramente pior que a certa, a arma está funcionando. Se o jogador usa sempre a mesma, a arma está decorativa.
- **Armas do protótipo (3, papéis opostos) [C]:**

| Arma (nome provisório) | Papel | Fraqueza | Ensina |
| --- | --- | --- | --- |
| Pistola (*Calibre Pequeno*) | Precisão e munição sobrando, em alvos isolados | Fraca contra grupo e blindagem | Mirar e economizar |
| Espingarda (*Cano Duplo*) | Curta distância, derruba grupo perto | Inútil de longe; poucas cargas | Chegar perto com risco |
| Submetralhadora (*Rajada de Balancete*) | Cadência alta para pressionar | Gasta munição rápido; imprecisa | Gerir munição |

- **Nomes [M] 2026-12-08 (provisórios, aceitos):** armas *Calibre Pequeno*, *Cano Duplo*, *Rajada de Balancete*; inimigos *Capanga* (avança, porrada), *Atirador de Esquina* (tiro avisado, pressão), *Blindado de Cofre* (aguenta mais, atira de longe); chefe da fase 1 *Capanga-Mor*. Trocar um nome é só editar o JSON de dados.
- **Bomba:** consumível limitado, área de efeito; serve contra abrigo inimigo e grupo parado [C]. **Entrou no protótipo** (2026-12-08, sobrou tempo): 3 por jogador, raio e dano em `data/bomba.json`, fere o próprio jogador no raio; 👤 jogada pelo Marcelo em 2026-12-08: "ficou boa" (sensação aprovada; números seguem a calibrar no P2). Se atrapalhar a leitura do teste do abrigo, cortar (régua do ADR 0004).
- **Porrada:** ataque curto, sem munição, para quando o jogador fica sem tiro; **não** é arma principal (o jogo é run and gun) [C].

## 3. Abrigo e cobertura

Cobertura **não é pilar**, é **situacional e subordinada ao ritmo** [pitch; ADR 0002].

- O **abrigo** é objeto do cenário que bloqueia tiros; o jogador entra em **cobertura** ao ficar atrás dele. **Sem botão de "modo cobertura" obrigatório**; a variante com botão ou agachar é decisão do P2.
- **Regra de ritmo:** nenhum encontro **exige** passar tempo em cobertura; o abrigo é uma **escolha mais segura**, nunca a única forma de vencer [C].
- **Sair da cobertura tem custo** (ficar **exposto**), e atirar de dentro dela expõe por um instante [ADR 0002]; o custo exato é calibrado no P2.
- **Abrigos podem ser destruídos** pelo chefe ou por explosão, o que força o jogador a se mover (impede o "anda e para") [C].
- **Decisão [M] 2026-12-08: no P2 começar pela cobertura automática** (agachar ao ficar atrás do abrigo, com custo de ficar exposto ao atirar ou sair) e **comparar com a variante por botão** por um alternador de depuração. Se a automática já for usada por escolha, o botão não entra.
- **Fallback registrado (ADR 0004):** se o P2 mostrar que o jogador não usa o abrigo por escolha, ele vira **automático** (agachar atrás do objeto) ou o eixo é revisto.
- **Leitura visual:** o abrigo se distingue do cenário comum pelo contorno e topo claro (style guide).

## 4. Inimigos [C]
- **3 tipos no protótipo**, cada um exigindo uma resposta diferente (ex.: um que pressiona de longe, um que avança, um blindado que pede a arma certa). Os papéis finais saem do P2.
- Inimigo **telegrafa** o ataque antes de atirar (leitura justa); nada de dano sem aviso visual ou sonoro. No protótipo o telégrafo é: corpo piscando mais rápido, "!" e o ataque desenhado (linhas de mira ou zona do golpe), tudo em vermelho de ameaça [C, a validar jogando].
- Inimigo **só ataca dentro da tela** (com folga): ataque de fora da tela não tem aviso legível. 👤✅ Achado por **verificação humana** (o Marcelo jogando, 2026-12-08: "morri, mas não vi disparo"): o chefe atirava de fora da tela. Tiros de inimigo são maiores que os do jogador, para serem vistos a tempo.
- **Troca de paleta** gera variações baratas, mas inimigo de **papel** diferente muda de silhueta (style guide).
- **Cobertura bilateral** (inimigos também usam abrigos) é hipótese a testar, não regra.

## 5. Câmera e avanço
- **Rolagem lateral** em direção ao chefe [M]. **Decisão [M] 2026-12-08:** rolagem **livre** na fase 1, com **trava curta só na arena do chefe**. Trava por encontro fica para a fase 3; rolagem forçada, para a fase 4 (trem). Validar no P2 (ADR 0004).
- Para co-op futuro, a câmera acompanha **N jogadores** por índice; no protótipo é solo, mas nada pode supor um único jogador (ADR 0001).

## 6. Estrutura das 6 fases e dificuldade
- **Regra de variedade [C, ADR 0004]:** dois níveis consecutivos **nunca** diferem só em cenário; cada fase tem **assinatura própria** (ambiente, perigo e chefe) e ao menos uma **mecânica ou restrição nova**. Fase sem nada novo é cortada ou fundida.
- **Curva sugerida [C]:** fases 1 e 2 ensinam o arsenal; 3 e 4 introduzem o abrigo como decisão; 5 mistura; 6 é o confronto final. Dentro de cada fase: **introduz → pratica → combina → prova → respiro**; os respiros são deliberados.
- Tempero (militar caricato, ficção científica, folclore) entra **em chefes ou em uma fase especial**, não em todas [pitch; ADR 0004].
- **Dificuldade:** hipótese antes de número; o tipo de desafio varia (precisão, leitura, gestão de munição), em vez de só apertar o dano. Um parâmetro por vez, com registro `hipótese → mudança → resultado → decisão` (método §7).
- A **matriz de conteúdo** (fase × mecânica nova × restrição × assinatura × emoção × dificuldade) vai em `05-matriz-de-conteudo.md`, depois do P2.

## 7. Co-op futuro (restrições de projeto, não de v1) [ADR 0001]
Estado (vida, tentativas, arma, munição, cobertura), entrada, HUD e câmera **por índice de jogador**; nada de variável global de "o jogador". Co-op fica fora da v1 (ADR 0004).

## 8. Humor [M, pilar 3]
O humor sombrio é **constante**: aparece em inimigos, falas, letreiros e cenários, nunca só em cutscene. O contraste do **contador desajeitado com o poder que ganha** é a fonte principal [M]; o humor nunca esconde a legibilidade do combate (style guide).

## Pendências do design bible
- [ ] Confirmar a regra de falha (vida/tentativas, sem tempo limite) e o que o abrigo bloqueia ou não.
- [x] Cobertura (começar automática, comparar com botão) e câmera (livre, trava só no chefe): decididas em 2026-12-08, a validar no P2.
- [x] Nomes das 3 armas e dos 3 inimigos: aceitos em 2026-12-08 (provisórios).
- [ ] Calibrar todos os números no P2 (1ª tentativa do Marcelo em destaque; robô só como piso de viabilidade).
- [ ] Depois do P2: `05-matriz-de-conteudo.md` e a composição das 6 fases.
