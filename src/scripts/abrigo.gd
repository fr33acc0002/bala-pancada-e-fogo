extends StaticBody2D
## Abrigo: objeto do cenário que bloqueia tiros de inimigo (glossário: abrigo × cobertura).
## `vida` = 0 é indestrutível; > 0 quebra depois de tantos impactos (design bible §3).

const Camadas = preload("res://scripts/camadas.gd")

@export var tamanho := Vector2(160, 120)
@export var vida := 0.0
@export var margem_cobertura := 40.0


func _ready() -> void:
	add_to_group("abrigos")
	collision_layer = Camadas.ABRIGO
	collision_mask = 0
	var forma := RectangleShape2D.new()
	forma.size = tamanho
	var col := CollisionShape2D.new()
	col.shape = forma
	add_child(col)


## O jogador a esta distância (em x e y) pode entrar em cobertura.
func contem_perto(ponto: Vector2) -> bool:
	return Rect2(global_position - tamanho / 2.0, tamanho).grow(margem_cobertura).has_point(ponto)


func receber_dano(dano: float, _tipo: String, _perfura: float = 0.0) -> void:
	if vida <= 0.0:
		return
	vida -= dano
	if vida <= 0.0:
		queue_free()


func _draw() -> void:
	draw_rect(Rect2(-tamanho / 2.0, tamanho), Color(0.35, 0.35, 0.4))
	# Topo claro: o abrigo se distingue do cenário comum (style guide).
	draw_rect(Rect2(-tamanho.x / 2.0, -tamanho.y / 2.0, tamanho.x, 8.0), Color(0.75, 0.75, 0.8))
