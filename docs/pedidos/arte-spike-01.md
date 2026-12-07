# Registro de geração: spike de arte procedural (caminho 1 do ADR 0003)

**Data:** 2026-12-07 · **Decisão do Marcelo:** aceitar a arte **híbrida** (autoral e procedural, com IA só como apoio) e começar pelo **caminho 1** (arte escrita por código com o Claude), sem nova assinatura.

## Registro (regra B5 do ADR 0003)
| Campo | Valor |
| --- | --- |
| Ferramenta | **Claude Code** (Claude Sonnet 5.5, `claude-sonnet-5-5`), escrevendo um script Python; **não** é gerador de imagem |
| Entrada | Pedido do Marcelo: "topo o híbrido, começa pelo caminho 1" |
| Script | `tools/art/gen_spike.py` (Python 3.11 + Pillow 12.3.0, semente fixa) |
| Saídas | `assets/spike/`: `heroi_sheet.png`, `rival_sheet.png` (9 quadros de 36×48), `caixote.png`, `balcao.png`, `parede_tile.png`, `skyline.png`, e prévias ampliadas |
| Imagens de terceiros usadas como entrada | **Nenhuma.** Todas as formas são retângulos e pontos escritos no script; nenhuma referência visual foi carregada |
| Referências nominais nos prompts | Nenhuma (nada de jogos, personagens ou artistas) |
| Edição humana | **A fazer pelo Marcelo** (ver "Próximos passos"); até lá, o autor do código é o Claude sob direção do Marcelo |
| Termos de uso | Termos do Claude Code/Anthropic aplicam-se à saída: 🔎 **ainda não arquivei uma cópia na data** (ADR 0003, B1) |

## O que o spike entregou
- **Herói e rival:** gângster de chapéu e terno, 9 quadros (2 parado, 4 de caminhada, agachado para cobertura, atirando com clarão). **O rival é o mesmo desenho com outra paleta** (troca de paleta): variação de inimigos praticamente de graça.
- **Abrigos e cenário:** caixote de madeira e balcão (candidatos a cobertura, ADR 0002), tile de parede de tijolo e **skyline noturno** gerado por semente (janelas acesas).
- **Paleta nomeada** no código (`line`, `skin`, `suit`, `hat`...): mudar uma cor muda todos os quadros. É a base de um futuro `03-style-guide.md`.

## Avaliação honesta
**Funciona para:** protótipo, leitura de silhueta, variações por troca de paleta, placeholders coerentes, e como **base para edição manual**. O agachado já comunica "cobertura".
**Limites:**
1. **Estilo simples e geométrico:** personagem de "bonecos de retângulos"; não tem o acabamento desenhado de um Metal Slug. O "sombrio com comédia" do pitch precisa de mais personalidade (rosto, expressões, volume), que script de retângulos faz mal.
2. **Animação básica:** a caminhada é só balanço de pernas e "quique"; sem anticipação, sem braços que balançam, sem sombras. Aceitável para o P2, fraco para o P4 (fatia vertical).
3. **Cada novo asset custa código:** diferente de um gerador de imagem, cada personagem novo é um script novo; compensa pelos ganhos de consistência e por variações (paleta).
4. **Autoria:** o código e a imagem foram escritos por IA sob direção do Marcelo. A autoria humana mais clara virá de **edição, redesenho e direção de arte do Marcelo** por cima (regra B4 do ADR 0003). Hoje a "contribuição humana" é a direção, a paleta aprovada e a seleção.

## Próximos passos
- [ ] **O Marcelo olha** `assets/spike/preview_4x.png` e diz: o estilo serve para "sombrio com comédia"? O que mudar (proporção, rosto, chapéu, paleta)?
- [ ] Ajustar o script conforme o retorno (e registrar cada versão aqui).
- [ ] **Edição manual no GIMP** de pelo menos o herói (retoque de pixel, sombreamento): é a evidência de intervenção criativa humana (ADR 0003, B4).
- [ ] Testar a **importação no Godot** (spritesheet 36×48, `AnimatedSprite2D`, filtro "nearest") no spike 01.
- [ ] Definir o **guia de estilo** (paleta final, proporção, nº de quadros) antes de gerar mais ativos (ADR 0003, B6).
- [ ] Arquivar os termos de uso do Claude/Anthropic na data (ADR 0003, B1).
