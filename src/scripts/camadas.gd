extends RefCounted
## Camadas de colisão (máscaras de bits). Usar via `const Camadas = preload("res://scripts/camadas.gd")`.

const MUNDO := 1
const JOGADOR := 2
const INIMIGO := 4
const PROJ_JOGADOR := 8
const PROJ_INIMIGO := 16
const ABRIGO := 32
