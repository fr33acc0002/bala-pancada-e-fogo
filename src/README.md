# Protótipo da semana 1 (P2): esqueleto em GDScript

**Status:** esqueleto [C] de 2026-12-08, em caixa cinza; **aberto e jogado pelo Marcelo em 2026-12-08 ("tudo ok", sem erros no log)**. Isso **não** é o jogo frio do P2: não houve registro de tentativas, abrigo por escolha nem ritmo. Escopo e regras: [`docs/prototipo-semana-1.md`](../docs/prototipo-semana-1.md), [`docs/04-design-bible.md`](../docs/04-design-bible.md). Termos: [`docs/02-glossario.md`](../docs/02-glossario.md). Godot 4.7.2, renderizador Compatibility.

## Rodar
```
GODOT=/media/marcelo/623CCDB03CCD7F91/zArmazenamento/godot/4.7.2/Godot_v4.7.2-stable_linux.x86_64
$GODOT --path src                                   # abre e joga a fase (ou abra src/ no editor)
$GODOT --headless --path src --import               # 1ª vez: importa os recursos
$GODOT --headless --path src -s res://tools/smoke_test.gd   # teste de fumaça (imprime SMOKE OK)
```

## Controles (P0 = teclado; P1 = controle 0, provisório)
Setas andam · **Z** pula · **X** atira · **C** porrada · **V** bomba · **↓** cobertura (variante por botão) · **F1** alterna cobertura automática × botão · **A / S** troca de arma. Controle: eixo/D-pad, A pula, X atira, B porrada, gatilho direito bomba, Y cobertura, ombros trocam arma. `n_jogadores` (1 a 4) no `Main`.

## Como está organizado
| Arquivo | Papel |
| --- | --- |
| `scripts/arma_estado.gd`, `jogador_estado.gd` | **Lógica pura** (munição, recarga, vida, tentativas, cobertura); sem nós |
| `scripts/player.gd`, `inimigo.gd`, `projetil.gd`, `abrigo.gd` | Apresentação e física; chamam a lógica |
| `scripts/entrada.gd` (autoload `Entrada`) | Ações por jogador (`p0_fire`...), criadas em código |
| `scripts/dados.gd` (autoload `Dados`) | Lê `data/armas.json` e `data/inimigos.json` |
| `scripts/main.gd` | Monta a fase: chão, abrigos, inimigos, chefe, câmera, HUD |
| `tools/smoke_test.gd` | Teste de fumaça sem janela |

## Decisões embutidas (a validar)
- **Entrada:** P0 = teclado e P1 = controle 0 é a hipótese mais simples. O spike 01 (Q2) decide se basta ou se vira mapa `device → jogador`; só `entrada.gd` muda.
- **Cobertura:** **automática por padrão** (parado perto do abrigo; andar ou pular sai) e por botão com **F1** (decisão de 2026-12-08, para comparar no P2). **Imune só a tiro** (porrada e explosão atravessam); atirar de dentro **expõe** por um instante. A variante vai para o registro como evento `variante_cobertura`.
- **Câmera:** rolagem livre; quando todos os jogadores vivos passam de x = 3000, **trava na arena do chefe** (parede invisível à esquerda; evento `camera_travada`).
- **Abrigo:** o tiro de inimigo colide fisicamente com ele; o do jogador não.
- **Todos os números** (JSON e constantes) são hipóteses: calibrar um por vez, com registro.

## Achados dos testes do Marcelo
- 2026-12-08 · 👤✅ **Verificação humana (Marcelo jogando):** "morri, mas não vi disparo do inimigo".
  - 🐛 **Causa provável:** o chefe (alcance 1200) telegrafava e atirava **de fora da tela**, sem aviso legível. Pressão (alcance 700) também passava da borda.
  - 🔧 **Correção:** inimigo só ataca dentro da tela; tiro de inimigo 1,8x maior.
  - 🤖❌ **O teste automático não pegou:** o teste de fumaça só confere regras e dados, não o que o jogador **vê**. Só jogar revelou. Depois da correção entrou um teste para a regra, mas a **legibilidade continua dependendo de olho humano**.
  - 🔁 Segunda rodada, também do Marcelo: "tudo ok" 🎮👍.

## Já tem além do básico
- **Retomadas** em x = 1600 e 3000; **chefe em 3 etapas** (dados em JSON, pausa ao trocar, barra de vida); **abrigo grande destrutível**.
- **Registro do P2** (autoload `Registro`): tempo, mortes (onde, dano, exposto, arma) e cobertura, **mais por tentativa**: `partida_na_sessao` (1 = 1ª), `resultado` (vitória/derrota), `marcos` (tempo da 1ª vez de tiro, porrada, troca de arma e cobertura), `reiniciou_apos` (segundos até apertar Enter de novo: mede o "mais uma") e `cobertura_automatica`, em `user://registro_p2.jsonl` (no Linux: `~/.local/share/godot/app_userdata/bala-pancada-e-fogo (protótipo)/`). O caminho aparece na tela ao fim da fase.

## Telégrafo (design bible §4)
Antes de atacar o inimigo: pisca cada vez mais rápido (4 a 14 Hz, vermelho fixo no fim), mostra um "!" acima da cabeça e **desenha o ataque**: linhas de mira (uma por tiro, mais grossas e opacas até o disparo) ou a zona do golpe que enche (corpo a corpo). O lado é fixado ao começar a telegrafar, então o aviso e o tiro coincidem. O que o `SMOKE OK` cobre é só o progresso do telégrafo; **como aparece na tela só se confere jogando**.

## Bomba (feita em 2026-12-08, sobrou tempo)
3 por jogador, arremessada em arco (**V**), quica e explode por pavio (1,2 s) ou ao tocar um inimigo. Raio 150: fere inimigos (4, **ignora blindagem**), quebra abrigo destrutível (6) e **fere jogadores no raio, inclusive quem arremessou** (1; atravessa a cobertura). Nos 0,5 s finais o raio aparece em vermelho. Números em `data/bomba.json`. Arremessar de dentro da cobertura expõe. Não é "arma" do arsenal: não gasta munição de arma nem troca com A/S. Não há recarga de bombas na fase (sem coletável ainda).

## Ainda falta (próximos blocos do roteiro)
Coletável de bomba (opcional; a bomba fica).

## Export web (feito em 2026-12-08)
Preset **Web** em `src/export_presets.cfg` (single-thread, sem extensões, `include_filter="*.json"`, `tools/*` excluído). Gerar e testar:
```
$GODOT --headless --path src --export-release Web ../build/web/index.html
cd build/web && python3 -m http.server 8060     # abrir http://localhost:8060
```
👤✅ **Verificação humana:** o Marcelo abriu no navegador e "tudo ok" (carrega e joga). Áudio e controle na web não foram checados à parte. `build/` não é versionado.
