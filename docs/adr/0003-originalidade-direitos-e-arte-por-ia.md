# ADR 0003: Originalidade, direitos e arte por IA

- **Status:** Proposta, **com a direção de arte decidida pelo Marcelo em 2026-12-07: híbrida** (arte autoral e procedural, IA generativa só como apoio), sem nova assinatura; caminho 1 (arte procedural com o Claude) em teste
- **Data:** 2026-12-07
- **Aviso:** isto é **registro de decisão de projeto, não parecer jurídico**. Onde a lei ou a política de loja for decisiva, conferir a fonte atual ou consultar um profissional.

## Contexto
- O pitch decidiu **arte por IA generativa + edição**, tema e tom próprios (máfia de época > guerra caricata > ficção científica > folclore; sombrio com comédia) e **destinos** itch.io, depois Steam, Android e console (ADR 0001).
- O método (P1) exige mapa de originalidade antes de qualquer arte. A lição do police-chases (ADR 0007 de lá): herdar nomes, personagens e cenários de um jogo de terceiros bloqueou a publicação e custou renomear ~12 arquivos.
- A lição dos fan games ([`../01-referencias/fan-games.md`](../01-referencias/fan-games.md)): quatro de dez estão indisponíveis; o porte do Mega Drive teve **arquivos suspensos por reclamação de direitos** ✅; o Aqua Ippan usa **sons do Metal Slug** na demo e o autor admite que é provisório ✅.

## Fatos verificados (resumo; fontes na seção seguinte)
1. **itch.io** tem campo de **declaração de IA generativa** (gráficos, som, texto/diálogo, código); sem declaração, a página corre risco de **sair da indexação** de busca ⚠️ (fontes de imprensa de nov/2024; **não consegui abrir o guia oficial**, o `curl` deu 429).
2. **Steam** exige declarar conteúdo de IA que o **jogador consome** (pré-gerado, feito no desenvolvimento e enviado no jogo; ou gerado ao vivo, com descrição de salvaguardas); ferramentas internas de eficiência não precisam ser declaradas ⚠️ (imprensa; a página oficial só carrega com JavaScript).
3. **Google Play** tem política de "conteúdo gerado por IA" ✅ (página oficial aberta): vale para apps que **geram conteúdo com IA a partir de prompts de usuários** (ex.: chatbot, imagem ou vídeo gerado por prompt) e exige denúncia dentro do app; **não está claro** se se aplica a arte pré-gerada que só vem empacotada. Tratar como 🔎.
4. **Direito autoral e IA:** o **Escritório de Direitos Autorais dos EUA** (Parte 2 do relatório, 29/jan/2025) conclui que **saídas totalmente geradas por IA, a partir de prompts, não têm autoria humana e não são protegidas**; **uso de IA como ferramenta, e seleção e arranjo criativos feitos por humanos, podem ser protegidos**; **escolher uma saída entre várias não é ato criativo** ✅ (resumo oficial e comentários de escritórios; relatório completo não aberto). No **Brasil**, a Lei 9.610/1998 é estruturada em torno do **autor pessoa natural**; obras só de IA tendem a não se enquadrar, e a criação **assistida** exige "intervenção criativa humana", mas a lei não trata do tema com segurança ⚠️ (artigos acadêmicos, não norma do INPI).

