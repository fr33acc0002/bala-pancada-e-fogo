extends Area2D
## Projétil de jogador ou de inimigo. Tiros de inimigo colidem com o abrigo; os do jogador não
## (o jogador atira de dentro da cobertura).

const Camadas = preload("res://scripts/camadas.gd")
const TAMANHO := Vector2(10, 4)

var velocidade := Vector2.ZERO
var dano := 1.0
var perfura := 0.0
var do_jogador := true
var _vida := 1.0


## Chamar ANTES de add_child. `dados` precisa de: dano, velocidade_proj, alcance (e opcional perfura).
func configurar(pos: Vector2, direcao: Vector2, dados: Dictionary, jogador: bool) -> void:
	position = pos
	velocidade = direcao.normalized() * float(dados.velocidade_proj)
	dano = float(dados.dano)
	perfura = float(dados.get("perfura", 0.0))
	do_jogador = jogador
	_vida = float(dados.alcance) / maxf(1.0, float(dados.velocidade_proj))
	rotation = direcao.angle()


func _ready() -> void:
	if do_jogador:
		collision_layer = Camadas.PROJ_JOGADOR
		collision_mask = Camadas.INIMIGO | Camadas.MUNDO
	else:
		collision_layer = Camadas.PROJ_INIMIGO
		collision_mask = Camadas.JOGADOR | Camadas.MUNDO | Camadas.ABRIGO
	var forma := RectangleShape2D.new()
	forma.size = _tamanho()
	var col := CollisionShape2D.new()
	col.shape = forma
	add_child(col)
	body_entered.connect(_ao_entrar)


## Tiro de inimigo é maior que o do jogador: precisa ser visto a tempo (legibilidade).
func _tamanho() -> Vector2:
	return TAMANHO if do_jogador else TAMANHO * 1.8


func _physics_process(delta: float) -> void:
	position += velocidade * delta
	_vida -= delta
	if _vida <= 0.0:
		queue_free()


func _ao_entrar(corpo: Node2D) -> void:
	if corpo.has_method("receber_dano"):
		corpo.receber_dano(dano, "tiro", perfura)
	queue_free()


func _draw() -> void:
	var cor := Color(0.95, 0.95, 0.8) if do_jogador else Color("#C8483A")
	draw_rect(Rect2(-_tamanho() / 2.0, _tamanho()), cor)
