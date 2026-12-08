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
Setas andam · **Z** pula · **X** atira · **C** porrada · **↓** cobertura (perto do abrigo) · **A / S** troca de arma. Controle: eixo/D-pad, A pula, X atira, B porrada, Y cobertura, ombros trocam arma. `n_jogadores` (1 a 4) no `Main`.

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
- **Cobertura:** por botão, perto do abrigo, parado e **imune só a tiro** (porrada e explosão atravessam). Atirar de dentro **expõe** por um instante. Se o P2 mostrar que ninguém a usa por escolha, trocar por automática (ADR 0004).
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
- **Registro do P2** (autoload `Registro`): tempo, mortes (onde, dano, exposto, arma) e cobertura, em `user://registro_p2.jsonl` (no Linux: `~/.local/share/godot/app_userdata/bala-pancada-e-fogo (protótipo)/`). O caminho aparece na tela ao fim da fase.

## Ainda falta (próximos blocos do roteiro)
Bomba (opcional), câmera travada × livre, telegrafia mais visível, export web (nos presets, **incluir `*.json` no filtro de recursos** se o `load()` falhar no navegador), e o registro por tentativa do P2.
