extends SceneTree
## Teste de fumaça sem janela: carrega a fase, atira e confere munição, abrigo e dano.
## Uso: godot --headless --path src -s res://tools/smoke_test.gd
var _frame := 0
var _main: Node


func _initialize() -> void:
	_main = load("res://scenes/main.tscn").instantiate()
	root.add_child(_main)


func _process(_delta: float) -> bool:
	_frame += 1
	var j = _main._jogadores[0]
	if _frame == 3:
		Input.action_press("p0_fire")
	if _frame == 20:
		Input.action_release("p0_fire")
		var a = j.estado.arma()
		_confere(a.municao < int(a.dados.municao), "atirar gasta munição")
		_confere(get_nodes_in_group_count("inimigos") == 5, "5 inimigos na fase")
		j.estado.em_cobertura = true
		_confere(not j.estado.receber_dano(1.0, "tiro"), "cobertura bloqueia tiro")
		_confere(j.estado.receber_dano(1.0, "porrada"), "porrada atravessa a cobertura")
	if _frame == 21:
		j.global_position = Vector2(3050, 560)
	if _frame == 30:
		_confere(j.ponto_retomada.x == 3000.0, "retomada em x = 3000 ao passar dela")
		var chefe = _chefe()
		_confere(not chefe._na_tela(), "chefe fora da tela não ataca (jogador em x = 3050, chefe em 3900)")
		chefe.vida = chefe._vida_max * 0.5
		_confere(chefe._indice_etapa() == 1, "chefe na etapa 2 com 50% de vida")
		chefe.vida = chefe._vida_max * 0.2
		_confere(chefe._indice_etapa() == 2, "chefe na etapa 3 com 20% de vida")
		chefe.vida = chefe._vida_max
	if _frame == 80:
		j.estado.em_cobertura = false
		j.estado._invencivel = 0.0  # os quadros do teste passam mais rápido que a física
		j.receber_dano(99.0, "explosao", 0.0)
		_confere(root.get_node("Registro").mortes >= 1, "morte registrada")
		_confere(absf(j.global_position.x - 3000.0) < 1.0, "volta à retomada mais recente")
	if _frame == 100:
		print("SMOKE OK")
		quit(0)
	return false


func _chefe() -> Node:
	for e in get_nodes_in_group("inimigos"):
		if e.tipo_id == "chefe":
			return e
	return null


func get_nodes_in_group_count(grupo: String) -> int:
	return get_nodes_in_group(grupo).size()


func _confere(cond: bool, msg: String) -> void:
	if not cond:
		push_error("FALHOU: " + msg)
		quit(1)
