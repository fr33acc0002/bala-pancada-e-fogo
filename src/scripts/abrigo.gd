extends StaticBody2D
## Abrigo: objeto do cenário que bloqueia tiros de inimigo (glossário: abrigo × cobertura).
## `vida` = 0 é indestrutível; > 0 quebra depois de tantos impactos (design bible §3).

const Camadas = preload("res://scripts/camadas.gd")

@export var tamanho := Vector2(160, 120)
@export var vida := 0.0
@export var margem_cobertura := 40.0

var _vida_max := 0.0


func _ready() -> void:
	_vida_max = vida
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
		Registro.evento("abrigo_destruido", {"x": int(global_position.x)})
		queue_free()
	else:
		queue_redraw()


func _draw() -> void:
	# Abrigo destrutível escurece e racha conforme perde vida.
	var saude := 1.0 if _vida_max <= 0.0 else clampf(vida / _vida_max, 0.0, 1.0)
	draw_rect(Rect2(-tamanho / 2.0, tamanho), Color(0.2, 0.2, 0.24).lerp(Color(0.35, 0.35, 0.4), saude))
	# Topo claro: o abrigo se distingue do cenário comum (style guide).
	draw_rect(Rect2(-tamanho.x / 2.0, -tamanho.y / 2.0, tamanho.x, 8.0), Color(0.75, 0.75, 0.8))
