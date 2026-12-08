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
	if _frame == 40:
		print("SMOKE OK")
		quit(0)
	return false


func get_nodes_in_group_count(grupo: String) -> int:
	return get_nodes_in_group(grupo).size()


func _confere(cond: bool, msg: String) -> void:
	if not cond:
		push_error("FALHOU: " + msg)
		quit(1)
