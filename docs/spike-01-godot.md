# Spike 01: Godot 4, retângulo com cobertura, 2 controles, export web

**Origem:** pendência do [ADR 0001](adr/0001-plataforma-e-engine.md) · **Tempo máximo:** 2 horas (cronometrar; os passos somam 130 min com a preparação, então o Passo 3 é o primeiro a cortar se estourar) · **Status:** roteiro, ainda não executado
**Objetivo:** responder **sim ou não** a 5 perguntas que o ADR deixou em aberto, com o mínimo de código. **Não é o protótipo** (esse é o P2 do ADR 0002, 1 semana) e **nada deste spike vira o jogo**: o projeto é descartável.

> **Aviso de rigor:** os nomes de nós e configurações abaixo (`CharacterBody2D`, `Input Map`, `Export`) vêm do **meu conhecimento geral do Godot 4, não de leitura da documentação nesta sessão**. Em cada passo, se algo não existir ou tiver outro nome, **anote na seção Resultados** e consulte a doc da versão instalada. Registre a **versão exata** do Godot usada.

## As 5 perguntas (o spike só existe para respondê-las)
| # | Pergunta | Por que importa |
| --- | --- | --- |
| Q1 | O Godot roda bem na sua máquina Linux e o fluxo de trabalho (editor, rodar, depurar) é tolerável para você? | Curva de aprendizado: critério de reversão (a) do ADR |
| Q2 | **Dois jogadores com dois dispositivos** (teclado + controle, ou 2 controles) funcionam de forma independente? | Co-op futuro até 4; estado por jogador |
| Q3 | A **cobertura** (entrar, sair, estar protegido) fica clara e agradável com retângulos, **sem quebrar o ritmo**? | Risco nº 1 do ADR 0002 |
| Q4 | A **exportação web** abre no navegador e no itch.io (modo restrito) sem tela preta, com áudio só após o primeiro clique? | Plataforma inicial (ADR 0001) |
| Q5 | Qual é o **tamanho do build web** de um projeto mínimo? | Critério de reversão (b) do ADR |

## Escopo: só isto, tudo em retângulos
- Chão e 1 plataforma (retângulos).
- **2 jogadores:** andam, pulam, atiram.
- **1 abrigo** (retângulo) e **1 inimigo** parado que atira de vez em quando.
- **Cobertura:** entrar e sair; dentro dela o jogador **não leva tiro**; ao atirar saindo da cobertura ele se expõe.
- **Fora do escopo (não fazer):** arte, som (exceto um bipe para testar o desbloqueio de áudio), menu, fases, mais de 1 arma, mais de 1 inimigo, animações, IA de inimigo, câmera elaborada, Android, Steam.

