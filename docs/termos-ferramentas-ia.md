# Termos de uso comercial: ferramentas de IA para a arte

**Para:** [ADR 0003](adr/0003-originalidade-direitos-e-arte-por-ia.md), regra B1 (arquivar e ler os termos antes de usar) · **Coleta:** 2026-12-07 · **Não é parecer jurídico.** Termos mudam: **reler na data de uso** e arquivar uma cópia (ADR 0003, B1).

**Legenda:** ✅ li o texto oficial da ferramenta em 2026-12-07 · ⚠️ só resumo de terceiros ou trecho de busca (a página oficial deu 403/404 no `curl`) · 🔎 não pesquisado.

## Resumo em uma tabela

| Ferramenta | Posso usar a saída em jogo comercial? | Quem é "dono" da saída | Condição ou restrição principal | Fonte |
| --- | --- | --- | --- | --- |
| **OpenAI (ChatGPT/DALL·E)** | Sim, "para qualquer fim" nos termos de uso | **Você**, "na medida permitida pela lei"; a OpenAI cede os direitos que tiver, "se houver" | Saída pode **não ser única** (outros usuários podem receber algo parecido); você responde pelo conteúdo; a OpenAI pode usar o conteúdo para melhorar o serviço (verificar opt-out) | [Terms of Use, vigência 01/jan/2026](https://openai.com/policies/terms-of-use/) ✅ |
| **Leonardo.ai** | **Sim, em todos os planos, inclusive grátis** | **Plano pago: você.** **Geração grátis: a Leonardo**, e você recebe licença **perpétua, mundial, sem royalties, não exclusiva** (inclui uso comercial) | **Privado ou público não muda a titularidade**; saídas podem não ser únicas | [Help Center: Commercial Use and Ownership](https://intercom.help/leonardo-ai/en/articles/8044018-commercial-usage) ✅ |
| **Stability AI (Stable Diffusion, modelos "Core")** | Sim, até **US$ 1 milhão/ano de receita** (organização ou indivíduo, qualquer origem) | Licença da Comunidade (não é "cessão", é licença de uso do modelo) | Acima de US$ 1 M é preciso licença Enterprise; não usar o modelo ou suas saídas para criar **novo modelo fundacional** concorrente; a licença é revogável se violada | [Stability AI License FAQ](https://stability.ai/license) ✅ |
| **FLUX.1 \[dev\] (Black Forest Labs)** | **Saídas: sim, "qualquer fim, inclusive comercial"**, mas **a licença do modelo é "não comercial"** (rodar o modelo para atividade com receita não é "uso não comercial") | "Não reivindicamos propriedade sobre as saídas" | Não treinar ou destilar modelo concorrente com as saídas; exige manter **filtros de conteúdo** contra material ilegal ou infrator. **A leitura entre "saída comercial" e "modelo não comercial" não é trivial: perguntar à BFL ou a um advogado** | [FLUX \[dev\] Non-Commercial License v2.0 (25/nov/2025)](https://bfl.ai/legal/non-commercial-license-terms) ✅ (texto aberto) |
| **Midjourney** | Sim, em **plano pago**; **teste gratuito é não comercial** (CC BY-NC) | Titularidade contratual (não é direito autoral) | Empresas com **mais de US$ 1 M/ano** de receita precisam do plano **Pro ou Mega**; modo "stealth" (privado) só em Pro e Mega; fontes divergem sobre o que a Midjourney retém | [Terms](https://docs.midjourney.com/docs/terms-of-service) ⚠️ (403), resumos de terceiros: [terms.law](https://terms.law/2026/01/15/midjourney-commercial-use-rights-complete-2026-guide/) |
| **Adobe Firefly** | Sim; o cliente é dono da saída | Cliente | **Indenização de IP só com direito (entitlement) contratado**, normalmente empresarial, sobre funções listadas; créditos mensais **não acumulam**; Adobe pode limitar ou suspender a função | [Product Description](https://helpx.adobe.com/legal/product-descriptions/adobe-firefly.html) ⚠️ (403), [Adobe GenAI terms](https://www.adobe.com/go/adobe-gen-ai-addl-terms) ⚠️ |
| **Scenario (voltada a jogos)** | Sim, "desde que o seu **plano** permita" e você não viole direitos de terceiros | Entradas e saídas "permanecem do usuário" | **Cada modelo tem licença própria** (um citado tem uso comercial restrito); plano importa | [Help Center](https://help.scenario.com/en/articles/commercial-use-licenses-of-scenario-platform-models) ⚠️ (só trecho de busca; a URL de FAQ deu 404 no `curl`) |
| **Google (Gemini/Imagen), pixel-art especializadas (ex.: Retro Diffusion, PixelLab)** | 🔎 | 🔎 | 🔎 não pesquisadas | ,  |

## O que todos têm em comum (importante)
1. **"Ser dono da saída" é contratual, não é direito autoral.** O Copyright Office dos EUA ✅ diz que saída só de IA, a partir de prompt, não tem autoria humana e não é protegida; o que se protege é a contribuição humana (edição, seleção e arranjo criativos). A OpenAI escreve "se houver" justamente por isso. Isso reforça as regras B4 e B5 do ADR 0003 (edição humana e registro).
2. **Saídas podem não ser únicas** (OpenAI ✅, Leonardo ✅): outro usuário pode receber algo parecido. Para ativos centrais (protagonista, logotipo), usar **edição pesada** e evitar prompts óbvios.
3. **Você responde pelo conteúdo.** Todos jogam para o usuário a responsabilidade de a saída não infringir direitos de terceiros (OpenAI ✅, Leonardo ✅, Scenario ⚠️). Só a **Adobe** oferece indenização, e só com contrato.
4. **Plano grátis costuma ser a armadilha:** Leonardo grátis = a Leonardo é a dona ✅; Midjourney teste = não comercial ⚠️; Stability e FLUX dev têm condições de receita ou licença do modelo.
5. **Tudo isso muda:** a OpenAI tem versão de 01/jan/2026 ✅, a Adobe de abr/2026 ⚠️, a Midjourney de mai/2026 ⚠️. Arquivar a data.

## Leitura para o nosso caso (jogo indie, solo, arte por IA com edição humana, possível venda em Steam, APK e console)
- **Receita:** a meta realista fica **abaixo de US$ 1 M/ano**, então os limites de Stability e Midjourney Basic/Standard **não pesam** agora. Conferir se isso muda.
- **Titularidade clara:** **OpenAI** (você é dono, na medida da lei) e **Leonardo pago** (você é dono) são os mais diretos ✅. **Evitar a Leonardo grátis** (a empresa é dona).
- **Controle total e local:** **Stability** (Community License) e **FLUX dev** rodam no seu computador. Stability é clara até US$ 1 M ✅; **o FLUX dev tem a ambiguidade entre saída comercial e modelo não comercial**: não decidir por ele sem esclarecer.
- **Consistência de sprites:** nenhuma fonte desta pesquisa **testa** a qualidade para sprites e animação. Os termos só **eliminam** opções; **quem escolhe é o teste** (spike de arte, ver abaixo).
- **Indenização:** só a Adobe tem (com contrato) ⚠️; para um solo dev, provavelmente não vale o custo.

## Candidatas por perfil (recomendação do Claude, a validar)
| Perfil | Candidata | Por quê |
| --- | --- | --- |
| Menor risco de titularidade, sem instalar nada | **Leonardo.ai (plano pago)** ou **OpenAI** | Texto oficial diz que você é dono ✅ |
| Foco em jogo e estilo consistente | **Scenario** ⚠️ | Feito para ativos de jogo; confirmar o plano e a licença do modelo |
| Máximo controle, sem custo por imagem | **Stability (Community License)** | Local, clara até US$ 1 M ✅ |
| Evitar por ora | **Leonardo grátis**, **Midjourney teste**, **FLUX dev sem esclarecimento** | Titularidade ou licença problemática ✅ ⚠️ |

## Restrição do Marcelo (2026-12-07): sem nova assinatura além do Claude

**Hardware verificado na máquina de desenvolvimento:** gráficos integrados Intel UHD 620 (**sem GPU dedicada NVIDIA**), 19 GB de RAM, 8 núcleos, **17 GB livres no disco principal**. Conclusão: **gerar imagens localmente (Stability, FLUX) é impraticável** (CPU lenta, modelos de vários GB em disco quase cheio). Isso elimina a coluna "controle local" da tabela acima.

**Consequência sobre as ferramentas:**
| Opção sem assinatura | Situação |
| --- | --- |
| Leonardo.ai **plano grátis** | Uso comercial permitido, mas **a Leonardo é dona** das gerações grátis e você tem só licença não exclusiva ✅. Fraca para um ativo central do jogo. |
| **OpenAI/ChatGPT grátis** | Os termos de uso que li **não distinguem plano**: "você é dono da saída, na medida da lei" ✅. **Não verifiquei** se o plano grátis gera imagens nem os limites diários 🔎. |
| Midjourney, Adobe Firefly, Scenario | Dependem de plano pago ou têm uso gratuito limitado ⚠️; fora da restrição. |
| Google (Gemini/Imagen) | 🔎 não pesquisado; plano grátis e termos desconhecidos. |
| **Arte feita sem gerador de imagem** | Ver abaixo. |

**Caminhos compatíveis com "sem nova assinatura" (a decidir):**
1. **Arte procedural e vetorial escrita com o Claude:** scripts (Python/PIL, SVG) que desenham sprites e fundos; o resultado é **código + edição sua**, com autoria humana clara. O Claude **não gera imagens raster diretamente**; o estilo possível é geométrico, pixel art simples ou vetorial.
2. **Pixel art à mão com ferramentas gratuitas** (o GIMP já está instalado; Pixelorama, LibreSprite e Krita são gratuitas 🔎 não verificadas aqui), com o Claude montando spritesheets, paletas e animações por script.
3. **Pacotes gratuitos com licença clara (CC0 ou equivalente)** para placeholders e fundos (ex.: Kenney, OpenGameArt; **não verificei a licença atual de cada pacote** 🔎): servem para o protótipo e para testar leitura, mas **atenção a identidade e originalidade**.
4. **Gerador de imagem em plano grátis só para conceito e referência** (não para ativos finais), e redesenho humano por cima; só com os termos arquivados.

**O que fica para o ADR 0003:** o pitch dizia "arte por IA generativa + edição". Com a restrição, a decisão realista é **híbrida**: arte final **autoral e procedural/pixel**, e IA gerativa **apenas como apoio** (conceito, paleta, variações) e **com o registro de geração**. Isso **reduz o risco de titularidade** (a obra passa a ser predominantemente humana) e dispensa o custo mensal.

## Perguntas que só você responde
1. ~~Assinatura~~ respondida: **sem nova assinatura além do Claude**. ~~Rodar local~~ inviável (sem GPU).
2. Qual caminho de arte (1 a 4 acima) você quer testar primeiro?
3. Você tem alguma habilidade ou vontade de desenhar pixel art à mão?

## Próximos passos
- [ ] **Spike de arte** (2 a 3 h): gerar **1 personagem com 4 quadros de andar** e **1 cenário** nas 2 ou 3 candidatas, medir consistência e quanto sobra de edição manual. Registrar em `docs/pedidos/`.
- [ ] Abrir pelo navegador os termos que deram 403 (Midjourney, Adobe) e os do Scenario; arquivar cópia com a data.
- [ ] Confirmar na Leonardo, OpenAI e Scenario se **o conteúdo que você envia é usado para treinar** (e como desligar).
- [ ] Pesquisar Google (Gemini/Imagen) e ferramentas de pixel art.
- [ ] Depois de escolher: criar `docs/pedidos/termos-<ferramenta>-<data>.md` (cópia dos termos) e preencher a pendência "ferramenta" do ADR 0003.
