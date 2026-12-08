extends CharacterBody2D
## Bomba arremessada (glossário: bomba). Cai em arco, quica no chão e explode quando o pavio
## acaba ou ao tocar um inimigo. Dano de área em inimigos, abrigos destrutíveis e jogadores no
## raio (a explosão atravessa a cobertura, design bible §1). Números em data/bomba.json (P2).

const Camadas = preload("res://scripts/camadas.gd")
const GRAVIDADE := 1800.0
const TEMPO_EFEITO := 0.3
const AVISO := 0.5  # no fim do pavio o raio aparece (falha legível: dá para sair de perto)

var dados: Dictionary
var _pavio := 0.0
var _efeito := -1.0  # >= 0: já explodiu, só desenha o clarão


## Chamar ANTES de add_child.
func configurar(pos: Vector2, direcao: float, base_x: float, d: Dictionary) -> void:
	dados = d
	position = pos
	velocity = Vector2(float(d.velocidade[0]) * direcao + base_x * 0.5, float(d.velocidade[1]))
	_pavio = float(d.pavio)


func _ready() -> void:
	collision_layer = 0
	collision_mask = Camadas.MUNDO | Camadas.INIMIGO
	var forma := CircleShape2D.new()
	forma.radius = 8.0
	var col := CollisionShape2D.new()
	col.shape = forma
	add_child(col)


func _physics_process(delta: float) -> void:
	if _efeito >= 0.0:
		_efeito += delta
		queue_redraw()
		if _efeito >= TEMPO_EFEITO:
			queue_free()
		return
	velocity.y += GRAVIDADE * delta
	var c := move_and_collide(velocity * delta)
	if c != null:
		var corpo := c.get_collider()
		if corpo != null and corpo.is_in_group("inimigos"):
			explodir()
			return
		velocity = velocity.bounce(c.get_normal()) * 0.4
		velocity.x *= 0.8
	_pavio -= delta
	queue_redraw()
	if _pavio <= 0.0:
		explodir()


func explodir() -> void:
	if _efeito >= 0.0:
		return
	_efeito = 0.0
	var raio := float(dados.raio)
	for e in get_tree().get_nodes_in_group("inimigos"):
		if _no_raio(e, raio):
			e.receber_dano(float(dados.dano), "explosao", 1.0)  # perfura 1: ignora blindagem
	for a in get_tree().get_nodes_in_group("abrigos"):
		if _no_raio(a, raio):
			a.receber_dano(float(dados.dano_abrigo), "explosao", 1.0)
	for j in get_tree().get_nodes_in_group("jogadores"):
		if j.visible and _no_raio(j, raio):
			j.receber_dano(float(dados.dano_jogador), "explosao", 1.0)
	Registro.evento("bomba_explodiu", {"x": int(global_position.x)})
	velocity = Vector2.ZERO


func _no_raio(alvo: Node2D, raio: float) -> bool:
	return alvo.global_position.distance_to(global_position) <= raio


func _draw() -> void:
	var raio := float(dados.raio)
	if _efeito >= 0.0:
		var f := clampf(_efeito / TEMPO_EFEITO, 0.0, 1.0)
		draw_circle(Vector2.ZERO, raio * lerpf(0.4, 1.0, f), Color(0.95, 0.75, 0.3, 0.6 * (1.0 - f)))
		return
	draw_circle(Vector2.ZERO, 8.0, Color(0.15, 0.15, 0.18))
	draw_circle(Vector2(0, -9), 2.5, Color(0.95, 0.75, 0.3))  # pavio
	if _pavio <= AVISO:  # aviso do raio, em vermelho de ameaça (style guide)
		var p := 1.0 - _pavio / AVISO
		draw_arc(Vector2.ZERO, raio, 0.0, TAU, 48, Color("#C8483A", lerpf(0.3, 0.9, p)), 2.0)
