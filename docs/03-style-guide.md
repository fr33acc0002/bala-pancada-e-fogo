# 03-style-guide: bala-pancada-e-fogo (nome provisório)

**Status:** **rascunho [C]** de 2026-12-08, a confirmar pelo Marcelo · **Método:** etapa 3, portão P3 ([`metodo.md`](metodo.md)) · Falta o moodboard e as 3 telas-chave. Só vale depois do P2 (o protótipo é em caixa cinza). **Legenda:** **[M]** decisão do Marcelo · **[C]** proposta do Claude · **[spike]** vem de `tools/art/gen_spike.py`.

## Direção em uma frase
Noir de época com acento quente e humor ácido: **leitura rápida de silhueta e cor, sombra pesada, um acento vermelho** que avisa. Tom do pitch: sombrio com comédia (1º), exagero (2º), retrô VHS/arcade (3º) [M]. Arte híbrida, autoral e procedural, IA só como apoio (ADR 0003).

## Palavras-guia
- **Guia [C]:** *esfumaçado*, *ácido*, *rápido*.
- **Proibidas [C]:** *limpo*, *fofo*, *realista*. (Fofo mata o sombrio; realista mata o exagero e custa caro.)

## Paleta: o que lê, o que estrutura, o que avisa
Cores nomeadas no script do spike [spike]; o papel de cada uma é proposta [C]. Mudar uma cor no script muda todos os quadros.

| Papel | Cor | Hex | Regra |
| --- | --- | --- | --- |
| **Estrutura** (contorno, sombra, chão) | `line` | `#1B1320` | Contorno de tudo que interage; nunca preto puro. |
| **Estrutura** (roupas e cenário) | `suit` / `suit_l` / `hat` | `#2E3A5C` / `#41507D` / `#3B2F4A` | Tons frios e baixos: o fundo nunca disputa com o que se move. |
| **Lê** (pele, camisa) | `skin` / `skin_d` / `shirt` | `#E0A878` / `#B87A56` / `#E8E0D0` | O que há de mais claro fica no jogador e nos inimigos: é onde o olho deve ir. |
| **Avisa** (perigo, alvo) | `tie` / `hat_band` | `#C8483A` | **Vermelho = ameaça ou o que importa agora.** Não usar em decoração. |
| **Avisa** (tiro, impacto) | `flash` / `flash_l` | `#FFD65A` / `#FFF4BE` | Amarelo = disparo e explosão; some em poucos quadros. |
| **Metal** (armas) | `gun` / `gun_l` | `#3C3C44` / `#787884` | Cinza neutro, para a arma ler sem competir. |

- **Inimigos por troca de paleta:** o rival do spike é o mesmo desenho com outra paleta (marrom, chapéu escuro, gravata verde). Regra [C]: inimigo de papel diferente = **silhueta ou chapéu** diferente, não só cor.
- **Abrigo legível:** o que protege tem **contorno `line` mais grosso e topo claro**, para o jogador distinguir "protege" de "é cenário" sem explicação [C, testar no P2].

## Pixel art e escala [spike, C]
- Quadro do personagem: **36 × 48 px**, contorno de 1 px; ampliação **inteira** (nunca fracionada), sem suavização.
- Resolução base do jogo: `[DECIDIR]` (definir no P3/P4 com o teste de tela do Godot, Compatibility, web).
- Animações com antecipação e braços balançando ficam para a fatia vertical (limite registrado em `docs/pedidos/arte-spike-01.md`).

## Tipografia `[DECIDIR]`
- Restrição [C]: fonte **livre para uso comercial** (licença OFL ou equivalente), arquivada com a licença; **sem fonte de jogo de referência**.
- Direção [C]: uma fonte de título com cara de cartaz de época; uma fonte **pixel legível** para HUD e falas, em caixa mista.

## HUD: o que o jogador vê durante a ação (máx. 3) [C]
1. **Vida.**
2. **Arma atual e munição.**
3. **Bombas.**

Fora do HUD durante a ação: pontuação, tentativas e dicas (aparecem entre fases ou em pausa). Em co-op futuro, cada jogador tem seu bloco, ancorado por índice (ADR 0001).

## Texto e humor [C]
- PT-BR [M]. Piada **curta, ácida e dita pelo cenário** (letreiros, falas de inimigo, nomes de objetos); o contador reage com burocracia no lugar de bravura.
- Falas e nomes **próprios**; nada de referência direta a obra, marca ou pessoa real (ADR 0003).

## O que o jogo nunca faz [C]
- Usar sprite, som, nome ou personagem de terceiros (ADR 0003).
- Usar vermelho como enfeite (ele é aviso).
- Esconder inimigo ou projétil atrás de efeito: **legibilidade vem antes de bonito**.
- Depender só de cor para informar algo importante.

## Acessibilidade mínima [C]
- **Cor + forma:** todo aviso tem também ícone, contorno ou som (não só vermelho).
- **Contraste:** texto do HUD com contorno `line` sobre qualquer fundo.
- **Opções:** desligar tremor de tela e reduzir clarões (disparo e explosão usam amarelo forte e piscam, o que exige cuidado com fotossensibilidade); legendas para falas.
- **Controles:** remapeáveis, teclado e controle (ADR 0001).

## Pendências do style guide
- [ ] Confirmar as palavras-guia e as proibidas.
- [ ] Moodboard (8 a 12 imagens **próprias ou de uso livre**, sem copiar obra) e 3 telas-chave: menu, ação, resultado.
- [ ] Decidir resolução base e tipografia.
- [ ] Teste do portão P3: 3 capturas misturadas com as de outro jogo, reconhecidas por um desconhecido ou pelo agente "jogador novo".
- [ ] Edição humana por cima da arte procedural (regra B4 do ADR 0003).
