extends CharacterBody2D
## Inimigo guiado por dados (data/inimigos.json): o `tipo_id` escolhe o papel. Sempre telegrafa
## o ataque antes de executá-lo (design bible §4). Um tipo pode ter `etapas` (chefe): cada etapa
## sobrescreve parâmetros conforme a vida restante. Números são hipóteses (P2).

const Camadas = preload("res://scripts/camadas.gd")
const CENA_PROJETIL = preload("res://scenes/projetil.tscn")
const GRAVIDADE := 1800.0
const PAUSA_ENTRE_ETAPAS := 1.0

signal morreu(inimigo: Node)

@export var tipo_id := "pressao"

var dados: Dictionary
var vida := 1.0
var _vida_max := 1.0
var _tamanho := Vector2(30, 46)
var _fase := "ocioso"  # ocioso -> telegrafando -> ocioso
var _tempo := 0.0
var _etapa := 0


func _ready() -> void:
	dados = Dados.inimigos[tipo_id]
	vida = float(dados.vida)
	_vida_max = vida
	_tamanho = Vector2(float(dados.tamanho[0]), float(dados.tamanho[1]))
	_tempo = float(dados.cadencia)
	add_to_group("inimigos")
	collision_layer = Camadas.INIMIGO
	collision_mask = Camadas.MUNDO
	var forma := RectangleShape2D.new()
	forma.size = _tamanho
	var col := CollisionShape2D.new()
	col.shape = forma
	add_child(col)


## Índice da etapa atual (0 se o tipo não tem etapas): a 1ª cuja `vida_acima` ainda é superada.
func _indice_etapa() -> int:
	var etapas: Array = dados.get("etapas", [])
	var fracao := vida / _vida_max
	for i in etapas.size():
		if fracao > float(etapas[i].vida_acima):
			return i
	return maxi(0, etapas.size() - 1)


## Valor do parâmetro na etapa atual, ou o padrão do tipo, ou `padrao`.
func _num(chave: String, padrao: float = 0.0) -> float:
	var etapas: Array = dados.get("etapas", [])
	if not etapas.is_empty() and etapas[_etapa].has(chave):
		return float(etapas[_etapa][chave])
	return float(dados.get(chave, padrao))


func _flag(chave: String) -> bool:
	var etapas: Array = dados.get("etapas", [])
	if not etapas.is_empty() and etapas[_etapa].has(chave):
		return bool(etapas[_etapa][chave])
	return bool(dados.get(chave, false))


func _physics_process(delta: float) -> void:
	_verificar_etapa()
	if not is_on_floor():
		velocity.y += GRAVIDADE * delta
	velocity.x = 0.0
	var alvo := _jogador_mais_proximo()
	if alvo != null:
		var dx: float = alvo.global_position.x - global_position.x
		var lado := signf(dx)
		var alcance := float(dados.alcance_ataque)
		match _fase:
			"ocioso":
				if _flag("persegue"):
					if absf(dx) > _num("distancia_min"):
						velocity.x = lado * _num("velocidade")
				elif absf(dx) > alcance:
					velocity.x = lado * _num("velocidade")
				_tempo -= delta
				# Só ataca quem o jogador pode ver: ataque de fora da tela não tem telégrafo legível.
				if _tempo <= 0.0 and absf(dx) <= alcance and _na_tela():
					_fase = "telegrafando"
					_tempo = _num("telegrafia")
					queue_redraw()
			"telegrafando":
				_tempo -= delta
				if _tempo <= 0.0:
					_atacar(alvo, lado)
					_fase = "ocioso"
					_tempo = _num("cadencia")
					queue_redraw()
	move_and_slide()


## Ao mudar de etapa o chefe dá uma pausa (leitura justa do novo padrão).
func _verificar_etapa() -> void:
	var nova := _indice_etapa()
	if nova != _etapa:
		_etapa = nova
		_fase = "ocioso"
		_tempo = PAUSA_ENTRE_ETAPAS
		Registro.evento("etapa_inimigo", {"tipo": tipo_id, "etapa": nova + 1})
		queue_redraw()


func _atacar(alvo: Node2D, lado: float) -> void:
	if dados.ataque == "corpo":
		if absf(alvo.global_position.x - global_position.x) <= float(dados.alcance_ataque) + 20.0:
			alvo.receber_dano(float(dados.dano), "porrada", 0.0)
		return
	var n := int(_num("tiros"))
	var disp := _num("dispersao_graus")
	for i in n:
		var ang := 0.0
		if n > 1:
			ang = deg_to_rad(lerpf(-disp, disp, float(i) / float(n - 1)))
		var p = CENA_PROJETIL.instantiate()
		p.configurar(global_position + Vector2(lado * _tamanho.x / 2.0, -_tamanho.y * 0.25), Vector2(lado, 0).rotated(ang), dados, false)
		get_parent().add_child(p)


## `perfura` (0 a 1) anula a redução de dano de blindados (a arma certa na hora certa).
func receber_dano(dano: float, _tipo: String, perfura: float = 0.0) -> void:
	var reducao := float(dados.reducao_dano)
	vida -= dano * (1.0 - reducao * (1.0 - perfura))
	if vida <= 0.0:
		morreu.emit(self)
		queue_free()
	else:
		queue_redraw()


## O inimigo está dentro da tela (com folga)? Regra de legibilidade: falha justa (design bible §1).
func _na_tela() -> bool:
	var ponto := get_global_transform_with_canvas().origin
	return get_viewport_rect().grow(-24.0).has_point(ponto)


func _jogador_mais_proximo() -> Node2D:
	var melhor: Node2D = null
	var menor := INF
	for j in get_tree().get_nodes_in_group("jogadores"):
		if not j.visible:
			continue
		var d: float = absf(j.global_position.x - global_position.x)
		if d < menor:
			menor = d
			melhor = j
	return melhor


func _draw() -> void:
	# Vermelho = ameaça (style guide): o corpo "pisca" enquanto telegrafa o ataque.
	var cor := Color("#C8483A") if _fase == "telegrafando" else Color(0.45, 0.45, 0.5)
	draw_rect(Rect2(-_tamanho / 2.0, _tamanho), cor)
	if dados.has("etapas"):  # barra de vida só para quem tem etapas (o chefe)
		var topo := -_tamanho.y / 2.0 - 14.0
		draw_rect(Rect2(-_tamanho.x / 2.0, topo, _tamanho.x, 6.0), Color(0.15, 0.15, 0.18))
		draw_rect(Rect2(-_tamanho.x / 2.0, topo, _tamanho.x * clampf(vida / _vida_max, 0.0, 1.0), 6.0), Color(0.85, 0.85, 0.8))
