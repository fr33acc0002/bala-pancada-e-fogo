extends RefCounted
## Estado de UMA arma de UM jogador: munição, recarga, cadência. Lógica pura, sem nós
## (lógica separada da apresentação, ADR 0001). `dados` vem de data/armas.json.

var dados: Dictionary
var municao: int
var recarregando := false
var _tempo_cadencia := 0.0
var _tempo_recarga := 0.0


func _init(d: Dictionary) -> void:
	dados = d
	municao = int(d.municao)


func atualizar(delta: float) -> void:
	_tempo_cadencia = maxf(0.0, _tempo_cadencia - delta)
	if recarregando:
		_tempo_recarga -= delta
		if _tempo_recarga <= 0.0:
			municao = int(dados.municao)
			recarregando = false


## Tenta disparar; devolve true se o tiro saiu.
func atirar() -> bool:
	if recarregando or _tempo_cadencia > 0.0:
		return false
	if municao <= 0:
		iniciar_recarga()
		return false
	municao -= 1
	_tempo_cadencia = float(dados.cadencia)
	if municao == 0:
		iniciar_recarga()
	return true


func iniciar_recarga() -> void:
	if recarregando or municao == int(dados.municao):
		return
	recarregando = true
	_tempo_recarga = float(dados.recarga)
