extends Node
## Autoload `Dados`: carrega armas, inimigos e bomba de JSON (dados fora do código, ADR 0001).
## Todos os números dos JSON são hipóteses a calibrar no P2.

var armas: Array = []
var inimigos: Dictionary = {}
var bomba: Dictionary = {}


func _ready() -> void:
	armas = _ler("res://data/armas.json").get("armas", [])
	inimigos = _ler("res://data/inimigos.json").get("tipos", {})
	bomba = _ler("res://data/bomba.json")


func _ler(caminho: String) -> Dictionary:
	# O Godot importa .json como recurso (funciona no export); FileAccess é o plano B.
	var recurso = load(caminho)
	if recurso is JSON and recurso.data is Dictionary:
		return recurso.data
	var arquivo := FileAccess.open(caminho, FileAccess.READ)
	if arquivo == null:
		push_error("Dados: não consegui ler %s" % caminho)
		return {}
	var lido = JSON.parse_string(arquivo.get_as_text())
	return lido if lido is Dictionary else {}
