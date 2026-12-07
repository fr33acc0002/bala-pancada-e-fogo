# ADR 0001: Plataforma e engine

- **Status:** **Aceita** (decisão do Marcelo em 2026-12-07): **Godot 4 com GDScript**. Substitui a recomendação anterior do Claude (JS/TS + Phaser 4), registrada abaixo em "Alternativas".
- **Data:** 2026-12-07

## Contexto
Requisitos que vêm do pitch e dos ADRs:
1. **Plataforma inicial:** HTML5 no navegador, publicado no itch.io (§12 do método).
2. **Destinos futuros (pedido do Marcelo):** **APK (Android), Steam e consoles**.
3. **Protótipo cinza em ~1 semana** (marco 1), sem arte.
4. **Arte por IA + edição:** a engine precisa importar quadros PNG/spritesheets e animá-los sem fricção.
5. **Co-op futuro até 4:** estado **por jogador** desde o início, vários controles, câmera para vários alvos.
6. **Eixo do ADR 0002 (arsenal + cobertura):** colisão e linha de tiro entre jogador, inimigos e abrigos; muitas armas com dados próprios.
7. Máquina de desenvolvimento: **Linux**.

**Aviso de rigor:** não achei benchmark rigoroso entre engines. Números de tamanho e tempo de carga vêm de blogs que se contradizem (Godot 4 de ~9 a ~50 MB conforme a fonte): ⚠️ ordem de grandeza. O que decide é medir o nosso build.

## Decisão
**Godot 4, linguagem GDScript.**

Razões, em ordem de peso:
1. **Destinos futuros:** APK, Steam e console saem do **mesmo projeto**. Com Phaser, Android e Steam passam por Capacitor e Electron (funciona, mas com relatos de problemas e sem SDK oficial da Steam em JS), e **console não tem caminho documentado**. Com Godot há caminho documentado, ainda em transição (ver Consoles abaixo).
2. **Ferramentas prontas:** editor, TileMap, animação de sprites, física, cenas por jogador e gerenciamento de entrada de vários controles reduzem o que construir à mão (a maior fraqueza do plano com Phaser).
3. **Web continua viável para o itch.io:** exportação **single-thread é a padrão** ✅ e mais compatível com itch.io.
4. **Licença MIT e projeto ativo** ✅ (push em 07/dez/2026).
5. **Co-op local de 4:** entrada por dispositivo e cenas instanciadas por jogador combinam com o nosso requisito (🔎 confirmar suporte a 4 controles no Godot 4).

**Linguagem: GDScript, não C#.** C# em Godot 4 **não exporta para web** ✅, e o itch.io é o primeiro destino. (Se um dia o web deixar de ser prioridade, reavaliar.)