## Fontes consultadas
| Fonte | Estado |
| --- | --- |
| [Google Play: AI-Generated Content](https://support.google.com/googleplay/android-developer/answer/13985936) | ✅ aberta |
| [Copyright Office: AI report (Parte 2, 29/jan/2025)](https://www.copyright.gov/ai/) | ✅ página aberta; resumo oficial e comentários de terceiros lidos por trecho; **relatório em PDF não aberto** |
| itch.io, política de IA ([PC Gamer](https://pcgamer.com/software/platforms/indie-distribution-platform-itch-io-now-requires-asset-creators-to-disclose-the-use-of-generative-ai-in-their-work), [GamingOnLinux](https://gamingonlinux.com/2024/11/itchio-store-now-requires-ai-generated-content-disclosures-for-assets/page=1)) | ⚠️ só trechos; guia oficial `itch.io/docs/creators/quality-guidelines` deu 429 |
| Steam, política de IA ([PC Gamer](https://www.pcgamer.com/software/ai/steam-updates-ai-disclosure-form-to-specify-that-its-focused-on-ai-generated-content-that-is-consumed-by-players-not-efficiency-tools-used-behind-the-scenes/), [GameSpot](https://www.gamespot.com/articles/game-developers-will-need-to-disclose-ai-use-on-steam/1100-6520235/)) | ⚠️ só trechos; a página oficial no Steam News carrega com JavaScript |
| Direito brasileiro: artigos acadêmicos e um texto hospedado no site do INPI (acadêmico, não norma) | ⚠️ só trechos |

## Decisão (regras do projeto)

### A. Originalidade (P1 do método)
1. **Nada herdado de terceiros:** nomes, personagens, tramas, falas, **sons**, sprites, mapas, interface e **estrutura de roteiro** do Metal Slug, do Guns, Gore & Cannoli, do Aqua Ippan ou de qualquer referência **não entram**. Referência serve para aprender mecânica e leitura, não para copiar expressão.
2. **Mecânica de gênero é livre** (correr, pular, atirar, veículo, cobertura): é ideia de gênero. O que protege o nosso jogo é a **combinação** (ADR 0002) e a **expressão própria** (tema, arte, nomes, texto, som). Esta é avaliação de design, não parecer jurídico.
3. **Mapa de originalidade** (`docs/01-referencias/mapa-de-originalidade.md`, a criar antes da Etapa 3): para cada referência, "aprendo X / não repito Y", e uma lista de **termos proibidos** (nomes de personagens e lugares de terceiros).
4. **Texto público:** a inspiração pode ficar na seção de créditos; **nunca** na descrição curta, no título ou como argumento de venda (regra do ADR 0007 do police-chases).
5. **Tema "máfia de época":** usar **cidade, famílias e personagens fictícios**; evitar pessoas reais, empresas reais e marcas reais nos textos e no cenário. Referências culturais genéricas (Lei Seca, anos 20) são livres.

### B0. Direção de arte (decisão do Marcelo, 2026-12-07)
Substitui "arte por IA generativa + edição" do pitch por **arte híbrida**: ativos **autorais e procedurais** (scripts escritos com o Claude, mais edição e direção do Marcelo) e **IA de imagem apenas como apoio** (conceito, paleta, variações), sem assinatura nova e sem geração local (a máquina não tem GPU dedicada). Primeiro teste: [`../pedidos/arte-spike-01.md`](../pedidos/arte-spike-01.md) (`tools/art/gen_spike.py`, saídas em `assets/spike/`).

### B. Arte por IA: regras de produção (valem também para a arte feita com o Claude)
1. **Ferramenta:** `[DECIDIR pelo Marcelo]`. Antes de começar, **ler e arquivar os termos de uso** da ferramenta (uso comercial, propriedade da saída, treinamento) em `docs/pedidos/termos-<ferramenta>-<data>.md`. Sem termos que permitam uso comercial, **não usar**.
2. **Sem referências de terceiros nos prompts ou como imagem de entrada:** nada de sprites do Metal Slug (ou de qualquer jogo) como *img2img*, nem nomes de personagens, jogos ou marcas, nem **nomes de artistas vivos**. Descrever estilo por **atributos** (paleta, traço, época), não por nome.
3. **Sem pessoas reais** (rosto, nome ou semelhança identificável), nem marcas reais.
4. **Pipeline com intervenção humana obrigatória:** gerar, **selecionar, editar e compor** (recortar, redesenhar, reanimar, ajustar paleta, montar o spritesheet). Guardar o **antes e o depois**. Isso apoia a reivindicação de autoria humana (a IA como **ferramenta**, não como autora) ✅ conforme o resumo do Copyright Office, e aproxima do critério brasileiro de "intervenção criativa humana" ⚠️.
5. **Registro de cada ativo (log de geração):** data, ferramenta e **versão do modelo**, prompt, parâmetros, arquivo original, arquivo final editado, quem editou. Pasta `docs/pedidos/` ou `assets/_origem/` (a definir). Sem registro, o ativo **não entra**.
6. **Consistência:** definir um **guia de estilo** (paleta, proporções, número de quadros) **antes** de gerar em lote; Etapa 3 do método (`03-style-guide.md`).
7. **Código, regras, balanceamento, roteiro e design são humanos** (e podem usar assistência de IA para programação, declarada se a plataforma pedir). A parte mais protegível do jogo é a **combinação criativa** (design e texto), não a arte bruta.

### C. Áudio e texto
- **Áudio:** **próprio, licenciado ou domínio público**; **nunca sons do Metal Slug** (lição do Aqua Ippan). Se for gerado por IA, aplicam-se as regras B e a declaração de som.
- **Texto e diálogo:** próprio; se houver IA, registrar e declarar.

### D. Declaração nas lojas
| Loja | O que declarar | Estado |
| --- | --- | --- |
| **itch.io** | Campo de IA generativa: marcar **gráficos** (e som, texto ou código, se aplicável) | ⚠️ conferir o guia atual antes de publicar |
| **Steam** | Formulário de IA: conteúdo **pré-gerado** que o jogador vê (arte, som); "gerado ao vivo" **não** se aplica (não há IA no jogo rodando) | ⚠️ conferir o texto atual no Steamworks |
| **Google Play** | Política de conteúdo gerado por IA parece mirar apps com **geração por prompt do usuário**; não parece cobrir arte pré-gerada, mas **verificar** | 🔎 |
| **Console** | Regras da fabricante, caso a caso | 🔎 |

### E. Nome do jogo e marca
- Nome provisório: "bala-pancada-e-fogo". **Antes de adotar:** busca no **INPI** (marcas) e em itch.io/Steam por nome igual ou parecido, em português e inglês 🔎. "Tiro, porrada e bomba" é expressão popular; **não confirmei** se é marca registrada de alguém.
- Registro de marca é decisão futura; só se o jogo for para loja paga.

### F. Licença do nosso código e dos nossos ativos
- Escolher a licença do **código** antes de abrir o repositório (decisão do Marcelo; no police-chases não havia `LICENSE`).
- Ativos de IA: a **licença que a ferramenta concede** manda; documentar no `THIRD-PARTY-NOTICES`.
- **Se o repositório for público:** o histórico git mantém tudo o que já foi comitado; nada de terceiros entra no histórico.

## Riscos que fica aceitando (e a mitigação)
| Risco | Mitigação |
| --- | --- |
| Arte 100% gerada **pode não ser protegida** (EUA ✅) e sua tutela no Brasil é incerta ⚠️ | Pipeline com edição humana e registro; tratar a arte como menos exclusiva; o ativo mais protegível é o design |
| Modelo gera algo **parecido com obra de terceiros** | Prompts sem nomes de artistas ou obras; checar semelhança antes de usar; descartar o que lembrar algo conhecido |
| Plataforma muda a política de IA | Registro de geração permite recompor a declaração; reler a política **antes de cada publicação** |
| Termos da ferramenta mudam depois | Arquivar os termos na data de uso |
| **Takedown** por reclamação de direitos | Regras A; nada de terceiros; registro de origem |

## Alternativas descartadas
- **Usar o Metal Slug como base visual "com a arte trocada":** é o caminho dos fan games que foram suspensos.
- **Arte de IA sem registro e sem edição:** mais rápido, mas sem prova de origem e com pior posição de autoria.
- **Só assets licenciados:** mais seguro, mas a decisão do pitch foi IA; reavaliar se os termos da ferramenta forem ruins.
- **Esconder o uso de IA:** quebra a política de loja (itch.io tira da indexação ⚠️; Steam exige declaração ⚠️).

## Custo
Disciplina de registro por ativo e passada de edição humana em cada imagem. Isso reduz a velocidade que a IA daria, mas é o que dá prova de origem e posição de autoria.

## Critério de reversão
Reabrir se: (a) os termos da ferramenta de IA não permitirem uso comercial; (b) uma loja-alvo proibir ou restringir o tipo de conteúdo; (c) um parecer jurídico indicar que a posição de autoria é inadequada para o plano comercial; (d) o log de geração se mostrar inviável para o volume de arte.

## Pendências
- [ ] **Restrição do Marcelo (2026-12-07): sem nova assinatura além do Claude**, e a máquina **não tem GPU dedicada**, então geração local é inviável. Escolher o caminho de arte (procedural com o Claude, pixel à mão, CC0, ou IA em plano grátis só como apoio) e arquivar os termos do que for usado. Comparação de termos (2026-12-07): [`../termos-ferramentas-ia.md`](../termos-ferramentas-ia.md).
- [ ] Abrir o **guia oficial do itch.io** (`quality-guidelines#ai-disclosure`) pelo navegador (429 no `curl`) e a **página do Steamworks** sobre IA, e anotar o texto exato.
- [ ] Verificar se a política de IA do **Google Play** cobre arte pré-gerada.
- [ ] Criar `mapa-de-originalidade.md` e a lista de termos proibidos.
- [ ] Buscar o nome no **INPI** e em itch.io/Steam.
- [ ] Ler o **relatório completo** da Parte 2 do Copyright Office, e uma fonte primária brasileira (Lei 9.610 e manifestações do INPI ou do Judiciário) sobre obras assistidas por IA.
- [ ] Decidir a licença do código.
