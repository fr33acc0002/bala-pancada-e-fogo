extends Node2D
## Fase única do protótipo, montada em código (caixa cinza): chão, abrigo, inimigos, chefe,
## câmera e HUD por jogador. Posições e quantidades são provisórias (P2).

const CENA_JOGADOR = preload("res://scenes/player.tscn")
const CENA_INIMIGO = preload("res://scenes/inimigo.tscn")
const CENA_ABRIGO = preload("res://scenes/abrigo.tscn")
const Camadas = preload("res://scripts/camadas.gd")

const LARGURA_FASE := 4200.0
const CHAO_Y := 600.0
const TELA := Vector2(1280, 720)
const RETOMADAS := [1600.0, 3000.0]  # depois do trecho 3 e antes do chefe (matriz, fase 1)
const VIDA_ABRIGO_CHEFE := 12.0       # hipótese: o chefe pode quebrar o abrigo grande (design bible §3)

@export_range(1, 4) var n_jogadores := 1

var terminou := false
var _jogadores: Array = []
var _camera := Camera2D.new()
var _textos: Array = []
var _mensagem := Label.new()


func _ready() -> void:
	Registro.iniciar()
	_criar_corpo_estatico(Rect2(0, CHAO_Y, LARGURA_FASE, 40), Color(0.25, 0.25, 0.28))
	_criar_corpo_estatico(Rect2(-40, 0, 40, CHAO_Y + 40), Color(0, 0, 0, 0))              # parede esquerda
	_criar_corpo_estatico(Rect2(LARGURA_FASE, 0, 40, CHAO_Y + 40), Color(0, 0, 0, 0))     # parede direita

	for i in n_jogadores:
		var p = CENA_JOGADOR.instantiate()
		p.indice = i
		p.position = Vector2(120 + 40 * i, CHAO_Y - 40)
		p.sem_tentativas.connect(_ao_zerar_tentativas)
		add_child(p)
		_jogadores.append(p)

	_criar_abrigo(Vector2(1700, CHAO_Y - 60), Vector2(160, 120))
	_criar_inimigo("pressao", 1100)
	_criar_inimigo("avanca", 1500)
	_criar_inimigo("blindado", 2200)
	_criar_inimigo("pressao", 2600)
	_criar_abrigo(Vector2(3300, CHAO_Y - 90), Vector2(220, 180), VIDA_ABRIGO_CHEFE)  # o abrigo grande do chefe
	for x in RETOMADAS:
		_marcar_retomada(x)
	var chefe := _criar_inimigo("chefe", 3900)
	chefe.morreu.connect(_ao_vencer)

	add_child(_camera)
	var camada := CanvasLayer.new()
	add_child(camada)
	for i in n_jogadores:
		var t := Label.new()
		t.position = Vector2(16 + 320 * i, 12)
		camada.add_child(t)
		_textos.append(t)
	_mensagem.position = Vector2(TELA.x / 2.0 - 220, TELA.y / 2.0 - 40)
	camada.add_child(_mensagem)


func _process(_delta: float) -> void:
	var soma := 0.0
	var vivos := 0
	for j in _jogadores:
		if j.visible:
			soma += j.global_position.x
			vivos += 1
	if vivos > 0:
		_camera.position = Vector2(clampf(soma / vivos, TELA.x / 2.0, LARGURA_FASE - TELA.x / 2.0), TELA.y / 2.0)
	for j in _jogadores:
		for x in RETOMADAS:
			if j.global_position.x >= x and j.ponto_retomada.x < x:
				j.ponto_retomada = Vector2(x, CHAO_Y - 40)
				Registro.evento("retomada", {"jogador": j.indice, "x": int(x)})
	for i in _jogadores.size():
		var e: RefCounted = _jogadores[i].estado
		var a: RefCounted = e.arma()
		var recarga := " (recarregando)" if a.recarregando else ""
		_textos[i].text = "J%d  vida %d  tentativas %d\n%s %d/%d%s" % [
			i + 1, int(e.vida), e.tentativas, a.dados.nome, a.municao, int(a.dados.municao), recarga]


func _unhandled_input(evento: InputEvent) -> void:
	if terminou and evento.is_action_pressed("ui_accept"):
		get_tree().reload_current_scene()


func _criar_corpo_estatico(area: Rect2, cor: Color) -> void:
	var corpo := StaticBody2D.new()
	corpo.collision_layer = Camadas.MUNDO
	corpo.collision_mask = 0
	corpo.position = area.position + area.size / 2.0
	var forma := RectangleShape2D.new()
	forma.size = area.size
	var col := CollisionShape2D.new()
	col.shape = forma
	corpo.add_child(col)
	var visual := ColorRect.new()
	visual.size = area.size
	visual.position = -area.size / 2.0
	visual.color = cor
	corpo.add_child(visual)
	add_child(corpo)


func _criar_abrigo(posicao: Vector2, tamanho: Vector2, vida: float = 0.0) -> void:
	var a = CENA_ABRIGO.instantiate()
	a.position = posicao
	a.tamanho = tamanho
	a.vida = vida
	add_child(a)


func _marcar_retomada(x: float) -> void:
	var marca := ColorRect.new()
	marca.size = Vector2(4, 120)
	marca.position = Vector2(x, CHAO_Y - 120)
	marca.color = Color(0.8, 0.8, 0.75, 0.5)
	add_child(marca)


func _criar_inimigo(tipo: String, x: float) -> Node:
	var e = CENA_INIMIGO.instantiate()
	e.tipo_id = tipo
	e.position = Vector2(x, CHAO_Y - 80)
	add_child(e)
	return e


func _ao_zerar_tentativas(_indice: int) -> void:
	var restantes := 0
	for j in _jogadores:
		if j.visible:
			restantes += 1
	if restantes == 0:
		_encerrar("Fim de jogo. Enter para recomeçar.")


func _ao_vencer(_inimigo: Node) -> void:
	_encerrar("Fase concluída (caixa cinza). Enter para recomeçar.")


func _encerrar(texto: String) -> void:
	terminou = true
	Registro.evento("fim", {"motivo": texto})
	var caminho := Registro.salvar(texto)
	_mensagem.text = "%s\n%s\nRegistro: %s" % [texto, Registro.resumo(), caminho]
