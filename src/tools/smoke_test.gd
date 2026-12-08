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
	if _frame == 31:
		var E = load("res://scripts/jogador_estado.gd")
		_confere(E.deve_cobrir(true, true, true, 0.0, true, false), "automática: parado perto do abrigo cobre")
		_confere(not E.deve_cobrir(true, true, true, 0.0, false, true), "automática: andando não cobre")
		_confere(not E.deve_cobrir(true, true, true, 0.3, true, false), "exposto não cobre")
		_confere(not E.deve_cobrir(true, false, true, 0.0, true, false), "longe do abrigo não cobre")
		_confere(E.deve_cobrir(false, true, true, 0.0, false, true), "botão: segurar cobre")
		_confere(not E.deve_cobrir(false, true, true, 0.0, true, false), "botão: só parado não cobre")
		_confere(_main.camera_travada, "câmera trava na arena do chefe (jogador em x = 3050)")
	if _frame == 80:
		j.estado.em_cobertura = false
		j.estado._invencivel = 0.0  # os quadros do teste passam mais rápido que a física
		j.receber_dano(99.0, "explosao", 0.0)
		_confere(root.get_node("Registro").mortes >= 1, "morte registrada")
		_confere(absf(j.global_position.x - 3000.0) < 1.0, "volta à retomada mais recente")
	if _frame == 85:
		var e = get_nodes_in_group("inimigos")[0]
		e._fase = "telegrafando"
		e._tempo_telegrafia = 0.5
		e._tempo = 0.25
		_confere(absf(e._progresso_telegrafo() - 0.5) < 0.001, "progresso do telégrafo = 0,5 na metade")
		e._fase = "ocioso"
		_confere(e._progresso_telegrafo() == 0.0, "sem telégrafo fora da fase")
	if _frame == 87:
		var E2 = load("res://scripts/jogador_estado.gd")
		var teste = E2.new(0, root.get_node("Dados").armas, root.get_node("Dados").bomba)
		_confere(teste.bombas == 3, "começa com 3 bombas")
		teste.bombas = 1
		_confere(teste.usar_bomba() and not teste.usar_bomba(), "bomba é consumível limitado")
		var alvo = get_nodes_in_group("inimigos")[0]
		var antes: float = alvo.vida
		var b = load("res://scenes/bomba.tscn").instantiate()
		b.configurar(alvo.global_position, 1.0, 0.0, root.get_node("Dados").bomba)
		_main.add_child(b)
		b.explodir()
		_confere(alvo.vida < antes, "explosão fere inimigo no raio")
		_confere(get_nodes_in_group("abrigos").size() >= 1, "abrigos seguem na cena")
	if _frame == 90:
		var r = root.get_node("Registro")
		_confere(r.marcos.has("tiro"), "registro guarda o 1º tiro")
		_confere(r.partida_na_sessao == 1, "1ª partida da sessão")
		_confere(r.marcos.has("cobertura") == (r.entradas_cobertura > 0), "marco de cobertura coerente")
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
