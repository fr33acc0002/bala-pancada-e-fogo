extends RefCounted
## Estado de UM jogador (por índice, ADR 0001): vida, tentativas, armas, cobertura.
## Lógica pura, sem nós. Regras do design bible §1 e §3; números são hipóteses (P2).

const ArmaEstado = preload("res://scripts/arma_estado.gd")

const VIDA_MAX := 3.0
const TENTATIVAS_INICIAIS := 3  # inclui a atual
const INVENCIBILIDADE := 0.6    # só evita dano duplo no mesmo golpe

var indice: int
var vida := VIDA_MAX
var tentativas := TENTATIVAS_INICIAIS
var armas: Array = []
var arma_atual := 0
var em_cobertura := false
var exposto := 0.0  # > 0: saiu da cobertura para atirar
var _invencivel := 0.0


func _init(i: int, dados_armas: Array) -> void:
	indice = i
	for d in dados_armas:
		armas.append(ArmaEstado.new(d))


func atualizar(delta: float) -> void:
	exposto = maxf(0.0, exposto - delta)
	_invencivel = maxf(0.0, _invencivel - delta)
	for a in armas:
		a.atualizar(delta)


func arma() -> RefCounted:
	return armas[arma_atual]


func trocar_arma(passo: int) -> void:
	arma_atual = posmod(arma_atual + passo, armas.size())


func expor(tempo: float) -> void:
	exposto = tempo
	em_cobertura = false


## Devolve true se o dano foi aplicado. Em cobertura, "tiro" é bloqueado;
## "porrada" e "explosao" atravessam o abrigo (design bible §1).
func receber_dano(dano: float, tipo: String) -> bool:
	if _invencivel > 0.0:
		return false
	if tipo == "tiro" and em_cobertura:
		return false
	vida -= dano
	_invencivel = INVENCIBILIDADE
	return true


## Perde uma tentativa e volta com a vida cheia. Devolve false se acabaram as tentativas.
func perder_tentativa() -> bool:
	tentativas -= 1
	if tentativas <= 0:
		return false
	vida = VIDA_MAX
	return true
