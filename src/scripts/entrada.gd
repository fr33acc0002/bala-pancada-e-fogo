extends Node
## Autoload `Entrada`: ações por jogador (`p0_left`, `p1_fire`...), criadas em código.
## ATENÇÃO: o mapeamento device -> jogador é a hipótese mais simples (P0 = teclado, P1 = controle 0).
## O spike 01 (pergunta Q2) decide se isso basta; se os IDs de device se mostrarem instáveis,
## trocar por um mapa device -> jogador feito ao entrar (ver docs/spike-01-godot.md, Passo 2).

const ACOES := ["left", "right", "jump", "fire", "melee", "bomb", "cover", "next_weapon", "prev_weapon"]


func acao(indice: int, nome: String) -> StringName:
	return StringName("p%d_%s" % [indice, nome])


func _ready() -> void:
	_registrar(0, _mapa_teclado())
	_registrar(1, _mapa_controle(0))


func _registrar(indice: int, mapa: Dictionary) -> void:
	for nome in ACOES:
		var a := acao(indice, nome)
		if not InputMap.has_action(a):
			InputMap.add_action(a, 0.5)
		for evento in mapa[nome]:
			InputMap.action_add_event(a, evento)


func _mapa_teclado() -> Dictionary:
	return {
		"left": [_tecla(KEY_LEFT)],
		"right": [_tecla(KEY_RIGHT)],
		"jump": [_tecla(KEY_Z)],
		"fire": [_tecla(KEY_X)],
		"melee": [_tecla(KEY_C)],
		"bomb": [_tecla(KEY_V)],
		"cover": [_tecla(KEY_DOWN)],
		"next_weapon": [_tecla(KEY_S)],
		"prev_weapon": [_tecla(KEY_A)],
	}


func _mapa_controle(device: int) -> Dictionary:
	return {
		"left": [_eixo(device, JOY_AXIS_LEFT_X, -1.0), _botao(device, JOY_BUTTON_DPAD_LEFT)],
		"right": [_eixo(device, JOY_AXIS_LEFT_X, 1.0), _botao(device, JOY_BUTTON_DPAD_RIGHT)],
		"jump": [_botao(device, JOY_BUTTON_A)],
		"fire": [_botao(device, JOY_BUTTON_X)],
		"melee": [_botao(device, JOY_BUTTON_B)],
		"bomb": [_eixo(device, JOY_AXIS_TRIGGER_RIGHT, 1.0)],
		"cover": [_botao(device, JOY_BUTTON_Y)],
		"next_weapon": [_botao(device, JOY_BUTTON_RIGHT_SHOULDER)],
		"prev_weapon": [_botao(device, JOY_BUTTON_LEFT_SHOULDER)],
	}


func _tecla(codigo: Key) -> InputEventKey:
	var e := InputEventKey.new()
	e.physical_keycode = codigo
	return e


func _botao(device: int, botao: JoyButton) -> InputEventJoypadButton:
	var e := InputEventJoypadButton.new()
	e.device = device
	e.button_index = botao
	return e


func _eixo(device: int, eixo: JoyAxis, valor: float) -> InputEventJoypadMotion:
	var e := InputEventJoypadMotion.new()
	e.device = device
	e.axis = eixo
	e.axis_value = valor
	return e