## Fatos verificados (✅ documentação oficial, abertos em 2026-12-07)
| Fato | Fonte |
| --- | --- |
| itch.io HTML5: `.zip` com `index.html` na raiz; total extraído ≤ 500 MB; arquivo único ≤ 200 MB; caminho ≤ 240 caracteres; nomes sensíveis a maiúsculas, UTF-8; modo embutido (com dimensões) ou tela cheia ao clicar | [itch.io docs: HTML5](https://itch.io/docs/creators/html5) |
| Godot 4 web: exige WebAssembly e WebGL 2.0; **só o renderizador Compatibility** (sem Forward+/Mobile; sem WebGPU); **C# não exporta**; exportação **single-thread é a padrão e "preferida"**, mais compatível com itch.io/Poki/CrazyGames; threads exigem cabeçalhos de servidor e isolamento de origem cruzada; Safari tem problemas de WebGL 2.0 (preferir Chromium ou Firefox); áudio precisa de gesto do jogador antes de tocar | [Godot docs: Exporting for the Web](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html) |
| Consoles (docs do Godot 4.5): a Fundação **não mantém portes oficiais**; há empresas terceiras (ex.: Pineapple Works, que porta e publica para Switch 1 e 2, Xbox One e Series, PS5; também Seaven Studio e Sickhead Games); é preciso licença da fabricante e devkit (preço confidencial) | [Godot docs: Console support](https://docs.godotengine.org/en/4.5/tutorials/platform/consoles.html) (resultado de busca) ⚠️ |
| Em dez/2026 a W4 Games **doou sua tecnologia de porte de console** à Fundação Godot: ferramentas gratuitas para desenvolvedores licenciados; PS5 e Xbox Series "em breve", Switch em desenvolvimento | [Godot Foundation](https://godotengine.org/article/godot-foundation-receives-donation-of-console-porting-technology-from-w4-games), [Game Developer](https://www.gamedeveloper.com/programming/godot-foundation-can-now-do-console-porting-without-going-through-w4) ⚠️ (só trecho de busca) |

**Não verificado (🔎):** exportação Android e o fluxo de assinatura (APK/AAB); integração com o SDK da Steam (GodotSteam ou similar); suporte a 4 gamepads simultâneos; tamanho real do nosso build; framework de testes automáticos em GDScript (ex.: GUT ou gdUnit, **não conferi** se existem na versão atual).

## Consequências e regras de arquitetura (independentes de engine, adaptadas ao Godot)
- **Estado por jogador:** uma **cena `Player` instanciada por jogador**, com entrada própria (`device_id`), arma atual, munição e estado de cobertura. Nenhum global "o jogador". A câmera recebe uma lista de alvos.
- **Dados em recursos, não no código:** armas, inimigos e abrigos como `Resource` (`.tres`) ou tabelas JSON, para balancear sem mexer em lógica.
- **Lógica separada da apresentação:** regras de cobertura, linha de tiro e dano em scripts sem nós visuais, para poder testar. Manter a disciplina do police-chases ("sim pura") mesmo sem Node.
- **Entrada abstrata:** o jogo lê `Input` por ação com sufixo de jogador (`p1_fire`, `p2_fire`...), igual para teclado e controle.
- **Renderizador Compatibility** como padrão do projeto desde o início, para não descobrir só no export web que um efeito não existe.
- **Áudio:** desbloquear no primeiro gesto (tela "clique para começar"), exigência do navegador ✅.
- **Build web:** exportar **single-thread**; testar em Chromium e Firefox; pacote `.zip` com `index.html` na raiz (limites do itch.io acima).
- **Resolução e proporção:** projetar para escala flexível (embed e tela cheia do itch.io; depois, telas de celular).

## Impacto nos outros ADRs
- **ADR 0002 (arsenal + cobertura):** passa a ser implementado com cenas, áreas de colisão e `RayCast2D` ou equivalente para linha de tiro (🔎 detalhe a confirmar no protótipo).
- **ADR 0003 (direitos e arte por IA):** deve cobrir também **requisitos de loja** (Steam e Google Play pedem declaração de uso de IA; 🔎 conferir as regras atuais de cada loja antes de publicar).
- **ADR 0004 (escopo e corte):** o protótipo é **só desktop e web**; APK, Steam e console **não entram na v1**, mas a arquitetura não pode impedi-los.

## Plano de destinos (ordem sugerida, não compromisso)
| Ordem | Destino | Observação |
| --- | --- | --- |
| 1 | **Web (itch.io)** | Primeiro marco; limites de tamanho e Compatibility |
| 2 | **Desktop (Windows, Linux)** | Mesmo projeto; base da Steam |
| 3 | **Steam** | SDK da Steam via plugin de terceiros 🔎; taxa de cadastro e regras de loja a conferir |
| 4 | **Android (APK/AAB)** | Controles por toque ficam fora do escopo atual do pitch; exige tela de toque e aviso de desempenho 🔎 |
| 5 | **Console** | Licença da fabricante, devkit e porte (terceiro ou Fundação); só quando houver jogo e público |

## Alternativas descartadas
- **JS/TS + Phaser 4 (recomendação anterior do Claude):** melhor encaixe com a habilidade do Marcelo e a arquitetura do police-chases, build mais leve ⚠️, MIT, mas **sem caminho de console** e com APK/Steam por empacotadores. A v4 saiu em abr/2026 e quebrou compatibilidade com a v3 (material de aprendizado ainda majoritariamente v3). Reavaliar se o Godot atrapalhar o protótipo (ver reversão).
- **GameMaker:** funcional; licença comercial de US$ 99,99 para vender ✅; Linux ❓; GML não testável fora da engine.
- **Unity WebGL:** builds pesados e curva alta.
- **Godot com C#:** não exporta para web ✅.

## Custo
Curva de aprendizado do GDScript e do editor do Godot. Em troca, menos ferramenta a construir e um único projeto para vários destinos. Build web maior que o de um framework JS ⚠️ (medir).

## Critério de reversão
Voltar a avaliar Phaser (ou JS puro) se, ao fim do **protótipo de 1 semana**: (a) a curva do Godot consumiu mais de 30% do tempo e o eixo de combate (ADR 0002) ficou sem teste, ou (b) o build web com 3 armas, 3 inimigos e 1 fase de arte de IA ficar grande demais para o itch.io carregar bem. Registrar o tamanho medido.

## Pendências
- [ ] **Spike de 2 horas em Godot 4** (roteiro em [`../spike-01-godot.md`](../spike-01-godot.md)): retângulo que anda, pula, atira, entra e sai de cobertura; **2 jogadores com 2 controles**; exportar para web e abrir no itch.io em modo restrito.
- [ ] Medir o tamanho do build web de um projeto mínimo com 1 spritesheet de IA.
- [ ] Conferir suporte a **4 controles** no Godot 4.
- [ ] Escolher framework de testes em GDScript (🔎 GUT, gdUnit ou testes próprios).
- [ ] Verificar o fluxo Android (assinatura, AAB) e a integração com o SDK da Steam (🔎).
- [ ] Reler as regras de IA e de classificação da Steam e do Google Play (🔎), para o ADR 0003.
