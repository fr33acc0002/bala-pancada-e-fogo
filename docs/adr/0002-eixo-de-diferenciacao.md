# ADR 0002: Eixo de diferenciação: combate por arsenal e cobertura

- **Status:** Aceita como direção, a validar no protótipo (P2). Escolha e confirmação do Marcelo em 2026-12-07: **um verbo só**, arsenal como no Guns, Gore & Cannoli e cobertura como no Blackthorne
- **Data:** 2026-12-07

## Contexto
O pitch (`00-pitch.md`) mistura tema (máfia de época > guerra caricata > ficção científica > folclore) e tom (sombrio com comédia > exagero e humor > retrô VHS/arcade). Uma mistura não sustenta identidade sozinha. A lição dos fan games ([`fan-games.md`](../01-referencias/fan-games.md)) é que cada projeto muda **um eixo**: movimento e aliados (Aqua Ippan), verbo/arma (Metal Slug Counter, Project L), câmera (Contra Reforged), perspectiva (My First Fangame), universo (Guns, Gore & Cannoli). Sem um eixo declarado, o risco é virar "clone com a arte trocada" (anti-pilar do pitch).

Critério de escolha do Marcelo: **combina com o tom** (sombrio com comédia, máfia de época). Restrições herdadas: protótipo de 1 semana em caixa cinza, arte por IA, co-op futuro até 4 sem impedimento.

## Decisão (proposta)
O eixo é **como se combate**: um combate de **arsenal variado** jogado **com cobertura (cover)**. Em uma frase: *o jogador não só corre e atira; escolhe a arma certa e usa o cenário como abrigo.*

- **Arsenal:** várias armas de época (pistola, espingarda, submetralhadora, explosivos), com **munição limitada por arma e arsenal que acumula** (não troca ao pegar), no espírito do Guns, Gore & Cannoli ✅ (ver [`guns-gore-cannoli.md`](../01-referencias/fichas/guns-gore-cannoli.md)).
- **Cobertura:** o jogador pode se abrigar em elementos do cenário (caixas, balcões, carros, muros) para evitar tiros e recarregar; sair da cobertura tem custo e risco.
- **Leitura de "um só eixo":** o Marcelo respondeu "arsenal e cover" a uma pergunta que pedia **um** eixo. Trato os dois como **um único verbo de combate** (arsenal é a variedade; cobertura é a tática). Se a intenção era dois eixos separados, **reabrir este ADR**: o risco de escopo dobra.

## Por que combina com o tom
Máfia de época e tiroteio em cobertura são uma combinação conhecida do cinema de gângster (tiroteios atrás de móveis e carros); o humor entra pelas armas e pelas reações dos inimigos. Esta é uma leitura minha de design, **não verificada em fonte**.

## Atualização 2026-12-07 (fechamento do pitch)
O Marcelo **não incluiu a cobertura entre os 3 pilares** (arma certa, ritmo rápido, humor sombrio) e citou como exemplo o **Metal Slug X, em que casas e veículos protegem dos tiros do disco voador** na missão final (lembrança **não verificada**). Leitura do Claude, a confirmar: a cobertura é **situacional**, feita pelo **cenário em encontros desenhados (chefes)**, sem modo obrigatório, e **subordinada ao ritmo**. O eixo continua sendo arsenal + cenário como proteção. Ver [`00-pitch.md`](../00-pitch.md).

## Riscos (a validar no protótipo)
1. **Ritmo:** cobertura puxa para "anda e para", e um crítico já usou isso contra o Guns, Gore & Cannoli ("mais stop-and-go do que Contra e Metal Slug", PureXbox ⚠️, só trecho). O jogo se vende como "tiro, porrada e bomba" (ação rápida). **Teste de P2:** o loop de 10 s continua rápido com cobertura? Se não, a cobertura vira opcional ou automática (ex.: agachar atrás de objeto) em vez de estado separado.
2. **Precedentes (pesquisados em 2026-12-07):** o **Blackthorne (1994)** tem cobertura bilateral (jogador e inimigos encostam na parede para evitar tiros; atira às cegas para trás) ✅, e a crítica da época diz "um pouco lento"; **Rise & Shine (2017)** combina cobertura com plataforma e é criticado pelo ritmo ⚠️; **Neon Inferno** é o precedente de tema (crime organizado), mas não confirmei cobertura ⚠️. Não achei um run and gun 2D rápido com cobertura + arsenal rico: é **nicho ou lacuna de busca**.
3. **Escopo:** arsenal (≥ 5 armas) mais cobertura mais IA de inimigos que reage à cobertura é muito para 1 semana. O protótipo corta (ver abaixo).
4. **Arte por IA:** animação de cobertura (entrar, sair, recarregar) exige quadros consistentes; no cinza isso não aparece, mas pesa na Etapa 4.
5. **Co-op até 4:** cobertura por jogador exige que o estado (em cobertura, arma atual, munição) seja **por índice de jogador**, e que a câmera acompanhe vários. Requisito a refletir no ADR 0001.

## O que entra no protótipo de 1 semana (caixa cinza)
- Mover, pular, atirar; **3 armas** com munição diferente; **1 abrigo grande** (retângulo) que bloqueia tiros; **3 tipos de inimigo**; **1 chefe** (retângulo grande com padrão de tiro que o abrigo bloqueia); 1 fase cinza.
- Sem arte de IA, sem som, sem co-op, sem menu.
- **Portão P2:** jogado "frio" no dia seguinte; a cobertura é usada **por escolha** (não por obrigação) e o jogador quer repetir.

## Alternativas descartadas (por ora)
- **Verbo/arma sozinho:** barato, mas sem cobertura se parece com o Guns, Gore & Cannoli.
- **Movimento (dash, parede):** é o eixo do Aqua Ippan; mais caro de calibrar o feel.
- **Aliados/bando:** combina com máfia e prepara co-op, mas exige IA de companheiros.
- **Câmera/perspectiva:** mais caro com arte por IA.

## Custo
Médio: cobertura exige regras de colisão e de linha de tiro entre inimigos e jogador. Arsenal exige balanceamento. O protótipo de 1 semana existe para medir isso antes de investir em arte.

## Critério de reversão
Se no P2 a cobertura **quebrar o ritmo** (o jogador a evita ou o jogo vira "anda e para") ou o protótipo não ficar pronto em ~1 semana, **recuar para verbo/arma sozinho** (arsenal e corpo a corpo) e reavaliar cobertura como opcional.

## Pendências
- [x] Pesquisar precedentes de cobertura em 2D de rolagem lateral (feito, ver ficha; ainda ⚠️ em parte).
- [x] Confirmar "um eixo ou dois": **um** (2026-12-07).
- [ ] Jogar Blackthorne 15 min e anotar como a cobertura funciona (fonte primária).
- [ ] Decidir se a cobertura é **estado próprio** (botão) ou **automática** ao agachar atrás de objeto, para proteger o ritmo.
- [ ] Escolher a lista de armas do protótipo (3) e o que cada uma ensina.
