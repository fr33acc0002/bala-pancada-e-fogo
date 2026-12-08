extends CharacterBody2D
## Jogador (índice 0 a 3). Estado e entrada por índice (ADR 0001); a lógica fica em
## jogador_estado.gd e arma_estado.gd. Caixa cinza, sem arte. Números são hipóteses (P2).

const Camadas = preload("res://scripts/camadas.gd")
const EstadoJogador = preload("res://scripts/jogador_estado.gd")
const CENA_PROJETIL = preload("res://scenes/projetil.tscn")
const CENA_BOMBA = preload("res://scenes/bomba.tscn")

signal sem_tentativas(indice: int)

@export var indice := 0

const TAMANHO := Vector2(28, 44)
const VELOCIDADE := 320.0
const VELOCIDADE_PULO := -640.0
const GRAVIDADE := 1800.0
const ALCANCE_PORRADA := 64.0
const RECARGA_PORRADA := 0.4
const TEMPO_EXPOSTO := 0.4

var estado: RefCounted
var direcao := 1
var ponto_retomada := Vector2.ZERO
var _espera_porrada := 0.0
var _espera_bomba := 0.0
var _estava_em_cobertura := false


func _ready() -> void:
	add_to_group("jogadores")
	collision_layer = Camadas.JOGADOR
	collision_mask = Camadas.MUNDO
	var forma := RectangleShape2D.new()
	forma.size = TAMANHO
	var col := CollisionShape2D.new()
	col.shape = forma
	add_child(col)
	estado = EstadoJogador.new(indice, Dados.armas, Dados.bomba)
	ponto_retomada = global_position


func _physics_process(delta: float) -> void:
	estado.atualizar(delta)
	_espera_porrada = maxf(0.0, _espera_porrada - delta)
	_espera_bomba = maxf(0.0, _espera_bomba - delta)

	var eixo := Input.get_axis(Entrada.acao(indice, "left"), Entrada.acao(indice, "right"))
	if eixo != 0.0:
		direcao = 1 if eixo > 0.0 else -1

	# Cobertura: situacional (perto de um abrigo); parado enquanto dura. Automática (parado)
	# ou por botão ("cover" segurado), conforme EstadoJogador.cobertura_automatica.
	var parado := eixo == 0.0 and not Input.is_action_just_pressed(Entrada.acao(indice, "jump"))
	estado.em_cobertura = EstadoJogador.deve_cobrir(
		EstadoJogador.cobertura_automatica, _perto_de_abrigo(), is_on_floor(), estado.exposto,
		parado, Input.is_action_pressed(Entrada.acao(indice, "cover")))
	if estado.em_cobertura and not _estava_em_cobertura:
		Registro.cobertura_entrou()
	if estado.em_cobertura:
		Registro.somar_cobertura(delta)
	_estava_em_cobertura = estado.em_cobertura
	velocity.x = 0.0 if estado.em_cobertura else eixo * VELOCIDADE

	if not is_on_floor():
		velocity.y += GRAVIDADE * delta
	elif Input.is_action_just_pressed(Entrada.acao(indice, "jump")) and not estado.em_cobertura:
		velocity.y = VELOCIDADE_PULO

	if Input.is_action_just_pressed(Entrada.acao(indice, "next_weapon")):
		estado.trocar_arma(1)
		Registro.marco("troca_arma")
	if Input.is_action_just_pressed(Entrada.acao(indice, "prev_weapon")):
		estado.trocar_arma(-1)
		Registro.marco("troca_arma")
	if Input.is_action_pressed(Entrada.acao(indice, "fire")):
		_atirar()
	if Input.is_action_just_pressed(Entrada.acao(indice, "melee")):
		_porrada()
	if Input.is_action_just_pressed(Entrada.acao(indice, "bomb")):
		_arremessar_bomba()

	move_and_slide()
	queue_redraw()


func _atirar() -> void:
	var arma: RefCounted = estado.arma()
	if not arma.atirar():
		return
	Registro.marco("tiro")
	if estado.em_cobertura:
		estado.expor(TEMPO_EXPOSTO)  # atirar de dentro da cobertura expõe (ADR 0002)
	var d: Dictionary = arma.dados
	var n := int(d.tiros_por_disparo)
	var disp := float(d.dispersao_graus)
	for i in n:
		var ang := 0.0
		if n > 1:
			ang = deg_to_rad(lerpf(-disp, disp, float(i) / float(n - 1)))
		else:
			ang = deg_to_rad(randf_range(-disp, disp))
		var p = CENA_PROJETIL.instantiate()
		p.configurar(global_position + Vector2(direcao * 20, -6), Vector2(direcao, 0).rotated(ang), d, true)
		get_parent().add_child(p)


func _arremessar_bomba() -> void:
	if _espera_bomba > 0.0 or not estado.usar_bomba():
		return
	_espera_bomba = float(Dados.bomba.recarga)
	Registro.marco("bomba")
	if estado.em_cobertura:
		estado.expor(TEMPO_EXPOSTO)  # arremessar de dentro da cobertura também expõe
	var b = CENA_BOMBA.instantiate()
	b.configurar(global_position + Vector2(direcao * 20, -20), float(direcao), velocity.x, Dados.bomba)
	get_parent().add_child(b)


func _porrada() -> void:
	if _espera_porrada > 0.0:
		return
	_espera_porrada = RECARGA_PORRADA
	Registro.marco("porrada")
	for e in get_tree().get_nodes_in_group("inimigos"):
		var dx: float = e.global_position.x - global_position.x
		var dy: float = e.global_position.y - global_position.y
		if absf(dx) <= ALCANCE_PORRADA and signf(dx) == float(direcao) and absf(dy) < 60.0:
			e.receber_dano(1.0, "porrada", 1.0)


func _perto_de_abrigo() -> bool:
	for a in get_tree().get_nodes_in_group("abrigos"):
		if a.contem_perto(global_position):
			return true
	return false


## `perfura` existe só para ter a mesma assinatura que inimigo e abrigo.
func receber_dano(dano: float, tipo: String, _perfura: float = 0.0) -> void:
	if estado.receber_dano(dano, tipo) and estado.vida <= 0.0:
		Registro.registrar_morte(indice, global_position.x, tipo, estado.exposto > 0.0, str(estado.arma().dados.id))
		_retomar()
	queue_redraw()


func _retomar() -> void:
	if estado.perder_tentativa():
		global_position = ponto_retomada
		velocity = Vector2.ZERO
	else:
		sem_tentativas.emit(indice)
		set_physics_process(false)
		hide()


func _draw() -> void:
	var cor := Color(0.62, 0.62, 0.7)
	if estado != null:
		if estado.em_cobertura:
			cor = cor.darkened(0.45)
		elif estado.exposto > 0.0:
			cor = cor.lightened(0.2)
	draw_rect(Rect2(-TAMANHO / 2.0, TAMANHO), cor)
	draw_rect(Rect2(direcao * 10 - 3, -14, 6, 6), Color(0.95, 0.95, 0.85))  # indica a direção
