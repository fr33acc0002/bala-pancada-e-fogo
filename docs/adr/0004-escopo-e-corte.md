# ADR 0004: Escopo e corte

- **Status:** Aceita (decisões do Marcelo em 2026-12-08: idioma, chefe na semana 1, 6 fases); a régua de corte e os critérios são **propostas do Claude [C]**, a validar no P2
- **Data:** 2026-12-08

## Contexto
O pitch fechou o P0 (ver [`00-pitch.md`](../00-pitch.md)); falta dizer **quanto** se faz e **o que se corta primeiro**. Restrições herdadas: protótipo de **~1 semana** em caixa cinza, **sem nova assinatura**, **sem playtest com terceiros**, arte híbrida e procedural (ADR 0003), Godot 4 + web primeiro (ADR 0001), eixo arsenal + cenário como proteção situacional (ADR 0002). Lição dos fan games ([`fan-games.md`](../01-referencias/fan-games.md)): quem prometeu o jogo inteiro sem régua de escopo ficou anos ou foi retirado; a demo precisa **valer sozinha**.

## Decisões do Marcelo (2026-12-08)
| Tema | Decisão |
| --- | --- |
| Idioma da v1 | **PT-BR** (só). Inglês fica fora da v1 |
| Chefe | **Entra na semana 1** (no protótipo) |
| Jogo completo | **6 fases** |

## Decisão: escopo por marco

### Marco 1: protótipo da semana 1 (P2), caixa cinza
- Mover, pular, atirar; **3 armas** de papéis diferentes (arma certa na hora certa).
- **3 tipos de inimigo**.
- **1 fase** curta com **1 chefe** (retângulo grande com padrão de tiro) e **1 abrigo grande** (casa ou veículo) que bloqueia os tiros do chefe.
- Sem arte, som, menu nem co-op. Texto em PT-BR só onde for necessário (placeholders).
- Pronto = jogado "frio" no dia seguinte; **usa o abrigo por escolha**, ritmo continua rápido, dá vontade de repetir (critério de sucesso do Marcelo).

### Marco 2: fatia vertical (P4)
**1 fase** com qualidade final (arte autoral, som, HUD, menu mínimo), 1 chefe, fps medido, custo registrado. É a **versão publicável como demo** no itch.io (R1 a R8 do §12 do método) se o projeto parar aqui.

### Marco 3: jogo completo = **6 fases** [M]
Proposta de composição [C], a ajustar no design bible (P5):
- Cada fase tem **assinatura própria** (ambiente, perigo e chefe), regra herdada do police-chases (`fase-assinatura.md`): nenhum par de fases difere só em cenário.
- Núcleo urbano de máfia de época; **tempero** (militar caricato, sci-fi, folclore) entra **em chefes ou numa fase especial**, não em todas.
- Inspiração a **estudar, não copiar**: o Gekido mostra variação por ambiente, chefe + fuga cronometrada e perigo ambiental de ritmo previsível ([`gekido.md`](../01-referencias/fichas/gekido.md), ⚠️ lista de fases não confirmada).
- Curva sugerida [C]: 1 a 2 ensinam o arsenal, 3 a 4 introduzem o abrigo como decisão, 5 mistura, 6 é o confronto final.
- Duração-alvo por fase [C]: ~5 a 10 min (a medir no P2).

## Fora da v1 (e por quê)
| Item | Motivo | Quando reavaliar |
| --- | --- | --- |
| Co-op | A arquitetura não o impede (estado e entrada por jogador, ADR 0001), mas implementar custa câmera, HUD e balanceamento | Depois do P7 |
| APK, Steam, console | Destinos do ADR 0001; web e desktop primeiro | Depois da publicação no itch.io |
| Inglês e outros idiomas | PT-BR é decisão do Marcelo; tradução é o item mais caro (F7 do §12) | Se a demo tiver tração |
| Rotas por personagem (como no Gekido) | Multiplica conteúdo | Só se sobrar escopo no P6 |
| Mais de 6 fases, modos extras | Régua do Aqua Ippan/Heavy Metal Slug: núcleo + 1 fase primeiro | Depois do P7 |

## Régua de corte (ordem em que se corta se estourar o tempo) [C]
**Semana 1:**
1. Chefe vira **inimigo grande** com 1 padrão de tiro (mantém o teste do abrigo).
2. Cai a **3ª arma** (ficam 2, com papéis opostos).
3. Cai o **3º tipo de inimigo**.
4. O abrigo vira **automático** (agachar atrás de objeto), o fallback do ADR 0002.

**Jogo completo (se o prazo apertar):** 6 → 5 → 4 fases, **nunca cortando a primeira nem a última** nem o ensino do abrigo. Cada corte é registrado como emenda a este ADR.

## O que sobra se parar na demo
Uma fase jogável publicada no itch.io em PT-BR, com a página de demonstração, o registro do que foi aprendido (postmortem de 1 página) e o repositório com ADRs e ferramentas. Isso já é entrega: não conta como fracasso.

## Prazo e orçamento
- **Prazo do jogo completo:** `[DECIDIR]` (6 fases sem prazo é o risco que os fan games mostram). Sugestão [C]: definir após o P2, com a duração real do protótipo como base.
- **Orçamento:** **sem assinatura nova** (decisão do Marcelo); custo de ferramentas = 0 além do Claude. Itch.io é gratuito para publicar.

## Alternativas descartadas
- **Jogo completo antes de qualquer demo:** descartada (risco de abandono; ver fan games).
- **Fase 1 com 3 chefes:** descartada (o protótipo é para testar o núcleo, não o conteúdo).
- **Inglês junto na v1:** descartada pelo custo e porque o Marcelo definiu PT-BR.

## Custo
Semana 1 inteira reservada ao núcleo; arte e som só depois do P2 (a arte do spike em `assets/spike/` é teste, não entra no protótipo cinza).

## Critério de reversão / revisão
- **No P2:** se o jogador **não usa o abrigo por escolha**, cortar o abrigo como decisão (vira automático) ou rever o eixo (ADR 0002). Se o protótipo estourou **2x** a semana, **encolher o jogo completo** (6 → 4 fases) antes de seguir.
- **No P4:** se a fatia vertical custar **mais de 3x** a estimativa, rever o número de fases e a régua de arte.
- Qualquer mudança de escopo vira **emenda datada** neste ADR.

## Pendências
- [ ] Prazo do jogo completo (após o P2).
- [ ] Confirmar a composição das 6 fases no design bible (P5).
- [ ] Confirmar a régua de corte [C].
- [ ] Decidir como a câmera libera o avanço (travar por encontro × rolagem livre), tema levantado pela crítica ao Gekido; testar no P2.
