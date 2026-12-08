# Publicar no itch.io: checklist deste projeto

**Status:** **rascunho [C]**, 2026-12-08 · **Método:** [`metodo.md`](metodo.md), §12 (origem: police-chases, v0.0.5), adaptado a Godot + PT-BR · **Aviso:** regras e limites da plataforma mudam; **conferir a documentação atual do itch.io antes de publicar** (ADR 0003 já marca a política de IA como ⚠️/🔎). Os fatores de sucesso vêm da prática da comunidade, **não de dados medidos**. Só vale no portão P8; a **demo de 1 fase (P4)** já pode seguir esta lista.

## Requisitos (bloqueiam a publicação)
| # | Requisito | Específico deste projeto |
| --- | --- | --- |
| R1 | Propriedade intelectual resolvida | Nada de terceiros (ADR 0003); inspiração só nos créditos; `THIRD-PARTY-NOTICES` no build |
| R2 | Pacote válido | `.zip` com **`index.html` na raiz**, marcado "This file will be played in the browser" |
| R3 | Roda dentro do iframe | Testar na **página restrita real**, não só local; sem rolagem da página; sem pop-ups |
| R4 | Sem dependências externas | Sem CDN, fontes ou imagens remotas |
| R5 | Licenças de terceiros embutidas | Fonte da HUD com licença arquivada (style guide) |
| R6 | Divulgação de IA generativa | Marcar o que for aplicável (arte híbrida: **gráficos**; ADR 0003, D) |
| R7 | Classificação e conteúdo honestos | Tema de máfia e violência de fliperama: classificar conforme o formulário |
| R8 | Mais de um navegador e controle real | **Chromium e Firefox**; teclado e controle (spike 01, Q4) |

## Específicos de Godot (web) [C]
- Exportação **web single-thread** (sem SharedArrayBuffer, ADR 0001); **áudio só após o primeiro gesto** do jogador (tela "clique para começar", que também destrava o áudio).
- Medir o **tamanho do build** (`.zip`, `.wasm`, `.pck`; spike 01, Q5) e manter carregamento rápido com indicador.
- Testar **tela cheia** e perda de foco (pausa).

## Fatores de sucesso (priorizar)
- **Primeiro minuto bom:** tela inicial, controles visíveis no menu, tutorial embutido (a fase 1 ensina por jogo, sem texto).
- **Vitrine:** capa 630×500, 3 a 5 capturas, descrição curta com o gancho (**sem citar jogo de origem**), GIF ou vídeo curto, tags e gênero corretos.
- **Áudio** (jogo mudo parece quebrado), **pausa**, **recorde salvo** com fallback se `localStorage` falhar.
- **Idioma:** **PT-BR só na v1** (ADR 0004); o inglês, o item mais caro, fica para se a demo tiver tração. Declarar isso na página.
- **Acessibilidade básica** (style guide): contraste, reduzir efeitos, não depender só de cor.
- **Fora da v1:** toque/celular (decidir conscientemente), co-op.

## Ordem de publicação
1. Fechar R1 e testar R3 e R8.
2. Página em **Draft**, depois **Restricted** (senha): carrega, som toca após o 1º clique, tela cheia funciona, a página não rola.
3. **Sem playtest com terceiros**: registrar o limite na página e no [`postmortem.md`](postmortem.md); usar o agente "jogador novo" para validar as capturas da vitrine.
4. Só então **Public**.

## Antes de tornar público
- [ ] R1 a R8 conferidos; `THIRD-PARTY-NOTICES` no build.
- [ ] `.zip` testado em **Restricted**, em Chromium e Firefox e com controle real.
- [ ] Capa e capturas conferidas; textos sem citar o jogo de origem.
- [ ] Campo de IA generativa preenchido; classificação definida.
- [ ] **Nome** conferido no INPI e no itch.io (provisório hoje; ADR 0003, E).
- [ ] **Licença do código** escolhida (decisão do Marcelo; ADR 0003, F) antes de abrir o repositório.
- [ ] Limitações conhecidas escritas (sem toque, só PT-BR, sem co-op).
