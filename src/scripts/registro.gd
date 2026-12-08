extends Node
## Autoload `Registro`: coleta o que o P2 precisa medir (tempo, mortes, uso da cobertura) e
## grava uma linha JSON por partida em `user://registro_p2.jsonl`. Não decide nada de jogo.
## Serve ao teste "jogo frio" (docs/playtests/modelo.md): a 1ª tentativa é a 1ª linha do dia.

const EstadoJogador = preload("res://scripts/jogador_estado.gd")

const ARQUIVO := "user://registro_p2.jsonl"

var eventos: Array = []
var mortes := 0
var entradas_cobertura := 0
var tempo_em_cobertura := 0.0
var marcos := {}               # 1ª vez de cada ação na partida: {"tiro": s, "cobertura": s, ...}
var partida_na_sessao := 0     # 1 = 1ª tentativa desde que o jogo abriu
var reiniciou_apos := -1.0     # s entre o fim da partida anterior e o início desta (-1: 1ª); mede "mais uma"
var _inicio_ms := 0
var _fim_ms := 0


func iniciar() -> void:
	eventos.clear()
	mortes = 0
	entradas_cobertura = 0
	tempo_em_cobertura = 0.0
	marcos.clear()
	partida_na_sessao += 1
	_inicio_ms = Time.get_ticks_msec()
	reiniciou_apos = snappedf((_inicio_ms - _fim_ms) / 1000.0, 0.1) if _fim_ms > 0 else -1.0


func tempo() -> float:
	return (Time.get_ticks_msec() - _inicio_ms) / 1000.0


func evento(nome: String, dados: Dictionary = {}) -> void:
	eventos.append({"t": snappedf(tempo(), 0.01), "evento": nome, "dados": dados})


## Guarda o tempo da 1ª vez de uma ação ("tiro", "porrada", "cobertura", "troca_arma"...).
func marco(nome: String) -> void:
	if not marcos.has(nome):
		marcos[nome] = snappedf(tempo(), 0.01)


func registrar_morte(indice: int, x: float, tipo: String, exposto: bool, arma: String) -> void:
	mortes += 1
	evento("morte", {"jogador": indice, "x": int(x), "dano": tipo, "exposto": exposto, "arma": arma})


func cobertura_entrou() -> void:
	marco("cobertura")
	entradas_cobertura += 1
	evento("cobertura_entrou")


func somar_cobertura(delta: float) -> void:
	tempo_em_cobertura += delta


func resumo() -> String:
	return "Tempo %s · mortes %d · entrou em cobertura %d vez(es) (%.1f s)" % [
		_formatar(tempo()), mortes, entradas_cobertura, tempo_em_cobertura]


## Acrescenta a partida ao arquivo e devolve o caminho real, para o jogador achar o registro.
func salvar(motivo: String, venceu: bool = false) -> String:
	_fim_ms = Time.get_ticks_msec()
	var linha := JSON.stringify({
		"data": Time.get_datetime_string_from_system(),
		"partida_na_sessao": partida_na_sessao,
		"resultado": "vitoria" if venceu else "derrota",
		"reiniciou_apos": reiniciou_apos,
		"marcos": marcos,
		"cobertura_automatica": EstadoJogador.cobertura_automatica,
		"motivo": motivo,
		"tempo": snappedf(tempo(), 0.01),
		"mortes": mortes,
		"entradas_cobertura": entradas_cobertura,
		"tempo_em_cobertura": snappedf(tempo_em_cobertura, 0.1),
		"eventos": eventos,
	})
	var arquivo := FileAccess.open(ARQUIVO, FileAccess.READ_WRITE if FileAccess.file_exists(ARQUIVO) else FileAccess.WRITE)
	if arquivo == null:
		push_error("Registro: não consegui gravar %s" % ARQUIVO)
		return ""
	arquivo.seek_end()
	arquivo.store_line(linha)
	return ProjectSettings.globalize_path(ARQUIVO)


func _formatar(segundos: float) -> String:
	return "%d:%02d" % [int(segundos) / 60, int(segundos) % 60]