## Preparação (10 min)
0. **Instalar tudo no disco externo** (decisão do Marcelo): o disco principal tem ~17 GB livres. Usar `/media/marcelo/623CCDB03CCD7F91/zArmazenamento/godot/` para o editor e os export templates, e criar o projeto do spike aí também.
1. Baixar a **versão estável mais recente do Godot 4** (não a versão .NET/C#; vamos usar GDScript). Anotar a versão.
2. Instalar também os **modelos de exportação (export templates)** da mesma versão (precisam bater com o editor). **Já instalados** (conferido em 2026-12-08): `godot/4.7.2/editor_data/export_templates/4.7.2.stable/` (~2 GB, disco externo, via `_sc_`), com `version.txt` = `4.7.2.stable`, checksum SHA-512 do `.tpz` OK e os templates `web_nothreads_*` (single-thread) presentes. Falta só confirmar no editor, em Project > Export, que o preset Web não mostra aviso de templates ausentes.
3. Criar um projeto novo **fora do repositório** (ex.: `/media/marcelo/623CCDB03CCD7F91/zArmazenamento/godot/spike-godot-01/`) com o renderizador **Compatibility** (é o único com suporte web, ADR 0001).
4. Ter à mão: 1 controle USB (ou 2), teclado, Chromium/Chrome e Firefox.

## Passos e checkpoints

### Passo 1: andar e pular (20 min) → Q1
- [ ] Criar uma cena `Player` com um corpo de personagem 2D (`CharacterBody2D`), um colisor retangular e um desenho simples (retângulo colorido).
- [ ] Movimento horizontal e pulo com gravidade; um chão com colisão.
- **Checkpoint:** anda e pula sem travar. Se levou **mais de 40 min**, registre em Q1 ("curva alta").

### Passo 2: dois jogadores, dois dispositivos (25 min) → Q2
- [ ] No **Mapa de Entrada (Input Map)**, criar ações separadas: `p1_left/right/jump/fire/cover` e `p2_left/right/jump/fire/cover`.
- [ ] Atribuir **P1 = teclado** (ex.: setas + teclas) e **P2 = controle 1** (ou controle 2). Em cada evento de entrada, tentar fixar o **dispositivo** no editor (*verificar na doc 4.7*). **Alternativa mais segura (pesquisa de 2026-12-08):** os IDs de `device` mudam ao reconectar controles e o teclado/1º controle podem colidir no 0; então guardar um mapa `device → player_index` no momento de entrar (primeiro botão apertado) e ler `event.device` em `_input`, ou criar as ações por jogador em código (`InputMap.add_action`). Testar a variante do editor; se o mapeamento falhar, usar o mapa em código e anotar em Q2.
- [ ] Instanciar **a mesma cena `Player` duas vezes**, com uma variável `player_index` que escolhe o prefixo das ações (`"p%d_" % player_index`).
- **Checkpoint:** os dois personagens se movem **ao mesmo tempo**, sem um interferir no outro; desconectar o controle não derruba o jogo.
- **Teste extra:** com **2 controles**, desconectar e reconectar um deles (e trocar P1/P2) e ver se o jogador certo continua com o controle certo. No navegador, o controle só é detectado após o 1º botão apertado.

### Passo 3: tiro (15 min)
- [ ] Ao apertar `fire`, criar um projétil (retângulo pequeno) na direção do personagem; some ao tocar algo ou sair da tela.
- [ ] Munição simples por jogador (ex.: 12 tiros, recarga a cada 12).
- **Checkpoint:** cada jogador atira e a munição de um **não** altera a do outro.

### Passo 4: cobertura (30 min) → Q3
- [ ] Um abrigo (retângulo) que o jogador **encosta** para entrar em cobertura (apertar `cover` perto dele ou agachar atrás dele; **testar as duas versões se der tempo**, ver ADR 0002).
- [ ] Estado `em_cobertura` **por jogador**; dentro dele o jogador não leva dano e anda mais devagar (ou fica parado).
- [ ] Um inimigo parado que atira a cada ~2 s na direção do jogador mais próximo; o projétil dele **bate no abrigo** quando o jogador está atrás.
- [ ] Atirar de dentro da cobertura **expõe** o jogador por um instante (decisão livre; anotar qual).
- **Checkpoint:** jogando 3 minutos com os dois jogadores, dá para entender o que a cobertura faz **sem explicação**.

### Passo 5: exportar para web e testar (20 min) → Q4, Q5
- [ ] Em **Project > Export**, adicionar o preset **Web**; deixar **Thread Support desligado** (single-thread existe desde o Godot 4.3 e dispensa SharedArrayBuffer no itch.io; *confirmar que é o padrão na 4.7*, ADR 0001). Relatos apontam áudio pior sem threads: o bipe do teste serve para checar isso e o **nome do arquivo de saída `index.html`** (o itch.io exige `index.html` na raiz).
- [ ] Exportar para uma pasta limpa.
- [ ] Abrir **por um servidor local** (não por `file://`), ex.: `python3 -m http.server` na pasta exportada, e testar em **Chromium e Firefox**.
- [ ] Verificar: carrega sem tela preta; teclado e controle funcionam; **o som só toca depois de um clique** (adicione um bipe ao pressionar `fire` para testar).
- [ ] Zipar o conteúdo (com `index.html` na raiz) e subir numa página **restrita** (Draft ou senha) do itch.io; jogar de lá, inclusive em **tela cheia**.
- [ ] **Medir:** tamanho do `.zip` e dos arquivos `.wasm` e `.pck`. Anotar em Q5.

### Passo 6: registrar (10 min)
Preencher a tabela de Resultados e os 3 achados mais surpreendentes.

## Critérios de "passou" (decisão do Marcelo no fim)
| Pergunta | Passou se... | Se falhou |
| --- | --- | --- |
| Q1 | Terminou o Passo 1 em ≤ 40 min e o fluxo é tolerável | Reavaliar a escolha (critério de reversão a) |
| Q2 | 2 jogadores independentes com 2 dispositivos, em desktop **e** no navegador | Investigar o mapeamento de `device`; se não resolve, é risco para o co-op de 4 |
| Q3 | A cobertura é usada **por escolha** e o jogo continua rápido | Se o jogador a evita ou o jogo vira "anda e para": testar **cobertura automática**; se persistir, recuar o eixo do ADR 0002 para arsenal + corpo a corpo |
| Q4 | Carrega em Chromium e Firefox e no itch.io restrito, com áudio após o clique | Registrar o erro, tentar sem threads e com outro renderizador; se persistir, critério de reversão b |
| Q5 | Build mínimo em tamanho aceitável (anotar; o itch.io aceita até 500 MB, mas queremos carregar rápido) | Se o mínimo já for muito grande, reavaliar |

## Resultados (preencher ao executar)
| Item | Resultado |
| --- | --- |
| Data e duração total | |
| Versão exata do Godot | |
| Sistema e navegadores testados | |
| Q1 (curva, tempo no Passo 1) | |
| Q2 (2 dispositivos; teclado + controle; 2 controles) | |
| Q3 (cobertura: variante testada, ritmo) | |
| Q4 (web: Chromium, Firefox, itch.io, áudio, tela cheia) | |
| Q5 (tamanho: `.zip`, `.wasm`, `.pck`) | |
| Nomes que diferiram do roteiro (corrigir aqui) | |
| 3 achados que mudam algum ADR | |
| **Decisão:** manter Godot / reabrir ADR 0001 | |

## Depois do spike
- Se passou: marcar a pendência do ADR 0001, escrever o resumo de 1 página em `docs/criticas/` ou `docs/playtests/` e começar o **protótipo de 1 semana** (ADR 0002), em projeto novo, aproveitando só o que aprendeu.
- Se Q2 ou Q3 falhou: registrar a evidência no ADR correspondente antes de decidir.
- **Apagar ou arquivar** o projeto do spike; não deixar o código descartável virar a base do jogo.
